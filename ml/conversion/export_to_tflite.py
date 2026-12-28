"""Exports a trained run as a FP32 .tflite with 0-255 RGB input.

    python conversion/export_to_tflite.py training/runs/my_food
"""
import argparse
import json
from pathlib import Path

import keras
import numpy as np
import tensorflow as tf
from tensorflow.python.framework.convert_to_constants import convert_variables_to_constants_v2


def inference_model(run: Path) -> keras.Model:
    """Without augmentation, which only matters in training."""
    model = keras.models.load_model(run / "model.keras")
    size = model.input_shape[1]
    inputs = keras.Input((size, size, 3), batch_size=1, name="image")
    x = model.get_layer("backbone")(model.get_layer("rescale")(inputs), training=False)
    return keras.Model(inputs, model.get_layer("scores")(x))


def converter(model: keras.Model) -> tf.lite.TFLiteConverter:
    shape = tf.TensorSpec(model.input_shape, tf.float32, name="image")
    function = tf.function(lambda image: model(image, training=False), input_signature=[shape])
    # The weights become constants; the runtime of the app has no variables.
    frozen = convert_variables_to_constants_v2(function.get_concrete_function())
    return tf.lite.TFLiteConverter.from_concrete_functions([frozen])


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("run", type=Path)
    a = p.parse_args()
    model = inference_model(a.run)
    data = converter(model).convert()
    out = a.run / "model_fp32.tflite"
    out.write_bytes(data)
    labels = json.loads((a.run / "run.json").read_text(encoding="utf8"))["labels"]
    (a.run / "labels.txt").write_text("\n".join(labels) + "\n", encoding="utf8", newline="\n")

    # The converted file has to compute the same as the trained model.
    from ai_edge_litert.interpreter import Interpreter
    interpreter = Interpreter(model_path=str(out))
    interpreter.allocate_tensors()
    x = np.random.default_rng(1).uniform(0, 255, model.input_shape).astype(np.float32)
    interpreter.set_tensor(interpreter.get_input_details()[0]["index"], x)
    interpreter.invoke()
    y = interpreter.get_tensor(interpreter.get_output_details()[0]["index"])
    difference = float(np.abs(y - model(x, training=False).numpy()).max())
    print(f"{out} {len(data) / 1e6:.1f} MB, largest difference to Keras {difference:.6f}")
    if not difference <= 1e-3:  # also catches NaN
        raise SystemExit("The exported model does not match the trained one.")


if __name__ == "__main__":
    main()
