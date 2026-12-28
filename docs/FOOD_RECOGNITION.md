# Rozpoznávanie jedla v zariadení

Skener navrhne názov jedla z fotografie. Beží celý v zariadení, bez internetu,
účtu a kľúčov. Zloženie, množstvo a názov vždy potvrdzuje používateľka.

## Vybraný model

| | |
|---|---|
| Model | Google AIY Vision Classifier Food V1 (MobileNet V1, kvantizovaný uint8) |
| Zdroj | [Kaggle Models, google/aiy](https://www.kaggle.com/models/google/aiy/tfLite/vision-classifier-food-v1/1) |
| Licencia | Apache 2.0, text je v balíku a v licenciách aplikácie |
| Veľkosť | 21,2 MB |
| Vstup | 192 × 192 RGB, uint8 |
| Výstup | 2 024 tried, v aplikácii 1 665 jedál, z nich 183 so slovenským názvom |

Karta modelu uvádza vstup 224 × 224. Súbor má v skutočnosti 192 × 192, aplikácia
preto číta rozmer z modelu.

Prečo tento: jasná licencia, široký výber jedál vrátane bryndzových halušiek,
guláša, sviečkovej, langoša, trdelníka či boršča, a rýchly beh na procesore.
Nevybrané boli modely doučené na Food-101. Majú iba 101 jedál bez slovenskej
kuchyne a práva k fotografiám tej sady nie sú vyjasnené.

### Čo model nevie

- Nevidí zloženie, alergény, hmotnosť ani nutričné hodnoty.
- Podľa autorov je zameraný na severoamerické jedlá a očakáva jedno jedlo zblízka.
- Nepozná niektoré bežné jedlá, napríklad hranolky, pečené kurča, volské oko,
  šalát Caesar či tiramisu. Vtedy môže navrhnúť iné jedlo.
- Nepozná „toto nie je jedlo“. Zabraňujú tomu iba prahy istoty.

## Nameraná presnosť

Meria sa `ml/training/evaluate.py` na fotografiách, na ktorých sme nič netrénovali.
Či ich nevideli autori modelu, sa overiť nedá. V zátvorke je 95 % interval.

| Sada | Fotografie | Prvý návrh správny | Medzi piatimi |
|---|---|---|---|
| Food-101, validačná časť, 75 podporovaných jedál | 2 310 | 65 % (63 – 67) | 85 % (83 – 86) |
| Wikimedia Commons, 24 jedál, väčšinou stredoeurópskych | 257 | 65 % (59 – 71) | 84 % (80 – 88) |

Priemer cez jedlá (makro): presnosť 0,82, úplnosť 0,65 a F1 0,70 na Food-101,
0,91, 0,64 a 0,73 na Commons. Najčastejšie zámeny sú v `ml/evaluation/results`.

Podľa jedál sú počty malé (4 až 14 fotografií), ber ich ako orientačné:

- dobre: sviečková, rezeň, trdelník, langoš, štrúdľa, halušky (9 z 13)
- slabšie: guláš, pirohy, plnená kapusta, vyprážaný syr
- zle: lečo (1 z 9)

### Prahy

| Istota prvého návrhu | Správanie |
|---|---|
| od 60 % | návrh je predvybraný, stále ho treba potvrdiť |
| 20 – 60 % | „Model si nie je istý“, nič nie je predvybrané |
| pod 20 % | jedlo sa nepodarilo rozpoznať, ponúkne sa ručný zápis |

Pri 60 % sa na sade z Commons predvyberie návrh pri 44 % podporovaných jedál
a je správny v 88 % prípadov. Pri nejedlách a nepodporovaných jedlách sa
predvyberie v 2 % prípadov. Prah bol pôvodne 50 % a zvýšili sme ho ručne po tom,
ako fotografia dvoch mačiek z tej istej sady dostala presne 50 %. Čísla pre 60 %
preto nie sú z nedotknutých údajov. Do 60 % sa dostali aj dve fotografie bez
jedla, krajina (60 %) a klávesnica (70 %).

### Nekvalitné fotografie

Umelo zhoršené kópie tých istých 257 fotografií podporovaných jedál:

| Úprava | Prvý návrh správny | Predvybraný návrh |
|---|---|---|
| bez úpravy | 65 % | 44 % |
| zrnitosť | 30 % | 16 % |
| rozmazanie | 21 % | 7 % |
| zmenšenie na 64 bodov | 14 % | 5 % |
| veľmi tmavá | 3 % | 1 % |

Skutočné zlé fotografie sa môžu správať inak. Aplikácia preto pred rozpoznaním
pripomenie, že jedlo má byť ostré a dobre viditeľné.

## Rýchlosť a pamäť

Fotografia 1600 × 1200, profile zostavenie, mediány:

| | Windows (16 vlákien) | Emulátor Android 16 (4 jadrá) |
|---|---|---|
| načítanie modelu, raz | 265 ms | 769 ms |
| dekódovanie JPEG | 134 ms | 147 ms |
| zmenšenie | 10 ms | 16 ms |
| výpočet modelu | 6 ms | 4 ms |
| **spolu** | **151 ms** | **170 ms** |
| bez XNNPACK spolu | 160 ms | 193 ms |
| pamäť pred / pri práci / po uvoľnení | 118 / 171 / 126 MB | 228 / 296 / 252 MB |
| najdlhšia pauza rozhrania | 7 ms | 24 ms |

Emulátor beží na procesore počítača. **Na skutočnom telefóne sme nemerali**, tam
treba čakať vyššie časy.

```powershell
flutter drive --profile -d <id zariadenia> --driver test_driver/integration_test.dart --target integration_test/recognition_test.dart
```

## Ako to funguje

```
fotografia → súkromné úložisko → samostatný izolát:
  overenie balíka → dekódovanie, otočenie → 192 × 192 → LiteRT → zlúčenie tried
→ návrhy → potvrdenie názvu → potvrdenie zloženia → hodnoty a reflux → denník
```

| Časť | Súbor |
|---|---|
| rozhranie a výsledok | `lib/features/food_scanner/domain/food_recognition.dart` |
| metadáta, popisky, vlastný test | `domain/model_package.dart` |
| zlúčenie tried a prahy | `domain/prediction_decoder.dart` |
| predspracovanie | `data/image_preprocessor.dart` |
| LiteRT a záložná cesta | `data/litert_classifier.dart` |
| izolát, časový limit, uvoľnenie | `data/litert_food_recognition_service.dart` |
| kroky na obrazovke | `presentation/scan_controller.dart`, `scan_steps.dart` |

- **Knižnica** je [flutter_litert](https://pub.dev/packages/flutter_litert) 4.5.0.
  Používa sa procesor, urýchlený cez XNNPACK. Grafická karta je vypnutá.
- **Overenie pri načítaní:** kontrolný súčet modelu aj popiskov, verzia formátu,
  tvar tenzorov a skúšobný výpočet. Ak sa XNNPACK líši od referencie o viac než
  0,02 alebo sa nespustí, použije sa obyčajný výpočet. Ak zlyhá aj ten, skener
  oznámi chybu a ponúkne ručný zápis.
- **Simulácia** (`MockFoodRecognitionService`) je iba pre testy. Aplikácia ju
  nikdy nepoužije ako náhradu.
- **Model sa uvoľní** z pamäte po 3 minútach nečinnosti.
- K jedlu sa uloží model, jeho verzia, návrhy a to, či bol názov opravený.
  Fotografia zahodeného skenovania sa vymaže.

### Čo je potvrdené a čo nie

| Údaj | Odkiaľ |
|---|---|
| názov jedla | odhad modelu, potvrdený alebo prepísaný |
| typické zloženie | ručne pripravený zoznam, zobrazený ako nepotvrdený návrh |
| ingrediencie a množstvá | potvrdené; neisté sú označené a hodnotenie to povie |
| nutričné hodnoty | iba z miestnej databázy, chýbajúce ostávajú prázdne |
| vlastnosti pri refluxe | pravidlá aplikácie nad potvrdeným zložením |
| osobné pozorovanie | od 5 jedál v oboch skupinách a 3 s ťažkosťami; súvis, nie príčina |

Segmentácia a odhad porcie z fotografie majú iba rozhranie
(`domain/future_services.dart`), nič ich nenapodobňuje.

## Výmena modelu

Priprav balík podľa [ml/README.md](../ml/README.md), pridaj jeho priečinok do
`pubspec.yaml` a zmeň cestu v `AssetModelSource`. Aplikácia prijme model
s uint8 alebo float32 vstupom a výstupom.

## iOS

Služba nemá kód závislý od platformy a cieľ projektu (iOS 15) vyhovuje pluginu.
Zostavenie vyžaduje macOS a **nebolo skúšané**.
