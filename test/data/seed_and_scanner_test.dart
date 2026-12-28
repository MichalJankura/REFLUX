import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart' show ComparableExpr;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:reflux_diary/app/app_providers.dart';
import 'package:reflux_diary/core/errors/app_exception.dart';
import 'package:reflux_diary/core/services/photo_storage.dart';
import 'package:reflux_diary/data/database/app_database.dart';
import 'package:reflux_diary/data/seed/seed_loader.dart';
import 'package:reflux_diary/features/food_scanner/data/mock_food_image_analyzer.dart';
import 'package:reflux_diary/features/food_scanner/domain/ingredient_matcher.dart';
import 'package:reflux_diary/features/symptoms/domain/symptom.dart';
import 'package:reflux_diary/shared/models/nutrition.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('bundled data', () {
    late AppDatabase db;
    late ProviderContainer container;
    setUpAll(() async {
      db = AppDatabase.memory();
      container = ProviderContainer(overrides: [databaseProvider.overrideWithValue(db)]);
      await container.read(seedLoaderProvider).ensureLoaded();
    });
    tearDownAll(() async {
      container.dispose();
      await db.close();
    });

    test('foods have a source and plausible values', () async {
      final foods = await container.read(foodRepositoryProvider).getAllFoods();
      expect(foods.length, greaterThanOrEqualTo(200));
      expect({for (final f in foods) f.name}, hasLength(foods.length));
      for (final f in foods) {
        expect(f.source, isNotEmpty, reason: f.name);
        final n = f.nutrition;
        final macros = (n[Nutrient.protein] ?? 0) + (n[Nutrient.carbs] ?? 0) + (n[Nutrient.fat] ?? 0);
        expect(macros, lessThanOrEqualTo(101), reason: f.name);
        expect(n[Nutrient.sugars] ?? 0, lessThanOrEqualTo((n[Nutrient.carbs] ?? 0) + 0.11),
            reason: f.name);
        expect(n[Nutrient.saturatedFat] ?? 0, lessThanOrEqualTo((n[Nutrient.fat] ?? 0) + 0.11),
            reason: f.name);
      }
    });

    test('more than 100 complete recipes', () async {
      final recipes = await container.read(recipeRepositoryProvider).getRecipes();
      expect(recipes.length, greaterThanOrEqualTo(100));
      expect({for (final r in recipes) r.title}, hasLength(recipes.length));
      for (final r in recipes) {
        expect(r.steps, isNotEmpty, reason: r.title);
        expect(r.ingredients, isNotEmpty, reason: r.title);
        expect(r.nutritionPerServing[Nutrient.kcal], isNotNull, reason: r.title);
        expect(r.nutritionPerServing[Nutrient.kcal], inInclusiveRange(1, 1200), reason: r.title);
      }
    });

    test('loading again does not duplicate anything', () async {
      final before = (await container.read(foodRepositoryProvider).getAllFoods()).length;
      container.invalidate(seedLoaderProvider);
      await container.read(seedLoaderProvider).ensureLoaded();
      expect(await container.read(foodRepositoryProvider).getAllFoods(), hasLength(before));
    });

    test('an interrupted first start is completed by the next one', () async {
      final repo = container.read(symptomRepositoryProvider);
      final all = await repo.getTypes();
      expect(all, hasLength(SeedLoader.symptomNames.length));
      // As if the system had stopped the app after the first two.
      await (db.delete(db.symptomTypes)..where((t) => t.sortOrder.isBiggerThanValue(1))).go();
      expect(await repo.getTypes(), hasLength(2));
      await container.read(seedLoaderProvider).ensureLoaded();
      expect([for (final t in await repo.getTypes()) t.name], [for (final t in all) t.name]);
    });

    test('the next start keeps changes made to symptom types', () async {
      final repo = container.read(symptomRepositoryProvider);
      final [first, second, ...] = await repo.getTypes();
      await repo.saveType(SymptomType(
        id: first.id,
        name: 'Premenované',
        isCustom: false,
        isEnabled: false,
        sortOrder: first.sortOrder,
      ));
      await repo.deleteType(second.id);
      await container.read(seedLoaderProvider).ensureLoaded();
      final after = await repo.getTypes();
      expect(after.first.name, 'Premenované');
      expect(after.first.isEnabled, isFalse);
      expect(after.where((t) => t.id == second.id), isEmpty);
    });

    test('scanner results map to foods, except the one meant to be unknown', () async {
      final foods = await container.read(foodRepositoryProvider).getAllFoods();
      final problems = <String>[];
      for (final dish in MockFoodImageAnalyzer.scenarios) {
        for (final d in dish.ingredients) {
          final i = IngredientMatcher.toIngredient(d, foods);
          if (i.foodId == null) problems.add('nenájdené: ${d.name}');
          if (i.baseAmount == null) problems.add('bez prepočtu: ${d.name} (${d.unit.name})');
        }
      }
      expect(problems, ['nenájdené: Neznámy dresing', 'bez prepočtu: Neznámy dresing (gram)']);
      expect(IngredientMatcher.match('Úplne neznáma vec', foods), isNull);
    });
  });

  group('files', () {
    late Directory dir;
    setUp(() async => dir = await Directory.systemTemp.createTemp('reflux_files'));
    tearDown(() => dir.delete(recursive: true));

    test('scanner is honest about being simulated and repeatable', () async {
      final file = File(p.join(dir.path, 'a.jpg'))..writeAsBytesSync([1, 2, 3]);
      const analyzer = MockFoodImageAnalyzer(delay: Duration.zero);
      final first = await analyzer.analyze(file.path);
      final second = await analyzer.analyze(file.path);
      expect(first.isSimulated, isTrue);
      expect(first.candidates.first.name, second.candidates.first.name);
      await expectLater(analyzer.analyze('${dir.path}/nie.jpg'), throwsA(isA<AppException>()));
    });

    test('photos: import, read, delete', () async {
      final source = File(p.join(dir.path, 'Moja fotka.JPG'))..writeAsBytesSync([9, 8]);
      final storage = LocalPhotoStorage(Directory(p.join(dir.path, 'photos')));
      expect(await storage.list(), isEmpty);
      final name = await storage.import(source.path);
      expect(await storage.read(name), [9, 8]);
      await storage.delete(name);
      expect(storage.resolve(name), isNull);
      expect(source.existsSync(), isTrue);
      await storage.delete(name);
    });

    test('photo names cannot leave the folder', () async {
      final storage = LocalPhotoStorage(Directory(p.join(dir.path, 'photos')));
      for (final name in ['../a.jpg', r'..\a.jpg', 'C:/a.jpg', 'a.exe', '', '.jpg']) {
        expect(LocalPhotoStorage.isSafeName(name), isFalse, reason: name);
        await expectLater(storage.write(name, Uint8List(1)), throwsA(isA<AppException>()));
      }
      final text = File(p.join(dir.path, 'a.txt'))..writeAsStringSync('x');
      await expectLater(storage.import(text.path), throwsA(isA<AppException>()));
    });
  });
}
