import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reflux_diary/app/app_providers.dart';
import 'package:reflux_diary/app/navigation.dart';
import 'package:reflux_diary/core/services/photo_picker.dart';
import 'package:reflux_diary/core/utils/formatters.dart';
import 'package:reflux_diary/features/food_diary/domain/meal.dart';
import 'package:reflux_diary/features/food_scanner/data/mock_food_recognition_service.dart';
import 'package:reflux_diary/features/food_scanner/domain/food_recognition.dart';

import '../support/test_app.dart';

const _photo = 'test/fixtures/recognition/plate.png';

/// Keeps "imported" photos resolvable without copying files.
class _Photos extends MemoryPhotoStorage {
  int _count = 0;

  @override
  Future<String> import(String sourcePath) async {
    final name = 'foto-${_count++}.png';
    files[name] = File(sourcePath).readAsBytesSync();
    return name;
  }

  @override
  File? resolve(String? name) => files.containsKey(name) ? File(_photo) : null;
}

class _Picker implements PhotoPicker {
  @override
  Future<bool> isCameraAvailable() async => true;
  @override
  Future<String?> pickImage() async => _photo;
  @override
  Future<String?> takePhoto(BuildContext context) async => _photo;
}

const _goulash = FoodPrediction(
  foodId: 'goulash',
  label: 'Goulash',
  localizedLabel: 'Guláš',
  confidence: 0.82,
  rank: 1,
  typicalFoodKeys: ['cibula', 'cesnak'],
  recipeKey: 'hovadzi_gulas',
);
const _soup = FoodPrediction(
  foodId: 'chorba',
  label: 'Chorba',
  localizedLabel: 'Čorba',
  confidence: 0.1,
  rank: 2,
);

class _Slow extends MockFoodRecognitionService {
  final gate = Completer<void>();

  @override
  Future<FoodRecognitionResult> recognizeFood(String imagePath) async {
    await gate.future;
    return super.recognizeFood(imagePath);
  }
}

class _Broken extends MockFoodRecognitionService {
  _Broken() : super(error: const ModelException('Model rozpoznávania v aplikácii chýba.'));

  @override
  Future<void> initialize() async => throw error!;

  @override
  Future<ModelStatus> getModelStatus() async => ModelStatus(
        availability: ModelAvailability.failed,
        error: error! as ModelException,
      );
}

