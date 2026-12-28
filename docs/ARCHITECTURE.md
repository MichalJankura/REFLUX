# Architektúra

## Vrstvy

Kód je rozdelený podľa funkcií v `lib/features/<funkcia>/`:

| Vrstva | Obsah | Smie závisieť od |
|---|---|---|
| `domain` | modely, rozhrania repozitárov, výpočty | iných `domain`, `shared` |
| `data` | implementácia nad SQLite a súbormi | `domain`, `lib/data` |
| `presentation` | obrazovky a stav (Riverpod) | `domain`, `core/widgets` |

Spoločné časti: `lib/app` (štart, navigácia, poskytovatelia závislostí),
`lib/core` (téma, komponenty, služby), `lib/data` (databáza, migrácie, seed),
`lib/shared` (živiny, ingrediencie, výber potravín).

Závislosti sa skladajú na jednom mieste, v `lib/app/app_providers.dart`.
Testy tam nahrádzajú databázu, súbory a notifikácie.

## Údaje

- Drift nad SQLite, súbor `reflux_diary.sqlite` v priečinku aplikácie.
  Fotografie sú vedľa v priečinku `photos`, v databáze je len názov súboru.
- Synchronizovateľné záznamy majú UUID, `created_at`, `updated_at` a `deleted_at`. Mazanie
  je mäkké, preto sa dá vrátiť. „Vymazať všetky údaje“ maže natrvalo.
- Jedlo si ukladá kópiu nutričných hodnôt ingrediencií. Neskoršia úprava
  potraviny preto nezmení históriu.
- Neznáma hodnota je `null`, nikdy nula. Súčty vedia povedať, že sú neúplné.
- Migrácie sú v `lib/data/migrations`. Pri zmene schémy zvýš verziu, pridaj
  krok a doplň test prechodu zo starej verzie.

## Analytika a odporúčania

Ťažkosti sa priradia k poslednému jedlu v zvolenom čase (predvolene 4 h).
Pri každej vlastnosti sa porovná podiel jedál, po ktorých ťažkosti nasledovali,
s podielom pri ostatných jedlách. Výsledok má vždy počty a slovné označenie
množstva údajov. Ide o súvis v čase, nie o príčinu.

Odporúčania sú pravidlá, nie umelá inteligencia. Osobné súvislosti sa ukážu
až po 15 jedlách a 5 symptómoch za 42 dní. Alergény a spúšťače z profilu
recept vylúčia. Pri zadaných obmedzeniach sa nenavrhnú ani recepty
s neznámym zložením.

Prahy, napríklad 25 g tuku na jedlo, sú pracovné hodnoty aplikácie, nie
lekárske limity. Nájdeš ich v `RefluxThresholds`.

## Záloha

ZIP s formátom verzie 1:

- `manifest.json`: aplikácia, verzia formátu a schémy, dátum, SHA-256 údajov
- `data.json`: riadky všetkých tabuliek
- `photos/`: fotografie

Obnovenie najprv overí celý súbor a potom zapisuje v jednej transakcii.
Režim „pridať“ existujúce záznamy neprepíše. Záloha nie je šifrovaná.

## Súkromie

- Aplikácia nemá sieťový kód. V Android manifeste release verzie nie je
  povolenie na internet a systémové zálohovanie je vypnuté.
- **Databáza nie je šifrovaná.** Chráni ju iba účet a šifrovanie zariadenia.
  Doplniť sa dá cez SQLCipher s kľúčom v Keystore alebo DPAPI. Treba pri tom
  vyriešiť migráciu súboru a stratu kľúča.

## Rozpoznávanie jedla

Model beží v zariadení cez LiteRT v samostatnom izoláte. Výber modelu, presnosť,
rýchlosť a obmedzenia opisuje [FOOD_RECOGNITION.md](FOOD_RECOGNITION.md).
Schéma databázy verzie 3 pridala k jedlu pôvodný návrh modelu a k ingredienciám
označenie „neisté“.

## Pripravené rozhrania

- **Synchronizácia:** `SyncService` je zatiaľ vypnutá hranica. Pre Supabase
  treba tabuľky s rovnakými stĺpcami, stĺpec `user_id`, pravidlá RLS,
  prihlásenie, úložisko fotografií a frontu zmien podľa `updated_at`.
  Pri jednej používateľke stačí pravidlo „vyhráva posledná zmena“.
- **Jazyky:** texty prechádzajú cez `tr()`, zatiaľ existuje iba slovenčina.

## Poznámky k platformám

- **Windows bez Developer Mode:** `tool/link_windows_plugins.ps1` nahrádza
  symbolické odkazy na pluginy.
- **Windows bez ATL:** `windows/compat/atlbase.h` je malá náhrada za chýbajúcu
  súčasť Visual Studia, ktorú potrebuje plugin notifikácií.
- **Notifikácie na Windows** prídu iba pri spustenej aplikácii.
- **Android:** zostavuje sa proti API 37, beží od Androidu 7 (API 24).
  Pripomienky používajú nepresné budíky, systém ich môže doručiť aj o hodinu
  neskôr. Presný čas by vyžadoval povolenie `SCHEDULE_EXACT_ALARM`.
- **Android lint:** v `android/build.gradle.kts` je pre pluginy vypnutá kontrola
  komentárov, ktorá na JDK 17 padá. S JDK 21 ju možno zapnúť.
- **Prvé spustenie** môže systém prerušiť. Seed preto pri každom štarte doplní
  iba to, čo chýba.
- **iOS:** projekt a ikony existujú, zostavenie vyžaduje macOS a nebolo skúšané.
