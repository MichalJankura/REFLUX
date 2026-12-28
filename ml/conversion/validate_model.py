"""Checks that a packaged model does what its metadata says.

    python conversion/validate_model.py [--package DIR] [--photos DIR] [--fixtures DIR]

Compares the default backend (XNNPACK) with the plain kernels, and writes the
reference values the Dart tests have to reproduce (--fixtures).
"""
import argparse
import hashlib
import json
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(ROOT / "inference"), str(ROOT / "evaluation"), str(ROOT / "conversion")]
from metrics import group_probabilities  # noqa: E402
from package_model import self_test_pattern  # noqa: E402
from predict import PACKAGE, Classifier, preprocess  # noqa: E402


def drawn_plate() -> Image.Image:
    """A generated picture: free of rights and lossless as PNG."""
    rng = np.random.default_rng(7)
    noise = rng.integers(0, 40, (227, 301, 3))
    image = Image.fromarray((np.array([120, 84, 60]) + noise).astype(np.uint8))
    d = ImageDraw.Draw(image)
    d.ellipse((40, 10, 260, 218), fill=(238, 236, 230), outline=(180, 176, 170), width=5)
    for _ in range(160):
        x, y = rng.integers(85, 200), rng.integers(55, 160)
        r = rng.integers(4, 11)
        d.ellipse((x, y, x + r, y + r), fill=tuple(int(v) for v in rng.integers([190, 170, 90], [250, 225, 150])))
    return image


def check(condition: bool, what: str) -> None:
    print(("ok    " if condition else "WRONG ") + what)
    if not condition:
        raise SystemExit(1)


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--package", type=Path, default=PACKAGE)
    p.add_argument("--photos", type=Path, default=ROOT / "evaluation/test_images")
    p.add_argument("--limit", type=int, default=150)
    p.add_argument("--fixtures", type=Path)
    a = p.parse_args()
    meta = json.loads((a.package / "metadata.json").read_text(encoding="utf8"))
    labels = (a.package / meta["labels_file"]).read_bytes()
    dishes = json.loads(labels)["dishes"]
    model_path = a.package / meta["model_file"]

    check(hashlib.sha256(model_path.read_bytes()).hexdigest() == meta["model_sha256"], "model checksum")
    check(hashlib.sha256(labels).hexdigest() == meta["labels_sha256"], "labels checksum")
    fast, plain = Classifier(model_path), Classifier(model_path, reference_kernels=True)
    size = meta["input_width"]
    check(fast.input["shape"].tolist() == [1, meta["input_height"], size, 3], "input shape")
    check(fast.input["dtype"].__name__ == meta["input_dtype"], "input type")
    check(fast.output["shape"].tolist() == [1, meta["class_count"]], "output shape")
    check(fast.output["dtype"].__name__ == meta["output_dtype"], "output type")
    check(all(0 <= c < meta["class_count"] for d in dishes for c in d["classes"]), "label classes")

    pattern = plain(self_test_pattern(size))
    test = meta["self_test"]
    check(np.allclose(pattern[test["classes"]], test["probabilities"], atol=1e-5), "self test values")
    if meta["output_activation"] == "softmax":
        # An 8-bit output rounds the many tiny probabilities to zero, so the
        # sum may stay below 1. Logits would be far outside of this range.
        check(0.5 < pattern.sum() < 1.05 and pattern.min() >= 0,
              f"output looks like probabilities (sum {pattern.sum():.3f})")

    pre = meta["preprocessing"]
    photos = sorted(f for f in a.photos.glob("*.*") if f.suffix in (".jpg", ".png"))
    photos = photos[:: max(1, len(photos) // a.limit)][: a.limit]
    if photos:
        worst, same = 0.0, 0
        for f in photos:
            x = preprocess(Image.open(f), size, pre["crop"], pre["crop_fraction"])
            u, v = fast(x), plain(x)
            worst = max(worst, float(np.abs(u - v).max()))
            same += int(u.argmax() == v.argmax())
        print(f"XNNPACK against plain kernels on {len(photos)} photos: "
              f"largest difference {worst:.4f}, same first class {same}/{len(photos)}")

    if a.fixtures:
        a.fixtures.mkdir(parents=True, exist_ok=True)
        image = drawn_plate()
        image.save(a.fixtures / "plate.png")
        cases = []
        for crop, fraction in (("none", 1.0), ("center", 1.0), ("center", 0.875)):
            x = preprocess(image, size, crop, fraction)
            scores = group_probabilities(plain(x)[None], dishes)[0]
            order = np.argsort(-scores, kind="stable")[: meta["top_k"]]
            cases.append({
                "crop": crop, "crop_fraction": fraction,
                "input_sha256": hashlib.sha256(x.tobytes()).hexdigest(),
                "first_pixels": x[0, :4].flatten().tolist(),
                "top": [{"id": dishes[i]["id"], "confidence": round(float(scores[i]), 6)} for i in order],
            })
        (a.fixtures / "parity.json").write_text(
            json.dumps({"model_sha256": meta["model_sha256"], "cases": cases}, indent=1) + "\n",
            encoding="utf8", newline="\n")
        print(f"fixtures -> {a.fixtures}")


if __name__ == "__main__":
    main()
