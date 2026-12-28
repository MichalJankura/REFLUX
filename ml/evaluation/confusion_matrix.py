"""Confusion matrix from a result of training/evaluate.py.

    python evaluation/confusion_matrix.py commons

Writes <dataset>_confusion.csv and prints the most frequent mistakes. With
2,000 possible answers most columns would be empty, so answers outside of the
tested dishes are summed up in "other".
"""
import argparse
import csv
from collections import Counter
from pathlib import Path

import numpy as np

RESULTS = Path(__file__).resolve().parent / "results"


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("dataset")
    p.add_argument("--top", type=int, default=15)
    a = p.parse_args()
    data = np.load(RESULTS / f"{a.dataset}.npz")
    known = data["split"] == "dish"
    truth, predicted = data["truth"][known].tolist(), data["predicted"][known].tolist()
    names = sorted(set(truth))
    counts = Counter((t, q if q in names else "other") for t, q in zip(truth, predicted))
    out = RESULTS / f"{a.dataset}_confusion.csv"
    with out.open("w", encoding="utf8", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(["true \\ predicted", *names, "other"])
        for t in names:
            writer.writerow([t, *(counts[t, q] for q in [*names, "other"])])
    print(out)
    for (t, q), n in Counter((t, q) for t, q in zip(truth, predicted) if t != q).most_common(a.top):
        print(f"  {n:3d}x {t} -> {q}")


if __name__ == "__main__":
    main()
