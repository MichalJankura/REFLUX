"""Full integer quantisation (uint8 in and out) with calibration pictures.

    python conversion/quantize.py training/runs/my_food

Reports the accuracy of both files on the validation part; quantisation is
only worth it when the loss is acceptable.
"""
import argparse
import json
import sys
from pathlib import Path

import numpy as np
import tensorflow as tf
from PIL import Image

from export_to_tflite import converter, inference_model

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "inference"))
from predict import Classifier, preprocess  # noqa: E402


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("run", type=Path)
    p.add_argument("--calibration", type=int, default=200)
    p.add_argument("--check", type=int, default=500)
    a = p.parse_args()
    split = json.loads(Path(json.loads((a.run / "run.json").read_text(encoding="utf8"))["split"])
                       .read_text(encoding="utf8"))
    model = inference_model(a.run)
    size, folder = model.input_shape[1], Path(split["dataset"])
    rng = np.random.default_rng(1)

    def pictures(part: str, count: int):
        items = [i for i in split["items"] if i["split"] == part]
        for k in rng.permutation(len(items))[:count]:
            with Image.open(folder / items[k]["file"]) as image:
                yield preprocess(image, size, "none"), split["labels"].index(items[k]["label"])

    c = converter(model)
    c.optimizations = [tf.lite.Optimize.DEFAULT]
    c.representative_dataset = lambda: ([x[None].astype(np.float32)] for x, _ in pictures("train", a.calibration))
    c.target_spec.supported_ops = [tf.lite.OpsSet.TFLITE_BUILTINS_INT8]
    c.inference_input_type = c.inference_output_type = tf.uint8
    out = a.run / "model_uint8.tflite"
    out.write_bytes(c.convert())

    checked = list(pictures("val", a.check))
    for name in ("model_fp32.tflite", "model_uint8.tflite"):
        path = a.run / name
        if path.exists():
            run = Classifier(path)
            right = np.mean([run(x).argmax() == y for x, y in checked])
            print(f"{name:20s} {path.stat().st_size / 1e6:5.1f} MB  top-1 {right:.3f} on {len(checked)} pictures")


if __name__ == "__main__":
    main()
