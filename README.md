# Reflux Diary

Osobný denník jedál a ťažkostí pri refluxe pre Windows a Android. Funguje bez
internetu, bez registrácie a bez servera. Všetky údaje zostávajú v zariadení.

Aplikácia neurčuje diagnózu a nenahrádza lekára.

## Čo obsahuje

- denník jedál s ingredienciami, fotografiou a nutričnými hodnotami
- symptómy s intenzitou, trvaním, liekom a okolnosťami
- skener, ktorý z fotografie navrhne názov jedla priamo v zariadení
- domov, 10 grafov s filtrami a porovnaním období
- databázu potravín a viac než 100 receptov
- týždenný jedálniček s nákupným zoznamom
- vysvetlené odporúčania z vlastných záznamov
- PDF report, tabuľky CSV, úplnú zálohu v ZIP a jej obnovenie
- svetlý a tmavý vzhľad

Čo je zatiaľ ukážkové:

- **Nutričné hodnoty** v databáze sú orientačné demonštračné údaje.
- **Hodnotenia a počty páči sa mi** pri pribalených receptoch sú vymyslené.

Skener pozná názvy jedál, nie zloženie ani hmotnosť. Prvý návrh bol v meraní
správny asi v dvoch tretinách prípadov, pri tmavých a rozmazaných fotografiách
oveľa menej. Podrobnosti sú v [docs/FOOD_RECOGNITION.md](docs/FOOD_RECOGNITION.md).

## Spustenie

Vývoj prebiehal na Flutter 3.50.4 (Dart 3.14.4).

```powershell
flutter pub get
```

```powershell
powershell -ExecutionPolicy Bypass -File tool/link_windows_plugins.ps1
```

```powershell
flutter run -d windows
```

Druhý príkaz treba iba vtedy, keď nie je zapnutý Windows Developer Mode.
Spusti ho znova po každej zmene pluginov.

Release pre Windows vznikne v `build/windows/x64/runner/Release`. Na iný
počítač treba skopírovať celý priečinok, nielen `.exe`.

```powershell
flutter build windows --release
```

Zostavenie pre Android vyžaduje JDK 17 alebo novší a Android SDK s platformami
36 a 37, build-tools 36.0.0, NDK 28.2.13676358 a CMake 3.22.1. Na tomto
počítači sú v `C:\Users\Michal\Android`. Hotový súbor vznikne
v `build/app/outputs/flutter-apk/app-release.apk`.

```powershell
flutter build apk --release
```

Pred zverejnením APK treba nastaviť vlastný podpisový kľúč
v `android/app/build.gradle.kts`.

## Testy

```powershell
flutter test
```

```powershell
flutter test integration_test/app_flow_test.dart -d windows
```

```powershell
flutter test integration_test/screens_test.dart -d windows
```

```powershell
flutter test integration_test/scanner_flow_test.dart -d windows
```

`app_flow_test` prejde prvé spustenie, zápis, reštart a export so skutočným
súborom databázy. `screens_test` otvorí všetky obrazovky v štyroch režimoch
a uloží snímky do `build/screens`. `scanner_flow_test`
prejde skener so skutočným modelom. Na telefóne alebo emulátore spustíš prvý
z nich s `-d <id zariadenia>`. Všetky pracujú v dočasnom priečinku
a záznamov v nainštalovanej aplikácii sa nedotknú.

Po zmene tabuliek v `lib/data/database` treba znova vygenerovať kód:

```powershell
dart run build_runner build
```

Ďalšie podrobnosti sú v [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md), príprava
modelu v [ml/README.md](ml/README.md).
