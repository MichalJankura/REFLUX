"""Trains the new layers of an own classifier; the backbone stays fixed.

    python training/train.py datasets/prepared/my_food/split.json --run training/runs/my_food
    python training/fine_tune.py training/runs/my_food
"""
import argparse
import json
from pathlib import Path

import yaml

from common import build_model, compile_and_fit, load_split, report

ROOT = Path(__file__).resolve().parents[1]


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("split", type=Path)
    p.add_argument("--config", type=Path, default=ROOT / "training/config.yaml")
    p.add_argument("--run", type=Path, required=True)
    p.add_argument("--epochs", type=int, help="overrides the configuration")
    a = p.parse_args()
    config = yaml.safe_load(a.config.read_text(encoding="utf8"))
    if a.epochs:
        config["head"]["epochs"] = a.epochs
    split = json.loads(a.split.read_text(encoding="utf8"))
    a.run.mkdir(parents=True, exist_ok=True)
    (a.run / "run.json").write_text(json.dumps(
        {"config": config, "split": str(a.split.resolve()), "labels": split["labels"]},
        ensure_ascii=False, indent=1), encoding="utf8")
    data = load_split(split, config)
    model = build_model(len(split["labels"]), config)
    compile_and_fit(model, data, config, config["head"], a.run / "model.keras")
    report(model, data["val"], "validation")


if __name__ == "__main__":
    main()
