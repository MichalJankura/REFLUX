"""Metrics shared by all evaluations."""
import numpy as np


def group_probabilities(probs: np.ndarray, dishes: list[dict]) -> np.ndarray:
    """Adds up the classes that belong to one dish: [images, dishes]."""
    out = np.empty((len(probs), len(dishes)))
    for column, dish in enumerate(dishes):
        out[:, column] = probs[:, dish["classes"]].sum(axis=1)
    return out


def topk_hits(scores: np.ndarray, correct: list[set[int]], k: int) -> np.ndarray:
    best = np.argsort(-scores, axis=1, kind="stable")[:, :k]
    return np.array([bool(set(row) & ok) for row, ok in zip(best.tolist(), correct)])


def wilson(hits: int, n: int) -> tuple[float, float]:
    """95% interval of a proportion; honest for small samples."""
    if n == 0:
        return 0.0, 1.0
    z, p = 1.96, hits / n
    mid = (p + z * z / (2 * n)) / (1 + z * z / n)
    half = z * np.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / (1 + z * z / n)
    return float(mid - half), float(mid + half)


def per_class(truth: list[str], predicted: list[str]) -> dict[str, dict]:
    """Precision, recall and F1 of every true class."""
    result = {}
    for name in sorted(set(truth)):
        tp = sum(t == name and p == name for t, p in zip(truth, predicted))
        fp = sum(t != name and p == name for t, p in zip(truth, predicted))
        n = sum(t == name for t in truth)
        precision = tp / (tp + fp) if tp + fp else 0.0
        recall = tp / n
        f1 = 2 * precision * recall / (precision + recall) if precision + recall else 0.0
        result[name] = {"n": n, "precision": precision, "recall": recall, "f1": f1}
    return result