void main() {
  Future<(TestApp, _Photos)> start(
    WidgetTester tester,
    FoodRecognitionService recognition, {
    Size size = const Size(1300, 1000),
  }) async {
    final photos = _Photos();
    final app = await TestApp.start(
      tester,
      recognition: recognition,
      photos: photos,
      picker: _Picker(),
      size: size,
    );
    await app.go(Routes.scanner);
    return (app, photos);
  }

  Future<List<Meal>> meals(WidgetTester tester, TestApp app) async => (await tester.runAsync(
        () => app.container.read(mealRepositoryProvider).getMeals(),
      ))!;

  Future<void> scan(TestApp app) async {
    await app.tap(find.text('Vybrať fotografiu'));
    await app.tap(find.text('Rozpoznať jedlo'));
  }

  for (final size in const [Size(1300, 1000), Size(390, 844)]) {
    testWidgets('photo to diary at ${size.width}', (tester) async {
      final (app, _) = await start(
        tester,
        MockFoodRecognitionService(predictions: const [_goulash, _soup]),
        size: size,
      );
      // The stand-in is never passed off as the real thing.
      expect(find.textContaining('výsledky sú vymyslené'), findsOneWidget);
      await scan(app);
      expect(find.textContaining('výsledky sú vymyslené'), findsOneWidget);
      expect(find.text('Guláš'), findsWidgets);
      expect(find.text(Fmt.percent(0.82)), findsOneWidget);
      expect(find.text('Čorba'), findsOneWidget);

      await app.tap(find.text('Potvrdiť jedlo'));
      // Nothing was added without asking.
      expect(find.text('Nepotvrdené návrhy'), findsOneWidget);
      expect(app.tooltip('Nahradiť inou potravinou'), findsNothing);
      await app.tap(find.text('Cesnak'));
      await app.tap(find.text('Potvrdiť'));
      expect(app.tooltip('Nahradiť inou potravinou'), findsOneWidget);

      await app.tap(find.textContaining('Prevziať z receptu'));
      await app.tap(find.text('Pridať ako neisté'));
      expect(find.textContaining('Neisté položky:'), findsOneWidget);
      await app.tap(find.text('Pokračovať'));
      expect(find.text('Vlastnosti pri refluxe'), findsOneWidget);
      expect(find.text('Nutričné hodnoty'), findsOneWidget);
      expect(
        find.text('K tomuto jedlu zatiaľ nemáš dosť záznamov na osobné porovnanie.'),
        findsOneWidget,
      );
      expect(find.textContaining('neisté:'), findsOneWidget);

      await app.tap(find.text('Pokračovať'));
      await tester.enterText(find.byType(TextField).last, 'jedla som pomaly');
      await app.tap(find.text('Olovrant'));
      await app.tap(find.text('Uložiť do denníka'));

      final meal = (await meals(tester, app)).single;
      expect(meal.name, 'Guláš');
      expect(meal.notes, 'jedla som pomaly');
      expect(meal.category.name, 'afternoonSnack');
      expect(meal.source, MealSource.scanner);
      expect(meal.photoPath, 'foto-0.png');
      expect(meal.recognition!.confirmedFoodId, 'goulash');
      expect(meal.recognition!.candidates, hasLength(2));
      expect(meal.ingredients.first.name, 'Cesnak');
      expect(meal.ingredients.first.isUncertain, isFalse);
      expect(meal.ingredients.skip(1).every((i) => i.isUncertain), isTrue);
      // The detail opens, the scanner starts over and lists the scan.
      expect(find.text('Rozpoznanie z fotografie'), findsOneWidget);
      await app.go(Routes.scanner);
      expect(find.text('Nedávno naskenované'), findsOneWidget);
      await app.go(Routes.home);
      expect(find.text('Guláš'), findsWidgets);
    });
  }

  testWidgets('an uncertain result asks, an own name is stored as such', (tester) async {
    final (app, _) = await start(
      tester,
      MockFoodRecognitionService(
        predictions: const [_goulash, _soup],
        certainty: RecognitionCertainty.uncertain,
      ),
    );
    await scan(app);
    expect(find.textContaining('Model si nie je istý'), findsOneWidget);
    // Nothing is preselected, so confirming is not possible yet.
    await app.tap(find.text('Potvrdiť jedlo'));
    expect(find.text('Čo je na fotografii?'), findsWidgets);
    await tester.enterText(find.byType(TextField), 'Kuracie na paprike');
    await app.settle();
    await app.tap(find.text('Potvrdiť jedlo'));
    expect(find.text('K tomuto jedlu nemáme typické zloženie.'), findsOneWidget);
    await app.tap(find.text('Pokračovať'));
    expect(find.text('Bez ingrediencií'), findsOneWidget);
    await app.tap(find.text('Pokračovať'));
    await app.tap(find.text('Uložiť do denníka'));
    final meal = (await meals(tester, app)).single;
    expect(meal.name, 'Kuracie na paprike');
    expect(meal.recognition!.confirmedFoodId, isNull);
    expect(meal.recognition!.wasUncertain, isTrue);
    expect(find.textContaining('Názov jedla je zadaný ručne.'), findsOneWidget);
  });

  testWidgets('an unknown picture is said to be unknown', (tester) async {
    final (app, _) = await start(
      tester,
      MockFoodRecognitionService(certainty: RecognitionCertainty.unrecognized),
    );
    await scan(app);
    expect(find.textContaining('Jedlo sa nepodarilo rozpoznať'), findsOneWidget);
    expect(find.text('Slabé návrhy modelu'), findsOneWidget);
  });

  testWidgets('without a model the photo can still be logged by hand', (tester) async {
    final (app, _) = await start(tester, _Broken());
    expect(find.textContaining('Model rozpoznávania v aplikácii chýba.'), findsOneWidget);
    await scan(app);
    expect(find.text('Niečo sa nepodarilo'), findsOneWidget);
    expect(find.textContaining('chýba'), findsOneWidget);
    await app.tap(find.text('Zapísať bez rozpoznávania'));
    await tester.enterText(find.byType(TextField), 'Polievka');
    await app.settle();
    for (final label in ['Potvrdiť jedlo', 'Pokračovať', 'Pokračovať', 'Uložiť do denníka']) {
      await app.tap(find.text(label));
    }
    final meal = (await meals(tester, app)).single;
    expect((meal.name, meal.photoPath), ('Polievka', 'foto-0.png'));
    expect(meal.recognition, isNull);
  });

  testWidgets('a cancelled analysis does not come back', (tester) async {
    final slow = _Slow();
    final (app, _) = await start(tester, slow);
    await scan(app);
    expect(find.text('Fotografia sa analyzuje v tomto zariadení'), findsOneWidget);
    await app.tap(find.text('Zrušiť'));
    expect(find.text('Rozpoznať jedlo'), findsOneWidget);
    slow.gate.complete();
    await app.settle();
    expect(find.text('Rozpoznať jedlo'), findsOneWidget);
    expect(find.text('Potvrdiť jedlo'), findsNothing);
  });

  testWidgets('a discarded scan deletes its photo and writes nothing', (tester) async {
    final (app, photos) = await start(tester, MockFoodRecognitionService());
    await scan(app);
    expect(photos.files, hasLength(1));
    await app.tap(app.tooltip('Zahodiť skenovanie'));
    await app.tap(find.text('Zahodiť'));
    expect(photos.files, isEmpty);
    expect(find.text('Odfoť jedlo a potvrď návrh'), findsOneWidget);
    expect(await meals(tester, app), isEmpty);
  });
}
