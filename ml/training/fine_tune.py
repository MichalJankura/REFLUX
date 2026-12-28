"""Continues a run of train.py with the end of the backbone unfrozen."""
import argparse
import json
from pathlib import Path

import keras

from common import compile_and_fit, load_split, report


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("run", type=Path)
    p.add_argument("--epochs", type=int, help="overrides the configuration")
    a = p.parse_args()
    info = json.loads((a.run / "run.json").read_text(encoding="utf8"))
    config = info["config"]
    stage = config["fine_tune"] | ({"epochs": a.epochs} if a.epochs else {})
    data = load_split(json.loads(Path(info["split"]).read_text(encoding="utf8")), config)
    model = keras.models.load_model(a.run / "model.keras")
    backbone = model.get_layer("backbone")
    backbone.trainable = True
    for layer in backbone.layers[: -stage["unfreeze_last_layers"]]:
        layer.trainable = False
    for layer in backbone.layers:
        # Their statistics come from far more pictures than we have.
        if isinstance(layer, keras.layers.BatchNormalization):
            layer.trainable = False
    compile_and_fit(model, data, config, stage, a.run / "model.keras")
    report(model, data["val"], "validation")
    # Looked at once, after all decisions were made on the validation part.
    report(model, data["test"], "test", a.run / "test.json", info["labels"])


if __name__ == "__main__":
    main()
