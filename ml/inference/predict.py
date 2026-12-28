"""Reference inference. The Dart code in the app must give the same numbers.

    python inference/predict.py photo.jpg [--package models/exported/food_classifier_v1]
"""
import argparse
import json
from pathlib import Path

import numpy as np
from ai_edge_litert.interpreter import Interpreter, OpResolverType
from PIL import Image, ImageOps

ROOT = Path(__file__).resolve().parents[1]
PACKAGE = ROOT / "models/exported/food_classifier_v1"


def _area_weights(source: int, start: float, length: float, target: int) -> np.ndarray:
    """Row t: share of every source pixel in target pixel t."""
    scale = length / target
    edges = start + np.arange(target + 1) * scale
    pixels = np.arange(source)
    low = np.maximum(edges[:-1, None], pixels[None, :])
    high = np.minimum(edges[1:, None], pixels[None, :] + 1)
    return np.clip(high - low, 0, None) / scale


def preprocess(image: Image.Image, size: int, crop: str = "center", fraction: float = 1.0) -> np.ndarray:
    """Upright RGB, cropped and area-averaged to size x size, values 0-255."""
    image = ImageOps.exif_transpose(image).convert("RGB")
    pixels = np.asarray(image, dtype=np.float64)
    h, w, _ = pixels.shape
    if crop == "center":
        side = min(h, w) * fraction
        ch = cw = side
    elif crop == "none":
        ch, cw = h, w
    else:
        raise ValueError(crop)
    wy = _area_weights(h, (h - ch) / 2, ch, size)
    wx = _area_weights(w, (w - cw) / 2, cw, size)
    out = np.einsum("yh,hwc,xw->yxc", wy, pixels, wx, optimize=True)
    return np.floor(out + 0.5).clip(0, 255).astype(np.uint8)


class Classifier:
    def __init__(self, path: Path, threads: int = 4, reference_kernels: bool = False):
        self.interpreter = Interpreter(
            model_path=str(path), num_threads=threads,
            experimental_op_resolver_type=OpResolverType.BUILTIN_WITHOUT_DEFAULT_DELEGATES
            if reference_kernels else OpResolverType.AUTO,
        )
        self.interpreter.allocate_tensors()
        self.input = self.interpreter.get_input_details()[0]
        self.output = self.interpreter.get_output_details()[0]
        self.size = int(self.input["shape"][1])

    def __call__(self, pixels: np.ndarray) -> np.ndarray:
        """Probabilities for a uint8 RGB picture of the input size."""
        x = pixels[None]
        if self.input["dtype"] != np.uint8:
            # Own models take 0-255 floats and normalise inside the graph.
            x = x.astype(self.input["dtype"])
        self.interpreter.set_tensor(self.input["index"], x)
        self.interpreter.invoke()
        y = self.interpreter.get_tensor(self.output["index"])[0].astype(np.float64)
        scale, zero = self.output["quantization"]
        return (y - zero) * scale if scale else y


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("images", nargs="+", type=Path)
    p.add_argument("--package", type=Path, default=PACKAGE)
    a = p.parse_args()
    meta = json.loads((a.package / "metadata.json").read_text(encoding="utf8"))
    dishes = json.loads((a.package / meta["labels_file"]).read_text(encoding="utf8"))["dishes"]
    model = Classifier(a.package / meta["model_file"])
    pre = meta["preprocessing"]
    for path in a.images:
        probs = model(preprocess(Image.open(path), model.size, pre["crop"], pre["crop_fraction"]))
        ranked = sorted(((sum(probs[i] for i in d["classes"]), d) for d in dishes),
                        key=lambda t: -t[0])
        print(path.name)
        for confidence, d in ranked[: meta["top_k"]]:
            print(f"  {confidence:5.1%}  {d['name_sk'] or d['name_en']}  ({d['name_en']})")


if __name__ == "__main__":
    main()
