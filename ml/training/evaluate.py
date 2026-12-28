"""Measures a packaged model on pictures it was not trained on.

    python training/evaluate.py food101 [--per-class 40]
    python training/evaluate.py commons
    python training/evaluate.py commons --degrade blur    # or dark, small, noise

Writes evaluation/results/<dataset>.json and .npz (for confusion_matrix.py).
Half of the pictures picks the thresholds, the other half reports what they do.
"""
import argparse
import io
import json
import os
import sys
import zlib
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

import numpy as np
import yaml
from PIL import Image, ImageFilter, ImageOps

ROOT = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(ROOT / "inference"), str(ROOT / "evaluation"), str(ROOT / "conversion")]
from metrics import group_probabilities, per_class, topk_hits, wilson  # noqa: E402
from package_model import SOURCE, read_labels  # noqa: E402

RESULTS = ROOT / "evaluation/results"


def load_food101(per_class_count: int):
    """Validation split of Food-101 (local measurement only, see datasets/README.md)."""
    import pyarrow.parquet as pq

    mapping = yaml.safe_load((ROOT / "evaluation/food101_map.yaml").read_text(encoding="utf8"))
    rng = np.random.default_rng(1)
    for path in sorted((ROOT / "datasets/raw").glob("food101_val*.parquet")):
        f = pq.ParquetFile(path)
        info = json.loads(f.schema_arrow.metadata[b"huggingface"])["info"]
        names = info["features"]["label"]["names"]
        table = f.read()
        labels = np.array(table["label"].to_pylist())
        for c in sorted(set(labels.tolist())):
            for i in rng.permutation(np.where(labels == c)[0])[:per_class_count]:
                yield names[c], "dish" if mapping[names[c]] else "missing", mapping[names[c]], \
                    table["image"][int(i)].as_py()["bytes"]


def load_commons(_):
    folder = ROOT / "evaluation/test_images"
    excluded = set(yaml.safe_load((ROOT / "datasets/exclusions.yaml").read_text(encoding="utf8")))
    for m in json.loads((folder / "manifest.json").read_text(encoding="utf8")):
        if m["file"] not in excluded:
            yield m["dish"], m["split"], m["labels"], (folder / m["file"]).read_bytes()


def degrade(image: Image.Image, how: str | None) -> Image.Image:
    """Artificially worse copies; real bad photos may behave differently."""
    if how is None:
        return image
    image = ImageOps.exif_transpose(image).convert("RGB")
    short = min(image.size)
    if how == "blur":
        return image.filter(ImageFilter.GaussianBlur(short * 0.015))
    if how == "small":
        return image.resize([max(1, round(v * 64 / short)) for v in image.size])
    pixels = np.asarray(image, dtype=np.float64)
    if how == "dark":
        pixels = pixels * 0.2
    noise = np.random.default_rng(1).normal(0, 8 if how == "dark" else 40, pixels.shape)
    return Image.fromarray((pixels + noise).clip(0, 255).astype(np.uint8))


def run(job) -> np.ndarray:
    from predict import Classifier, preprocess

    package, pre, how, pictures = job
    model = Classifier(Path(package) / "model.tflite", threads=1)
    return np.array([model(preprocess(degrade(Image.open(io.BytesIO(p)), how), model.size, pre["crop"],
                                      pre["crop_fraction"])) for p in pictures], dtype=np.float32)


