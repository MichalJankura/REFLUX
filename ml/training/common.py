"""Shared by train.py and fine_tune.py."""
import json
import sys
from pathlib import Path

import keras
import numpy as np
import tensorflow as tf
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(ROOT / "inference"), str(ROOT / "evaluation")]
from metrics import per_class, topk_hits, wilson  # noqa: E402
from predict import preprocess  # noqa: E402


def load_split(split: dict, config: dict) -> dict[str, tf.data.Dataset]:
    """Uses the preprocessing of the app, so there is nothing to mismatch."""
    folder, labels = Path(split["dataset"]), split["labels"]
    size = config["input_size"]

    def read(name: bytes) -> np.ndarray:
        with Image.open(folder / name.decode("utf8")) as image:
            return preprocess(image, size, "none").astype(np.float32)

    result = {}
    for part in ("train", "val", "test"):
        items = [i for i in split["items"] if i["split"] == part]
        files = [i["file"] for i in items]
        targets = [labels.index(i["label"]) for i in items]
        data = tf.data.Dataset.from_tensor_slices((files, targets))
        data = data.map(lambda f, t: (
            tf.ensure_shape(tf.numpy_function(read, [f], tf.float32), (size, size, 3)), t),
            num_parallel_calls=tf.data.AUTOTUNE).cache()
        if part == "train":
            data = data.shuffle(min(len(items), 5000), seed=config["seed"])
        result[part] = data.batch(config["batch_size"]).prefetch(tf.data.AUTOTUNE)
    return result


def build_model(classes: int, config: dict) -> keras.Model:
    keras.utils.set_random_seed(config["seed"])
    size, aug = config["input_size"], config["augmentation"]
    # The graph takes 0-255 and normalises inside, as the app expects.
    own_preprocessing = config["backbone"].startswith("MobileNetV3")
    rescale = keras.layers.Rescaling(1.0, name="rescale") if own_preprocessing else \
        keras.layers.Rescaling(1 / 127.5, offset=-1.0, name="rescale")
    backbone = getattr(keras.applications, config["backbone"])(
        input_shape=(size, size, 3), include_top=False, pooling="avg",
        weights="imagenet" if config["pretrained"] else None)
    backbone.name = "backbone"
    backbone.trainable = not config["pretrained"]
    inputs = keras.Input((size, size, 3), name="image")
    x = inputs
    if aug["flip"]:
        x = keras.layers.RandomFlip("horizontal")(x)
    x = keras.layers.RandomRotation(aug["rotation"])(x)
    x = keras.layers.RandomZoom(aug["zoom"])(x)
    x = keras.layers.RandomContrast(aug["contrast"], value_range=(0, 255))(x)
    x = keras.layers.RandomBrightness(aug["brightness"], value_range=(0, 255))(x)
    x = backbone(rescale(x), training=False if config["pretrained"] else None)
    x = keras.layers.Dropout(config["dropout"])(x)
    return keras.Model(inputs, keras.layers.Dense(classes, activation="softmax", name="scores")(x))


def compile_and_fit(model, data, config: dict, stage: dict, path: Path) -> None:
    def smoothed(y_true, y_pred):
        n = y_pred.shape[-1]
        return keras.losses.categorical_crossentropy(
            keras.ops.one_hot(keras.ops.cast(keras.ops.reshape(y_true, (-1,)), "int32"), n), y_pred,
            label_smoothing=config["label_smoothing"])

    model.compile(keras.optimizers.Adam(stage["learning_rate"]), smoothed, metrics=["accuracy"])
    best = keras.callbacks.ModelCheckpoint(path, monitor="val_loss", save_best_only=True)
    stop = keras.callbacks.EarlyStopping("val_loss", patience=config["early_stopping_patience"],
                                         restore_best_weights=True)
    model.fit(data["train"], validation_data=data["val"], epochs=stage["epochs"],
              callbacks=[best, stop], verbose=2)
    # The loss is only needed for training; without it the file loads anywhere.
    model.compile()
    model.save(path)


def report(model, data, name: str, path: Path | None = None, labels: list[str] | None = None) -> None:
    truth = np.concatenate([y.numpy() for _, y in data])
    scores = model.predict(data, verbose=0)
    summary = {}
    for k in (1, 5):
        hits = topk_hits(scores, [{int(t)} for t in truth], k)
        low, high = wilson(int(hits.sum()), len(hits))
        summary[f"top{k}"] = {"value": float(hits.mean()), "ci95": [low, high]}
        print(f"{name} top-{k}: {hits.mean():.3f} (95% {low:.2f}-{high:.2f}, n={len(hits)})")
    if path:
        summary["per_class"] = per_class([labels[t] for t in truth],
                                         [labels[t] for t in scores.argmax(1)])
        path.write_text(json.dumps(summary, ensure_ascii=False, indent=1), encoding="utf8")
