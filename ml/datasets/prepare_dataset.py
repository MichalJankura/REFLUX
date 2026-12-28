"""Checks an own dataset and splits it into training, validation and test.

    python datasets/prepare_dataset.py datasets/raw/my_food --out datasets/prepared/my_food

Expects one folder per class and a sources.csv with the columns
file,license,source (path relative to the dataset). Pictures without an allowed
licence are refused: a model must not be trained on material of unclear origin.
"""
import argparse
import csv
import hashlib
import json
import sys
from collections import Counter, defaultdict
from pathlib import Path

import numpy as np
import yaml
from PIL import Image, ImageOps

ROOT = Path(__file__).resolve().parents[1]
SUFFIXES = {".jpg", ".jpeg", ".png", ".webp"}


def fingerprint(image: Image.Image) -> int:
    """64-bit difference hash: nearly the same for resized or recompressed copies."""
    small = np.asarray(ImageOps.exif_transpose(image).convert("L").resize((9, 8)), dtype=int)
    return int("".join("1" if v else "0" for v in (small[:, 1:] > small[:, :-1]).flatten()), 2)


def group_duplicates(prints: list[int], distance: int = 4) -> list[int]:
    """Same number for near-identical pictures, so they land in one split."""
    group = list(range(len(prints)))
    values = np.array(prints, dtype=np.uint64)
    for i in range(len(prints)):
        near = np.bitwise_count(values[:i] ^ values[i]) <= distance
        if near.any():
            group[i] = group[int(np.argmax(near))]
    return group


def allowed(name: str, allow: list[str]) -> bool:
    parts = name.lower().replace(" ", "-").split("-")
    return not {"nc", "nd"} & set(parts) and any(name.lower().startswith(a) for a in allow)


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("dataset", type=Path)
    p.add_argument("--out", type=Path, required=True)
    p.add_argument("--min-per-class", type=int, default=50)
    p.add_argument("--min-side", type=int, default=200)
    p.add_argument("--shares", type=float, nargs=3, default=(0.7, 0.15, 0.15))
    p.add_argument("--seed", type=int, default=1)
    a = p.parse_args()
    allow = yaml.safe_load((ROOT / "datasets/dataset_config.yaml").read_text(encoding="utf8"))["allowed_licenses"]
    if abs(sum(a.shares) - 1) > 1e-6:
        raise SystemExit("--shares must add up to 1")
    table = a.dataset / "sources.csv"
    if not table.exists():
        raise SystemExit(f"{table} is missing: every picture needs a licence and a source.")
    with table.open(encoding="utf8", newline="") as f:
        sources = {row["file"].replace("\\", "/"): row for row in csv.DictReader(f)}

    problems, items = Counter(), []
    exact: dict[str, str] = {}
    for path in sorted(q for q in a.dataset.rglob("*") if q.suffix.lower() in SUFFIXES):
        name = path.relative_to(a.dataset).as_posix()
        source = sources.get(name)
        if source is None or not source["source"].strip():
            problems["no source"] += 1
            continue
        if not allowed(source["license"], allow):
            problems["licence not allowed"] += 1
            continue
        try:
            with Image.open(path) as image:
                image.load()
                if min(image.size) < a.min_side:
                    problems["too small"] += 1
                    continue
                mark = fingerprint(image)
        except Exception:
            problems["unreadable"] += 1
            continue
        digest = hashlib.sha256(path.read_bytes()).hexdigest()
        label = path.relative_to(a.dataset).parts[0]
        if digest in exact:
            problems["same file twice" if exact[digest] == label else "same file in two classes"] += 1
            continue
        exact[digest] = label
        items.append({"file": name, "label": label, "license": source["license"],
                      "source": source["source"], "sha256": digest, "print": mark})

    counts = Counter(i["label"] for i in items)
    small = {label for label, n in counts.items() if n < a.min_per_class}
    items = [i for i in items if i["label"] not in small]
    if len({i["label"] for i in items}) < 2:
        raise SystemExit(f"Not enough data. Problems: {dict(problems)}, small classes: {sorted(small)}")

    rng = np.random.default_rng(a.seed)
    by_label = defaultdict(list)
    for item, group in zip(items, group_duplicates([i["print"] for i in items])):
        item["group"] = group
        by_label[item["label"]].append(item)
    # A group may span classes; the first class to place it decides the split.
    split_of: dict[int, str] = {}
    for label in sorted(by_label):
        groups = defaultdict(list)
        for item in by_label[label]:
            groups[item["group"]].append(item)
        keys = [sorted(groups)[k] for k in rng.permutation(len(groups))]
        total, placed = len(by_label[label]), 0
        for key in keys:
            share = placed / total
            wanted = "train" if share < a.shares[0] else "val" if share < sum(a.shares[:2]) else "test"
            split = split_of.setdefault(key, wanted)
            for item in groups[key]:
                item["split"] = split
            placed += len(groups[key])

    a.out.mkdir(parents=True, exist_ok=True)
    for item in items:
        del item["print"]
    result = {"dataset": str(a.dataset.resolve()), "seed": a.seed, "labels": sorted(by_label), "items": items}
    (a.out / "split.json").write_text(json.dumps(result, ensure_ascii=False, indent=1), encoding="utf8")
    print("problems:", dict(problems) or "none", "| classes left out:", sorted(small) or "none")
    for label in sorted(by_label):
        print(f"  {label:28s}", dict(Counter(i["split"] for i in by_label[label])))
    print(f"{len(items)} pictures -> {a.out / 'split.json'}")


if __name__ == "__main__":
    sys.exit(main())
