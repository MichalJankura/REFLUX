"""Downloads openly licensed test photographs from Wikimedia Commons.

Only files whose licence is on the allow list are taken. The manifest records
author, licence and source page of each of them.
"""
import argparse
import html
import json
import re
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

import yaml

API = "https://commons.wikimedia.org/w/api.php"
HEADERS = {"User-Agent": "food-model-evaluation/1.0 (offline research script)"}
ROOT = Path(__file__).resolve().parents[1]


def get(url: str) -> bytes:
    """One request at a time, waiting as long as the server asks for."""
    for attempt in range(6):
        time.sleep(1.0)
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=HEADERS), timeout=40) as r:
                return r.read()
        except urllib.error.HTTPError as e:
            if attempt == 5 or e.code not in (429, 500, 502, 503):
                raise
            wait = e.headers.get("Retry-After", "")
            time.sleep(min(120, int(wait)) if wait.isdigit() else 15 * (attempt + 1))
    raise AssertionError


def text(value: str) -> str:
    return html.unescape(re.sub(r"<[^>]+>", "", value or "")).strip()


def files_of(category: str, width: int, depth: int = 1) -> list[dict]:
    base = {"action": "query", "format": "json", "formatversion": 2}
    query = base | {
        "generator": "categorymembers", "gcmtitle": f"Category:{category}", "gcmtype": "file",
        "gcmlimit": 50, "prop": "imageinfo", "iiprop": "url|mime|size|extmetadata",
        "iiurlwidth": width,
    }
    found_pages: dict[int, dict] = {}
    more: dict = {}
    for _ in range(3):
        # Details arrive in batches: a page may come first without imageinfo.
        answer = json.loads(get(f"{API}?{urllib.parse.urlencode(query | more)}"))
        for page in answer.get("query", {}).get("pages", []):
            if "imageinfo" in page:
                found_pages[page["pageid"]] = page
        more = answer.get("continue")
        if not more:
            break
    pages = list(found_pages.values())
    if depth:
        subs = base | {"list": "categorymembers", "cmtitle": f"Category:{category}",
                       "cmtype": "subcat", "cmlimit": 4}
        found = json.loads(get(f"{API}?{urllib.parse.urlencode(subs)}"))["query"]["categorymembers"]
        if len(pages) < 40:
            for sub in found:
                pages += files_of(sub["title"].removeprefix("Category:"), width, depth - 1)
    return pages


def allowed(license_name: str, allow: list[str]) -> bool:
    name = license_name.lower()
    return "nc" not in name.split("-") and "nd" not in name.split("-") and any(
        name.startswith(a) for a in allow)


def main() -> None:
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--config", default=ROOT / "datasets/dataset_config.yaml", type=Path)
    p.add_argument("--out", default=ROOT / "evaluation/test_images", type=Path)
    a = p.parse_args()
    config = yaml.safe_load(a.config.read_text(encoding="utf8"))
    entries = [e | {"split": e.get("split", "dish")} for e in config["dishes"]]
    entries += [e | {"split": "not_food", "labels": []} for e in config["not_food"]]
    a.out.mkdir(parents=True, exist_ok=True)
    manifest = []
    def download(job: tuple[str, Path]) -> None:
        url, path = job
        if not path.exists():
            path.write_bytes(get(url))

    for e in entries:
        pages = {f["pageid"]: f for f in files_of(e["category"], config["thumb_width"])}
        # Spread over the whole category: neighbours are often the same plate.
        pages = sorted(pages.values(), key=lambda f: f["pageid"])
        usable = []
        for f in pages:
            info = f["imageinfo"][0]
            meta = info.get("extmetadata", {})
            license_name = text(meta.get("LicenseShortName", {}).get("value", ""))
            if info["mime"] in ("image/jpeg", "image/png") and info["width"] >= 500 and allowed(
                    license_name, config["allowed_licenses"]):
                usable.append((f, info, meta, license_name))
        step = max(1, len(usable) // config["per_category"])
        chosen = usable[::step][: config["per_category"]]
        for f, info, meta, license_name in chosen:
            name = f"{e['id']}_{f['pageid']}.{'png' if info['mime'].endswith('png') else 'jpg'}"
            manifest.append({
                "file": name, "dish": e["id"], "split": e["split"], "labels": e["labels"],
                "title": f["title"], "page": info["descriptionurl"], "license": license_name,
                "author": text(meta.get("Artist", {}).get("value", ""))[:120],
            })
            download((info["thumburl"], a.out / name))
        print(f"{e['id']:20s} {len(chosen):3d} of {len(usable)}", flush=True)
    (a.out / "manifest.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=1), encoding="utf8")
    print(f"{len(manifest)} files")


if __name__ == "__main__":
    main()
