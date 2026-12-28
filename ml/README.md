# Modely pre rozpoznávanie jedla

Python časť projektu: príprava, meranie a balenie modelu, ktorý používa
aplikácia. Na samotnú aplikáciu ju netreba. Výsledky a obmedzenia súčasného
modelu sú v [docs/FOOD_RECOGNITION.md](../docs/FOOD_RECOGNITION.md).

## Príprava

Python 3.12, príkazy sa spúšťajú z priečinka `ml`.

```powershell
python -m venv .venv
```

```powershell
.venv\Scripts\pip install -r requirements.txt
```

```powershell
$env:PYTHONUTF8 = 1
```

## Balík, ktorý je v aplikácii

```powershell
.venv\Scripts\python datasets/fetch_model.py
```

```powershell
.venv\Scripts\python conversion/package_model.py --install
```

```powershell
.venv\Scripts\python conversion/validate_model.py
```

`fetch_model.py` stiahne model a popisky z oficiálneho zdroja a overí kontrolný
súčet. `package_model.py` pridá slovenské názvy a typické zloženie
z `conversion/dishes_sk.yaml`, metadáta a licenciu do `assets/ml`.

## Meranie

| Príkaz | Čo robí |
|---|---|
| `datasets/fetch_commons.py` | stiahne testovacie fotografie z Wikimedia Commons |
| `training/evaluate.py commons` | presnosť top-1/3/5, presnosť, úplnosť a F1 podľa jedál, prahy |
| `training/evaluate.py commons --degrade blur` | to isté na zhoršených kópiách |
| `training/evaluate.py food101` | to isté na Food-101 |
| `evaluation/confusion_matrix.py commons` | matica zámen do CSV a najčastejšie zámeny |
| `inference/predict.py fotka.jpg` | návrhy pre jednu fotografiu |
| `inference/benchmark.py` | čas a pamäť na tomto počítači |

Súhrny sú v `evaluation/results`. Polovica fotografií slúži na výber prahov,
druhá na ich kontrolu. Výnimku pri prahu 0,6 opisuje dokumentácia vyššie.

## Vlastný model

Aplikácia zatiaľ **neobsahuje model natrénovaný tu**. Celá cesta bola vyskúšaná na
208 vygenerovaných obrázkoch troch tvarov. To dokazuje, že skripty fungujú, nie
že by vznikol použiteľný model jedál.

1. Fotografie s licenciou priprav podľa [datasets/README.md](datasets/README.md).
2. Spusti postupne:

```powershell
.venv\Scripts\python datasets/prepare_dataset.py datasets/raw/moje --out datasets/prepared/moje
```

```powershell
.venv\Scripts\python training/train.py datasets/prepared/moje/split.json --run training/runs/moje
```

```powershell
.venv\Scripts\python training/fine_tune.py training/runs/moje
```

```powershell
.venv\Scripts\python conversion/export_to_tflite.py training/runs/moje
```

```powershell
.venv\Scripts\python conversion/quantize.py training/runs/moje
```

```powershell
.venv\Scripts\python conversion/package_model.py --run training/runs/moje --id moje_v1 --license "..." --license-file LICENSE.txt
```

```powershell
.venv\Scripts\python conversion/validate_model.py --package models/exported/moje_v1
```

Nastavenia sú v `training/config.yaml`. Dobré vedieť:

- Základ je MobileNetV2 s váhami ImageNet z Keras Applications. Pred
  zverejnením modelu over podmienky týchto váh.
- 8-bitová verzia MobileNetV3 funguje, ale XNNPACK ju odmietne. Aplikácia ju
  spustí pomalšou cestou.
- TensorFlow na Windowse trénuje iba na procesore. Na väčšiu sadu použi WSL
  alebo Linux s grafickou kartou.
- Prahy v `conversion/package_config.yaml` patria súčasnému modelu. Pre vlastný
  ich treba zmerať znova.