def rates(confidence, right, known, threshold) -> dict:
    shown = confidence >= threshold
    return {
        "threshold": round(float(threshold), 2),
        "answered_known": float(shown[known].mean()),
        "precision_when_answered": float(right[shown].mean()) if shown.any() else None,
        "answered_unknown": float(shown[~known].mean()) if (~known).any() else None,
    }


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("dataset", choices=["food101", "commons"])
    p.add_argument("--package", type=Path, default=ROOT / "models/exported/food_classifier_v1")
    p.add_argument("--per-class", type=int, default=40)
    p.add_argument("--crop", help="try another crop than the package has: none, center or both")
    p.add_argument("--degrade", choices=["blur", "dark", "small", "noise"])
    a = p.parse_args()
    meta = json.loads((a.package / "metadata.json").read_text(encoding="utf8"))
    dishes = json.loads((a.package / "labels.json").read_text(encoding="utf8"))["dishes"]
    classes = read_labels(SOURCE / "labelmap.csv")
    items = list((load_food101 if a.dataset == "food101" else load_commons)(a.per_class))
    pictures = [i[3] for i in items]

    def predict(crop: str) -> np.ndarray:
        pre = meta["preprocessing"] | {"crop": crop}
        n = min(8, max(1, (os.cpu_count() or 2) - 2))
        parts = [(str(a.package), pre, a.degrade, pictures[k * len(pictures) // n:(k + 1) * len(pictures) // n])
                 for k in range(n)]
        with ProcessPoolExecutor(n) as pool:
            return np.concatenate([r for r in pool.map(run, parts) if len(r)])

    crop = a.crop or meta["preprocessing"]["crop"]
    probs = (predict("none") + predict("center")) / 2 if crop == "both" else predict(crop)

    truth = [i[0] for i in items]
    split = np.array([i[1] for i in items])
    known = split == "dish"
    class_ok = [{n for n, name in enumerate(classes) if name in set(i[2])} for i in items]
    dish_ok = [{n for n, d in enumerate(dishes) if ok & set(d["classes"])} for ok in class_ok]
    grouped = group_probabilities(probs, dishes)
    report = {"dataset": a.dataset, "model_id": meta["model_id"], "crop": crop, "degrade": a.degrade,
              "images": len(items), "images_of_supported_dishes": int(known.sum()),
              "supported_classes": len({t for t, k in zip(truth, known) if k}),
              "classes": len(set(truth))}
    for name, scores, ok in (("raw_classes", probs, class_ok), ("grouped_dishes", grouped, dish_ok)):
        report[name] = {}
        for k in (1, 3, 5):
            hits = topk_hits(scores[known], [o for o, y in zip(ok, known) if y], k)
            low, high = wilson(int(hits.sum()), len(hits))
            report[name][f"top{k}"] = {"value": float(hits.mean()), "ci95": [low, high]}

    top = grouped.argmax(1)
    confidence = grouped.max(1)
    right = np.array([t in ok for t, ok in zip(top.tolist(), dish_ok)])
    # Stable halves, independent of the order of the files.
    half = np.array([zlib.crc32(b) % 2 == 0 for b in pictures])
    sweep = [rates(confidence[half], right[half], known[half], t) for t in np.arange(0, 0.96, 0.05)]
    report["threshold_sweep_on_tuning_half"] = sweep
    report["thresholds_on_test_half"] = {
        name: rates(confidence[~half], right[~half], known[~half], value)
        for name, value in meta["thresholds"].items()}
    # A wrong answer that is another tested dish has to carry that dish's name,
    # otherwise it would not count against its precision.
    key_of: dict[int, str] = {}
    for t, ok, k in zip(truth, dish_ok, known):
        if k:
            for j in ok:
                key_of.setdefault(j, t)
    predicted = [t if ok else key_of.get(j, dishes[j]["name_en"])
                 for t, ok, j in zip(truth, right, top.tolist())]
    report["per_class"] = per_class([t for t, k in zip(truth, known) if k],
                                    [q for q, k in zip(predicted, known) if k])
    report["answered_over_all_pictures"] = {
        name: rates(confidence, right, known, value) for name, value in meta["thresholds"].items()}
    for name in ("precision", "recall", "f1"):
        report[f"macro_{name}"] = float(np.mean([v[name] for v in report["per_class"].values()]))
    RESULTS.mkdir(parents=True, exist_ok=True)
    suffix = "" if crop == meta["preprocessing"]["crop"] else f"_{crop}"
    suffix += f"_{a.degrade}" if a.degrade else ""
    (RESULTS / f"{a.dataset}{suffix}.json").write_text(
        json.dumps(report, ensure_ascii=False, indent=1), encoding="utf8")
    np.savez_compressed(RESULTS / f"{a.dataset}{suffix}.npz", truth=truth, predicted=predicted,
                        split=split, confidence=confidence, right=right)

    print({k: v for k, v in report.items() if isinstance(v, (int, str))})
    for name in ("raw_classes", "grouped_dishes"):
        print(name, {k: f"{v['value']:.3f} ({v['ci95'][0]:.2f}-{v['ci95'][1]:.2f})"
                     for k, v in report[name].items()})
    for r in sweep[2:16]:
        print({k: v if v is None else round(v, 3) for k, v in r.items()})
    print({k: round(report[k], 3) for k in ("macro_precision", "macro_recall", "macro_f1")})
    print("test half", report["thresholds_on_test_half"])


if __name__ == "__main__":
    main()
