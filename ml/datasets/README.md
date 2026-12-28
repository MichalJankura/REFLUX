# Fotografie

Do repozitára patria iba zoznamy, nie samotné obrázky.

## Testovacie sady

**Wikimedia Commons.** `fetch_commons.py` stiahne fotografie podľa
`dataset_config.yaml`. Prijme iba voľné licencie a ku každej uloží autora,
licenciu a zdrojovú stránku do `evaluation/test_images/manifest.json`.
Zo 449 fotografií sme 90 vyradili v `exclusions.yaml`, lebo na nich nebolo
uvedené jedlo. Rozhodovali sme podľa obrázka, nie podľa odpovede modelu. Pri
niekoľkých haluškách a gulášoch sme však odpoveď modelu poznali vopred.

**Food-101.** Práva k fotografiám patria pôvodným autorom, preto sada slúži iba
na miestne meranie. Netrénuje sa na nej a nepribaľuje sa. Tri súbory
`validation-0000X-of-00003.parquet` zo stránky
[ethz/food101](https://huggingface.co/datasets/ethz/food101/tree/main/data)
ulož ako `datasets/raw/food101_val0.parquet` až `food101_val2.parquet`
(spolu asi 1,2 GB).

Testovacie fotografie sa nesmú použiť na trénovanie.

## Vlastná trénovacia sada

```
datasets/raw/moje/
  sources.csv          file,license,source
  Goulash/001.jpg
  Pierogi/001.jpg
```

Názvy priečinkov sú triedy modelu. Ak sa zhodujú s názvami
v `conversion/dishes_sk.yaml`, dostanú slovenský názov a typické zloženie.

`prepare_dataset.py` vyradí obrázky bez zdroja, s licenciou NC alebo ND,
poškodené, primalé a opakované. Podobné zábery nechá v tej istej časti, aby
sa rovnaké jedlo neocitlo v trénovaní aj v teste.
