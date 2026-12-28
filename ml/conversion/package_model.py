"""Builds the folder the app ships: model, labels, metadata, licence.

    python conversion/package_model.py            # models/exported/food_classifier_v1
    python conversion/package_model.py --install  # and copy it to assets/ml/

An own model, trained with training/:

    python conversion/package_model.py --run training/runs/my_food --file model_uint8.tflite \\
        --id my_food_v1 --license "CC-BY-4.0" --license-file LICENSE.txt
"""
import argparse
import csv
import hashlib
import json
import re
import shutil
import sys
import unicodedata
from pathlib import Path

import numpy as np
import yaml
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "inference"))
from predict import Classifier, preprocess  # noqa: E402

SOURCE = ROOT / "models/source/aiy_food_v1"
MODEL_SHA256 = "03dd6d9129501f97be00775d9e17b5d9ad13be730149352adb8f4ca953b7a650"
# The published label map has two unescaped quotes that cut the name short.
REPAIRED = {'"Peanut butter': "Peanut butter, banana and bacon sandwich",
            '"Bacon': "Bacon, egg and cheese sandwich"}


def read_labels(path: Path) -> list[str]:
    names = []
    for line in path.read_text(encoding="utf8").splitlines()[1:]:
        raw = line.split(",", 1)[1]
        first = next(csv.reader([raw]))[0]
        names.append(REPAIRED.get('"' + first.split(",")[0].strip('"'), first)
                     if raw.startswith('"') else raw)
    return names


def slug(name: str) -> str:
    plain = unicodedata.normalize("NFKD", name).encode("ascii", "ignore").decode().lower()
    return re.sub(r"[^a-z0-9]+", "_", plain).strip("_")


def build_dishes(names: list[str], catalogue: dict, foods: set[str], recipes: set[str]) -> list[dict]:
    index: dict[str, list[int]] = {}
    for i, name in enumerate(names):
        index.setdefault(name, []).append(i)
    errors, used, dishes = [], {}, []
    for name_sk, entry in catalogue.items():
        classes = []
        for name in entry["is"]:
            if name not in index:
                errors.append(f"{name_sk}: the model has no class '{name}'")
            elif name in used:
                errors.append(f"{name}: in both '{used[name]}' and '{name_sk}'")
            else:
                used[name] = name_sk
                classes += index[name]
        errors += [f"{name_sk}: unknown food '{f}'" for f in entry.get("foods", []) if f not in foods]
        if entry.get("recipe") and entry["recipe"] not in recipes:
            errors.append(f"{name_sk}: unknown recipe '{entry['recipe']}'")
        first = next((n for n in entry["is"] if n in index), name_sk)
        dishes.append({"id": slug(first), "name_en": first, "name_sk": name_sk,
                       "classes": sorted(classes), "foods": entry.get("foods", []),
                       "recipe": entry.get("recipe")})
    if errors:
        raise SystemExit("\n".join(errors))
    for name, classes in index.items():
        # Entries such as "/g/11b8_rxx4d" never got a readable name. They are
        # left out, so the app treats a hit there as an unknown dish.
        if name in used or name == "__background__" or re.match(r"^/[gm]/", name):
            continue
        dishes.append({"id": slug(name), "name_en": name, "name_sk": None,
                       "classes": classes, "foods": [], "recipe": None})
    seen: dict[str, int] = {}
    for d in dishes:
        d["id"] = d["id"] or f"class_{d['classes'][0]}"
        seen[d["id"]] = seen.get(d["id"], 0) + 1
        if seen[d["id"]] > 1:
            d["id"] += f"_{d['classes'][0]}"
    return dishes


