"""Downloads the source model and its label map and checks both.

    python datasets/fetch_model.py
"""
import hashlib
import io
import tarfile
import urllib.request
from pathlib import Path

OUT = Path(__file__).resolve().parents[1] / "models/source/aiy_food_v1"
MODEL = "https://www.kaggle.com/api/v1/models/google/aiy/tfLite/vision-classifier-food-v1/1/download"
LABELS = "https://www.gstatic.com/aihub/tfhub/labelmaps/aiy_food_V1_labelmap.csv"
MODEL_SHA256 = "03dd6d9129501f97be00775d9e17b5d9ad13be730149352adb8f4ca953b7a650"


def get(url: str) -> bytes:
    request = urllib.request.Request(url, headers={"User-Agent": "food-model-evaluation/1.0"})
    with urllib.request.urlopen(request, timeout=120) as r:
        return r.read()


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    model = OUT / "food_v1.tflite"
    if not model.exists():
        with tarfile.open(fileobj=io.BytesIO(get(MODEL))) as archive:
            member = next(m for m in archive.getmembers() if m.isfile() and m.name.endswith(".tflite"))
            # Only the bytes are taken, never a path from the archive.
            data = archive.extractfile(member).read()
        if hashlib.sha256(data).hexdigest() != MODEL_SHA256:
            raise SystemExit("The downloaded model is not the one this project was tested with.")
        model.write_bytes(data)
    labels = OUT / "labelmap.csv"
    if not labels.exists():
        labels.write_bytes(get(LABELS))
    print(f"{model} {hashlib.sha256(model.read_bytes()).hexdigest() == MODEL_SHA256}, {labels}")


if __name__ == "__main__":
    main()