def self_test_pattern(size: int) -> np.ndarray:
    y, x = np.mgrid[0:size, 0:size]
    pixels = np.stack([(x * 5 + y * 3) % 256, (x * y // 8) % 256, (255 - x + y * 7) % 256], -1)
    return pixels.astype(np.uint8)


def self_test(model: Classifier) -> dict:
    """A picture made by formula and the answer of the plain CPU kernels.

    The app repeats it on every device: an accelerator that computes wrong
    numbers is then not used.
    """
    probs = model(self_test_pattern(model.size))
    best = np.argsort(-probs)[:3]
    return {"pattern": "rgb_v1", "classes": best.tolist(),
            "probabilities": [round(float(probs[i]), 6) for i in best], "tolerance": 0.02}


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--out", type=Path)
    p.add_argument("--install", action="store_true")
    own = p.add_argument_group("own model")
    own.add_argument("--run", type=Path)
    own.add_argument("--file", default="model_uint8.tflite")
    own.add_argument("--id")
    own.add_argument("--version", default="1.0.0")
    own.add_argument("--license")
    own.add_argument("--license-file", type=Path)
    a = p.parse_args()

    config = yaml.safe_load((ROOT / "conversion/package_config.yaml").read_text(encoding="utf8"))
    catalogue = yaml.safe_load((ROOT / "conversion/dishes_sk.yaml").read_text(encoding="utf8"))
    license_file = ROOT / "conversion/MODEL_LICENSE.txt"
    if a.run:
        if not (a.id and a.license and a.license_file):
            p.error("an own model needs --id, --license and --license-file")
        data = (a.run / a.file).read_bytes()
        names = (a.run / "labels.txt").read_text(encoding="utf8").splitlines()
        # Only the dishes this model knows.
        catalogue = {k: v | {"is": known} for k, v in catalogue.items()
                     if (known := [n for n in v["is"] if n in names])}
        license_file = a.license_file
        config |= {"model_id": a.id, "model_version": a.version, "model_name": a.id,
                   "license": a.license, "source": f"training/{a.run.name}", "labels_source": "own"}
    else:
        data = (SOURCE / "food_v1.tflite").read_bytes()
        if hashlib.sha256(data).hexdigest() != MODEL_SHA256:
            raise SystemExit("Unexpected model file")
        names = read_labels(SOURCE / "labelmap.csv")
    out = a.out or ROOT / "models/exported" / config["model_id"]

    seed = ROOT.parent / "assets/seed"
    with (seed / "foods.csv").open(encoding="utf8") as f:
        foods = {row["key"] for row in csv.DictReader(f, delimiter=";")}
    recipes = {r["key"] for r in json.loads((seed / "recipes.json").read_text(encoding="utf8"))["recipes"]}
    dishes = build_dishes(names, catalogue, foods, recipes)

    out.mkdir(parents=True, exist_ok=True)
    (out / "model.tflite").write_bytes(data)
    model = Classifier(out / "model.tflite", reference_kernels=True)
    if model.output["shape"][1] != len(names):
        raise SystemExit("Label map does not match the model output")

    def quantization(tensor: dict) -> list:
        scale, zero = tensor["quantization"]
        # Float tensors report 0, which would erase every value.
        return [round(float(scale), 9), int(zero)] if scale else [1.0, 0]

    metadata = config | {
        "input_width": int(model.input["shape"][2]), "input_height": int(model.input["shape"][1]),
        "input_channels": int(model.input["shape"][3]),
        "input_dtype": model.input["dtype"].__name__, "input_quantization": quantization(model.input),
        "output_dtype": model.output["dtype"].__name__, "output_quantization": quantization(model.output),
        "class_count": len(names), "dish_count": len(dishes),
        "model_file": "model.tflite", "labels_file": "labels.json",
        "license_file": "LICENSE.txt",
        "model_sha256": hashlib.sha256(data).hexdigest(), "model_bytes": len(data),
        "self_test": self_test(model),
    }
    lines = ",\n".join(json.dumps(d, ensure_ascii=False) for d in dishes)
    labels = f'{{"format": 1, "model_id": "{config["model_id"]}", "dishes": [\n{lines}\n]}}\n'
    metadata["labels_sha256"] = hashlib.sha256(labels.encode("utf8")).hexdigest()
    (out / "labels.json").write_bytes(labels.encode("utf8"))
    (out / "metadata.json").write_bytes(
        (json.dumps(metadata, ensure_ascii=False, indent=2) + "\n").encode("utf8"))
    shutil.copy(license_file, out / "LICENSE.txt")
    print(f"{len(dishes)} dishes from {len(names)} classes, "
          f"{sum(d['name_sk'] is not None for d in dishes)} with a Slovak name -> {out}")
    if a.install:
        target = ROOT.parent / "assets/ml" / config["model_id"]
        target.mkdir(parents=True, exist_ok=True)
        for f in ("model.tflite", "labels.json", "metadata.json", "LICENSE.txt"):
            shutil.copy(out / f, target / f)
        print(f"Installed to {target}")


if __name__ == "__main__":
    main()
