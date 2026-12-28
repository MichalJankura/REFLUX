// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FoodsTable extends Foods with TableInfo<$FoodsTable, FoodRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<double> kcal = GeneratedColumn<double>(
    'kcal',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proteinMeta = const VerificationMeta(
    'protein',
  );
  @override
  late final GeneratedColumn<double> protein = GeneratedColumn<double>(
    'protein',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _carbsMeta = const VerificationMeta('carbs');
  @override
  late final GeneratedColumn<double> carbs = GeneratedColumn<double>(
    'carbs',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sugarsMeta = const VerificationMeta('sugars');
  @override
  late final GeneratedColumn<double> sugars = GeneratedColumn<double>(
    'sugars',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fatMeta = const VerificationMeta('fat');
  @override
  late final GeneratedColumn<double> fat = GeneratedColumn<double>(
    'fat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _saturatedFatMeta = const VerificationMeta(
    'saturatedFat',
  );
  @override
  late final GeneratedColumn<double> saturatedFat = GeneratedColumn<double>(
    'saturated_fat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fiberMeta = const VerificationMeta('fiber');
  @override
  late final GeneratedColumn<double> fiber = GeneratedColumn<double>(
    'fiber',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _saltMeta = const VerificationMeta('salt');
  @override
  late final GeneratedColumn<double> salt = GeneratedColumn<double>(
    'salt',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _caffeineMeta = const VerificationMeta(
    'caffeine',
  );
  @override
  late final GeneratedColumn<double> caffeine = GeneratedColumn<double>(
    'caffeine',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _altNamesMeta = const VerificationMeta(
    'altNames',
  );
  @override
  late final GeneratedColumn<String> altNames = GeneratedColumn<String>(
    'alt_names',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _basisMeta = const VerificationMeta('basis');
  @override
  late final GeneratedColumn<String> basis = GeneratedColumn<String>(
    'basis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _traitsMeta = const VerificationMeta('traits');
  @override
  late final GeneratedColumn<String> traits = GeneratedColumn<String>(
    'traits',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _traitsKnownMeta = const VerificationMeta(
    'traitsKnown',
  );
  @override
  late final GeneratedColumn<bool> traitsKnown = GeneratedColumn<bool>(
    'traits_known',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("traits_known" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _phMeta = const VerificationMeta('ph');
  @override
  late final GeneratedColumn<double> ph = GeneratedColumn<double>(
    'ph',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _allergensMeta = const VerificationMeta(
    'allergens',
  );
  @override
  late final GeneratedColumn<String> allergens = GeneratedColumn<String>(
    'allergens',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _pieceGramsMeta = const VerificationMeta(
    'pieceGrams',
  );
  @override
  late final GeneratedColumn<double> pieceGrams = GeneratedColumn<double>(
    'piece_grams',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _densityMeta = const VerificationMeta(
    'density',
  );
  @override
  late final GeneratedColumn<double> density = GeneratedColumn<double>(
    'density',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<String> confidence = GeneratedColumn<String>(
    'confidence',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
    'is_custom',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_custom" IN (0, 1))',
    ),
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    kcal,
    protein,
    carbs,
    sugars,
    fat,
    saturatedFat,
    fiber,
    salt,
    caffeine,
    name,
    altNames,
    category,
    basis,
    traits,
    traitsKnown,
    ph,
    allergens,
    pieceGrams,
    density,
    source,
    confidence,
    isCustom,
    isFavorite,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'foods';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    }
    if (data.containsKey('protein')) {
      context.handle(
        _proteinMeta,
        protein.isAcceptableOrUnknown(data['protein']!, _proteinMeta),
      );
    }
    if (data.containsKey('carbs')) {
      context.handle(
        _carbsMeta,
        carbs.isAcceptableOrUnknown(data['carbs']!, _carbsMeta),
      );
    }
    if (data.containsKey('sugars')) {
      context.handle(
        _sugarsMeta,
        sugars.isAcceptableOrUnknown(data['sugars']!, _sugarsMeta),
      );
    }
    if (data.containsKey('fat')) {
      context.handle(
        _fatMeta,
        fat.isAcceptableOrUnknown(data['fat']!, _fatMeta),
      );
    }
    if (data.containsKey('saturated_fat')) {
      context.handle(
        _saturatedFatMeta,
        saturatedFat.isAcceptableOrUnknown(
          data['saturated_fat']!,
          _saturatedFatMeta,
        ),
      );
    }
    if (data.containsKey('fiber')) {
      context.handle(
        _fiberMeta,
        fiber.isAcceptableOrUnknown(data['fiber']!, _fiberMeta),
      );
    }
    if (data.containsKey('salt')) {
      context.handle(
        _saltMeta,
        salt.isAcceptableOrUnknown(data['salt']!, _saltMeta),
      );
    }
    if (data.containsKey('caffeine')) {
      context.handle(
        _caffeineMeta,
        caffeine.isAcceptableOrUnknown(data['caffeine']!, _caffeineMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('alt_names')) {
      context.handle(
        _altNamesMeta,
        altNames.isAcceptableOrUnknown(data['alt_names']!, _altNamesMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('basis')) {
      context.handle(
        _basisMeta,
        basis.isAcceptableOrUnknown(data['basis']!, _basisMeta),
      );
    } else if (isInserting) {
      context.missing(_basisMeta);
    }
    if (data.containsKey('traits')) {
      context.handle(
        _traitsMeta,
        traits.isAcceptableOrUnknown(data['traits']!, _traitsMeta),
      );
    }
    if (data.containsKey('traits_known')) {
      context.handle(
        _traitsKnownMeta,
        traitsKnown.isAcceptableOrUnknown(
          data['traits_known']!,
          _traitsKnownMeta,
        ),
      );
    }
    if (data.containsKey('ph')) {
      context.handle(_phMeta, ph.isAcceptableOrUnknown(data['ph']!, _phMeta));
    }
    if (data.containsKey('allergens')) {
      context.handle(
        _allergensMeta,
        allergens.isAcceptableOrUnknown(data['allergens']!, _allergensMeta),
      );
    }
    if (data.containsKey('piece_grams')) {
      context.handle(
        _pieceGramsMeta,
        pieceGrams.isAcceptableOrUnknown(data['piece_grams']!, _pieceGramsMeta),
      );
    }
    if (data.containsKey('density')) {
      context.handle(
        _densityMeta,
        density.isAcceptableOrUnknown(data['density']!, _densityMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    } else if (isInserting) {
      context.missing(_confidenceMeta);
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
      );
    } else if (isInserting) {
      context.missing(_isCustomMeta);
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal'],
      ),
      protein: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein'],
      ),
      carbs: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs'],
      ),
      sugars: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sugars'],
      ),
      fat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat'],
      ),
      saturatedFat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}saturated_fat'],
      ),
      fiber: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fiber'],
      ),
      salt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}salt'],
      ),
      caffeine: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}caffeine'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      altNames: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alt_names'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      basis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}basis'],
      )!,
      traits: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}traits'],
      )!,
      traitsKnown: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}traits_known'],
      )!,
      ph: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ph'],
      ),
      allergens: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergens'],
      )!,
      pieceGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}piece_grams'],
      ),
      density: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}density'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confidence'],
      )!,
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_custom'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
    );
  }

  @override
  $FoodsTable createAlias(String alias) {
    return $FoodsTable(attachedDatabase, alias);
  }
}

class FoodRow extends DataClass implements Insertable<FoodRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final double? kcal;
  final double? protein;
  final double? carbs;
  final double? sugars;
  final double? fat;
  final double? saturatedFat;
  final double? fiber;
  final double? salt;
  final double? caffeine;
  final String name;
  final String altNames;
  final String category;
  final String basis;
  final String traits;
  final bool traitsKnown;
  final double? ph;
  final String allergens;
  final double? pieceGrams;
  final double? density;
  final String source;
  final String confidence;
  final bool isCustom;
  final bool isFavorite;
  const FoodRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    this.kcal,
    this.protein,
    this.carbs,
    this.sugars,
    this.fat,
    this.saturatedFat,
    this.fiber,
    this.salt,
    this.caffeine,
    required this.name,
    required this.altNames,
    required this.category,
    required this.basis,
    required this.traits,
    required this.traitsKnown,
    this.ph,
    required this.allergens,
    this.pieceGrams,
    this.density,
    required this.source,
    required this.confidence,
    required this.isCustom,
    required this.isFavorite,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || kcal != null) {
      map['kcal'] = Variable<double>(kcal);
    }
    if (!nullToAbsent || protein != null) {
      map['protein'] = Variable<double>(protein);
    }
    if (!nullToAbsent || carbs != null) {
      map['carbs'] = Variable<double>(carbs);
    }
    if (!nullToAbsent || sugars != null) {
      map['sugars'] = Variable<double>(sugars);
    }
    if (!nullToAbsent || fat != null) {
      map['fat'] = Variable<double>(fat);
    }
    if (!nullToAbsent || saturatedFat != null) {
      map['saturated_fat'] = Variable<double>(saturatedFat);
    }
    if (!nullToAbsent || fiber != null) {
      map['fiber'] = Variable<double>(fiber);
    }
    if (!nullToAbsent || salt != null) {
      map['salt'] = Variable<double>(salt);
    }
    if (!nullToAbsent || caffeine != null) {
      map['caffeine'] = Variable<double>(caffeine);
    }
    map['name'] = Variable<String>(name);
    map['alt_names'] = Variable<String>(altNames);
    map['category'] = Variable<String>(category);
    map['basis'] = Variable<String>(basis);
    map['traits'] = Variable<String>(traits);
    map['traits_known'] = Variable<bool>(traitsKnown);
    if (!nullToAbsent || ph != null) {
      map['ph'] = Variable<double>(ph);
    }
    map['allergens'] = Variable<String>(allergens);
    if (!nullToAbsent || pieceGrams != null) {
      map['piece_grams'] = Variable<double>(pieceGrams);
    }
    if (!nullToAbsent || density != null) {
      map['density'] = Variable<double>(density);
    }
    map['source'] = Variable<String>(source);
    map['confidence'] = Variable<String>(confidence);
    map['is_custom'] = Variable<bool>(isCustom);
    map['is_favorite'] = Variable<bool>(isFavorite);
    return map;
  }

  FoodsCompanion toCompanion(bool nullToAbsent) {
    return FoodsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      kcal: kcal == null && nullToAbsent ? const Value.absent() : Value(kcal),
      protein: protein == null && nullToAbsent
          ? const Value.absent()
          : Value(protein),
      carbs: carbs == null && nullToAbsent
          ? const Value.absent()
          : Value(carbs),
      sugars: sugars == null && nullToAbsent
          ? const Value.absent()
          : Value(sugars),
      fat: fat == null && nullToAbsent ? const Value.absent() : Value(fat),
      saturatedFat: saturatedFat == null && nullToAbsent
          ? const Value.absent()
          : Value(saturatedFat),
      fiber: fiber == null && nullToAbsent
          ? const Value.absent()
          : Value(fiber),
      salt: salt == null && nullToAbsent ? const Value.absent() : Value(salt),
      caffeine: caffeine == null && nullToAbsent
          ? const Value.absent()
          : Value(caffeine),
      name: Value(name),
      altNames: Value(altNames),
      category: Value(category),
      basis: Value(basis),
      traits: Value(traits),
      traitsKnown: Value(traitsKnown),
      ph: ph == null && nullToAbsent ? const Value.absent() : Value(ph),
      allergens: Value(allergens),
      pieceGrams: pieceGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(pieceGrams),
      density: density == null && nullToAbsent
          ? const Value.absent()
          : Value(density),
      source: Value(source),
      confidence: Value(confidence),
      isCustom: Value(isCustom),
      isFavorite: Value(isFavorite),
    );
  }

  factory FoodRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      kcal: serializer.fromJson<double?>(json['kcal']),
      protein: serializer.fromJson<double?>(json['protein']),
      carbs: serializer.fromJson<double?>(json['carbs']),
      sugars: serializer.fromJson<double?>(json['sugars']),
      fat: serializer.fromJson<double?>(json['fat']),
      saturatedFat: serializer.fromJson<double?>(json['saturatedFat']),
      fiber: serializer.fromJson<double?>(json['fiber']),
      salt: serializer.fromJson<double?>(json['salt']),
      caffeine: serializer.fromJson<double?>(json['caffeine']),
      name: serializer.fromJson<String>(json['name']),
      altNames: serializer.fromJson<String>(json['altNames']),
      category: serializer.fromJson<String>(json['category']),
      basis: serializer.fromJson<String>(json['basis']),
      traits: serializer.fromJson<String>(json['traits']),
      traitsKnown: serializer.fromJson<bool>(json['traitsKnown']),
      ph: serializer.fromJson<double?>(json['ph']),
      allergens: serializer.fromJson<String>(json['allergens']),
      pieceGrams: serializer.fromJson<double?>(json['pieceGrams']),
      density: serializer.fromJson<double?>(json['density']),
      source: serializer.fromJson<String>(json['source']),
      confidence: serializer.fromJson<String>(json['confidence']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'kcal': serializer.toJson<double?>(kcal),
      'protein': serializer.toJson<double?>(protein),
      'carbs': serializer.toJson<double?>(carbs),
      'sugars': serializer.toJson<double?>(sugars),
      'fat': serializer.toJson<double?>(fat),
      'saturatedFat': serializer.toJson<double?>(saturatedFat),
      'fiber': serializer.toJson<double?>(fiber),
      'salt': serializer.toJson<double?>(salt),
      'caffeine': serializer.toJson<double?>(caffeine),
      'name': serializer.toJson<String>(name),
      'altNames': serializer.toJson<String>(altNames),
      'category': serializer.toJson<String>(category),
      'basis': serializer.toJson<String>(basis),
      'traits': serializer.toJson<String>(traits),
      'traitsKnown': serializer.toJson<bool>(traitsKnown),
      'ph': serializer.toJson<double?>(ph),
      'allergens': serializer.toJson<String>(allergens),
      'pieceGrams': serializer.toJson<double?>(pieceGrams),
      'density': serializer.toJson<double?>(density),
      'source': serializer.toJson<String>(source),
      'confidence': serializer.toJson<String>(confidence),
      'isCustom': serializer.toJson<bool>(isCustom),
      'isFavorite': serializer.toJson<bool>(isFavorite),
    };
  }

  FoodRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    Value<double?> kcal = const Value.absent(),
    Value<double?> protein = const Value.absent(),
    Value<double?> carbs = const Value.absent(),
    Value<double?> sugars = const Value.absent(),
    Value<double?> fat = const Value.absent(),
    Value<double?> saturatedFat = const Value.absent(),
    Value<double?> fiber = const Value.absent(),
    Value<double?> salt = const Value.absent(),
    Value<double?> caffeine = const Value.absent(),
    String? name,
    String? altNames,
    String? category,
    String? basis,
    String? traits,
    bool? traitsKnown,
    Value<double?> ph = const Value.absent(),
    String? allergens,
    Value<double?> pieceGrams = const Value.absent(),
    Value<double?> density = const Value.absent(),
    String? source,
    String? confidence,
    bool? isCustom,
    bool? isFavorite,
  }) => FoodRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    kcal: kcal.present ? kcal.value : this.kcal,
    protein: protein.present ? protein.value : this.protein,
    carbs: carbs.present ? carbs.value : this.carbs,
    sugars: sugars.present ? sugars.value : this.sugars,
    fat: fat.present ? fat.value : this.fat,
    saturatedFat: saturatedFat.present ? saturatedFat.value : this.saturatedFat,
    fiber: fiber.present ? fiber.value : this.fiber,
    salt: salt.present ? salt.value : this.salt,
    caffeine: caffeine.present ? caffeine.value : this.caffeine,
    name: name ?? this.name,
    altNames: altNames ?? this.altNames,
    category: category ?? this.category,
    basis: basis ?? this.basis,
    traits: traits ?? this.traits,
    traitsKnown: traitsKnown ?? this.traitsKnown,
    ph: ph.present ? ph.value : this.ph,
    allergens: allergens ?? this.allergens,
    pieceGrams: pieceGrams.present ? pieceGrams.value : this.pieceGrams,
    density: density.present ? density.value : this.density,
    source: source ?? this.source,
    confidence: confidence ?? this.confidence,
    isCustom: isCustom ?? this.isCustom,
    isFavorite: isFavorite ?? this.isFavorite,
  );
  FoodRow copyWithCompanion(FoodsCompanion data) {
    return FoodRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      protein: data.protein.present ? data.protein.value : this.protein,
      carbs: data.carbs.present ? data.carbs.value : this.carbs,
      sugars: data.sugars.present ? data.sugars.value : this.sugars,
      fat: data.fat.present ? data.fat.value : this.fat,
      saturatedFat: data.saturatedFat.present
          ? data.saturatedFat.value
          : this.saturatedFat,
      fiber: data.fiber.present ? data.fiber.value : this.fiber,
      salt: data.salt.present ? data.salt.value : this.salt,
      caffeine: data.caffeine.present ? data.caffeine.value : this.caffeine,
      name: data.name.present ? data.name.value : this.name,
      altNames: data.altNames.present ? data.altNames.value : this.altNames,
      category: data.category.present ? data.category.value : this.category,
      basis: data.basis.present ? data.basis.value : this.basis,
      traits: data.traits.present ? data.traits.value : this.traits,
      traitsKnown: data.traitsKnown.present
          ? data.traitsKnown.value
          : this.traitsKnown,
      ph: data.ph.present ? data.ph.value : this.ph,
      allergens: data.allergens.present ? data.allergens.value : this.allergens,
      pieceGrams: data.pieceGrams.present
          ? data.pieceGrams.value
          : this.pieceGrams,
      density: data.density.present ? data.density.value : this.density,
      source: data.source.present ? data.source.value : this.source,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('kcal: $kcal, ')
          ..write('protein: $protein, ')
          ..write('carbs: $carbs, ')
          ..write('sugars: $sugars, ')
          ..write('fat: $fat, ')
          ..write('saturatedFat: $saturatedFat, ')
          ..write('fiber: $fiber, ')
          ..write('salt: $salt, ')
          ..write('caffeine: $caffeine, ')
          ..write('name: $name, ')
          ..write('altNames: $altNames, ')
          ..write('category: $category, ')
          ..write('basis: $basis, ')
          ..write('traits: $traits, ')
          ..write('traitsKnown: $traitsKnown, ')
          ..write('ph: $ph, ')
          ..write('allergens: $allergens, ')
          ..write('pieceGrams: $pieceGrams, ')
          ..write('density: $density, ')
          ..write('source: $source, ')
          ..write('confidence: $confidence, ')
          ..write('isCustom: $isCustom, ')
          ..write('isFavorite: $isFavorite')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    createdAt,
    updatedAt,
    deletedAt,
    kcal,
    protein,
    carbs,
    sugars,
    fat,
    saturatedFat,
    fiber,
    salt,
    caffeine,
    name,
    altNames,
    category,
    basis,
    traits,
    traitsKnown,
    ph,
    allergens,
    pieceGrams,
    density,
    source,
    confidence,
    isCustom,
    isFavorite,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.kcal == this.kcal &&
          other.protein == this.protein &&
          other.carbs == this.carbs &&
          other.sugars == this.sugars &&
          other.fat == this.fat &&
          other.saturatedFat == this.saturatedFat &&
          other.fiber == this.fiber &&
          other.salt == this.salt &&
          other.caffeine == this.caffeine &&
          other.name == this.name &&
          other.altNames == this.altNames &&
          other.category == this.category &&
          other.basis == this.basis &&
          other.traits == this.traits &&
          other.traitsKnown == this.traitsKnown &&
          other.ph == this.ph &&
          other.allergens == this.allergens &&
          other.pieceGrams == this.pieceGrams &&
          other.density == this.density &&
          other.source == this.source &&
          other.confidence == this.confidence &&
          other.isCustom == this.isCustom &&
          other.isFavorite == this.isFavorite);
}

class FoodsCompanion extends UpdateCompanion<FoodRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<double?> kcal;
  final Value<double?> protein;
  final Value<double?> carbs;
  final Value<double?> sugars;
  final Value<double?> fat;
  final Value<double?> saturatedFat;
  final Value<double?> fiber;
  final Value<double?> salt;
  final Value<double?> caffeine;
  final Value<String> name;
  final Value<String> altNames;
  final Value<String> category;
  final Value<String> basis;
  final Value<String> traits;
  final Value<bool> traitsKnown;
  final Value<double?> ph;
  final Value<String> allergens;
  final Value<double?> pieceGrams;
  final Value<double?> density;
  final Value<String> source;
  final Value<String> confidence;
  final Value<bool> isCustom;
  final Value<bool> isFavorite;
  final Value<int> rowid;
  const FoodsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.kcal = const Value.absent(),
    this.protein = const Value.absent(),
    this.carbs = const Value.absent(),
    this.sugars = const Value.absent(),
    this.fat = const Value.absent(),
    this.saturatedFat = const Value.absent(),
    this.fiber = const Value.absent(),
    this.salt = const Value.absent(),
    this.caffeine = const Value.absent(),
    this.name = const Value.absent(),
    this.altNames = const Value.absent(),
    this.category = const Value.absent(),
    this.basis = const Value.absent(),
    this.traits = const Value.absent(),
    this.traitsKnown = const Value.absent(),
    this.ph = const Value.absent(),
    this.allergens = const Value.absent(),
    this.pieceGrams = const Value.absent(),
    this.density = const Value.absent(),
    this.source = const Value.absent(),
    this.confidence = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FoodsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.kcal = const Value.absent(),
    this.protein = const Value.absent(),
    this.carbs = const Value.absent(),
    this.sugars = const Value.absent(),
    this.fat = const Value.absent(),
    this.saturatedFat = const Value.absent(),
    this.fiber = const Value.absent(),
    this.salt = const Value.absent(),
    this.caffeine = const Value.absent(),
    required String name,
    this.altNames = const Value.absent(),
    required String category,
    required String basis,
    this.traits = const Value.absent(),
    this.traitsKnown = const Value.absent(),
    this.ph = const Value.absent(),
    this.allergens = const Value.absent(),
    this.pieceGrams = const Value.absent(),
    this.density = const Value.absent(),
    this.source = const Value.absent(),
    required String confidence,
    required bool isCustom,
    this.isFavorite = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       name = Value(name),
       category = Value(category),
       basis = Value(basis),
       confidence = Value(confidence),
       isCustom = Value(isCustom);
  static Insertable<FoodRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<double>? kcal,
    Expression<double>? protein,
    Expression<double>? carbs,
    Expression<double>? sugars,
    Expression<double>? fat,
    Expression<double>? saturatedFat,
    Expression<double>? fiber,
    Expression<double>? salt,
    Expression<double>? caffeine,
    Expression<String>? name,
    Expression<String>? altNames,
    Expression<String>? category,
    Expression<String>? basis,
    Expression<String>? traits,
    Expression<bool>? traitsKnown,
    Expression<double>? ph,
    Expression<String>? allergens,
    Expression<double>? pieceGrams,
    Expression<double>? density,
    Expression<String>? source,
    Expression<String>? confidence,
    Expression<bool>? isCustom,
    Expression<bool>? isFavorite,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (kcal != null) 'kcal': kcal,
      if (protein != null) 'protein': protein,
      if (carbs != null) 'carbs': carbs,
      if (sugars != null) 'sugars': sugars,
      if (fat != null) 'fat': fat,
      if (saturatedFat != null) 'saturated_fat': saturatedFat,
      if (fiber != null) 'fiber': fiber,
      if (salt != null) 'salt': salt,
      if (caffeine != null) 'caffeine': caffeine,
      if (name != null) 'name': name,
      if (altNames != null) 'alt_names': altNames,
      if (category != null) 'category': category,
      if (basis != null) 'basis': basis,
      if (traits != null) 'traits': traits,
      if (traitsKnown != null) 'traits_known': traitsKnown,
      if (ph != null) 'ph': ph,
      if (allergens != null) 'allergens': allergens,
      if (pieceGrams != null) 'piece_grams': pieceGrams,
      if (density != null) 'density': density,
      if (source != null) 'source': source,
      if (confidence != null) 'confidence': confidence,
      if (isCustom != null) 'is_custom': isCustom,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FoodsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<double?>? kcal,
    Value<double?>? protein,
    Value<double?>? carbs,
    Value<double?>? sugars,
    Value<double?>? fat,
    Value<double?>? saturatedFat,
    Value<double?>? fiber,
    Value<double?>? salt,
    Value<double?>? caffeine,
    Value<String>? name,
    Value<String>? altNames,
    Value<String>? category,
    Value<String>? basis,
    Value<String>? traits,
    Value<bool>? traitsKnown,
    Value<double?>? ph,
    Value<String>? allergens,
    Value<double?>? pieceGrams,
    Value<double?>? density,
    Value<String>? source,
    Value<String>? confidence,
    Value<bool>? isCustom,
    Value<bool>? isFavorite,
    Value<int>? rowid,
  }) {
    return FoodsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      kcal: kcal ?? this.kcal,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      sugars: sugars ?? this.sugars,
      fat: fat ?? this.fat,
      saturatedFat: saturatedFat ?? this.saturatedFat,
      fiber: fiber ?? this.fiber,
      salt: salt ?? this.salt,
      caffeine: caffeine ?? this.caffeine,
      name: name ?? this.name,
      altNames: altNames ?? this.altNames,
      category: category ?? this.category,
      basis: basis ?? this.basis,
      traits: traits ?? this.traits,
      traitsKnown: traitsKnown ?? this.traitsKnown,
      ph: ph ?? this.ph,
      allergens: allergens ?? this.allergens,
      pieceGrams: pieceGrams ?? this.pieceGrams,
      density: density ?? this.density,
      source: source ?? this.source,
      confidence: confidence ?? this.confidence,
      isCustom: isCustom ?? this.isCustom,
      isFavorite: isFavorite ?? this.isFavorite,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<double>(kcal.value);
    }
    if (protein.present) {
      map['protein'] = Variable<double>(protein.value);
    }
    if (carbs.present) {
      map['carbs'] = Variable<double>(carbs.value);
    }
    if (sugars.present) {
      map['sugars'] = Variable<double>(sugars.value);
    }
    if (fat.present) {
      map['fat'] = Variable<double>(fat.value);
    }
    if (saturatedFat.present) {
      map['saturated_fat'] = Variable<double>(saturatedFat.value);
    }
    if (fiber.present) {
      map['fiber'] = Variable<double>(fiber.value);
    }
    if (salt.present) {
      map['salt'] = Variable<double>(salt.value);
    }
    if (caffeine.present) {
      map['caffeine'] = Variable<double>(caffeine.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (altNames.present) {
      map['alt_names'] = Variable<String>(altNames.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (basis.present) {
      map['basis'] = Variable<String>(basis.value);
    }
    if (traits.present) {
      map['traits'] = Variable<String>(traits.value);
    }
    if (traitsKnown.present) {
      map['traits_known'] = Variable<bool>(traitsKnown.value);
    }
    if (ph.present) {
      map['ph'] = Variable<double>(ph.value);
    }
    if (allergens.present) {
      map['allergens'] = Variable<String>(allergens.value);
    }
    if (pieceGrams.present) {
      map['piece_grams'] = Variable<double>(pieceGrams.value);
    }
    if (density.present) {
      map['density'] = Variable<double>(density.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<String>(confidence.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('kcal: $kcal, ')
          ..write('protein: $protein, ')
          ..write('carbs: $carbs, ')
          ..write('sugars: $sugars, ')
          ..write('fat: $fat, ')
          ..write('saturatedFat: $saturatedFat, ')
          ..write('fiber: $fiber, ')
          ..write('salt: $salt, ')
          ..write('caffeine: $caffeine, ')
          ..write('name: $name, ')
          ..write('altNames: $altNames, ')
          ..write('category: $category, ')
          ..write('basis: $basis, ')
          ..write('traits: $traits, ')
          ..write('traitsKnown: $traitsKnown, ')
          ..write('ph: $ph, ')
          ..write('allergens: $allergens, ')
          ..write('pieceGrams: $pieceGrams, ')
          ..write('density: $density, ')
          ..write('source: $source, ')
          ..write('confidence: $confidence, ')
          ..write('isCustom: $isCustom, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealsTable extends Meals with TableInfo<$MealsTable, MealRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _consumedAtMeta = const VerificationMeta(
    'consumedAt',
  );
  @override
  late final GeneratedColumn<DateTime> consumedAt = GeneratedColumn<DateTime>(
    'consumed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _portionSizeMeta = const VerificationMeta(
    'portionSize',
  );
  @override
  late final GeneratedColumn<String> portionSize = GeneratedColumn<String>(
    'portion_size',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _preparationMethodMeta = const VerificationMeta(
    'preparationMethod',
  );
  @override
  late final GeneratedColumn<String> preparationMethod =
      GeneratedColumn<String>(
        'preparation_method',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
    'recipe_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recognitionMeta = const VerificationMeta(
    'recognition',
  );
  @override
  late final GeneratedColumn<String> recognition = GeneratedColumn<String>(
    'recognition',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDemoMeta = const VerificationMeta('isDemo');
  @override
  late final GeneratedColumn<bool> isDemo = GeneratedColumn<bool>(
    'is_demo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_demo" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    name,
    consumedAt,
    category,
    portionSize,
    preparationMethod,
    photoPath,
    notes,
    recipeId,
    source,
    recognition,
    isDemo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meals';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('consumed_at')) {
      context.handle(
        _consumedAtMeta,
        consumedAt.isAcceptableOrUnknown(data['consumed_at']!, _consumedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_consumedAtMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('portion_size')) {
      context.handle(
        _portionSizeMeta,
        portionSize.isAcceptableOrUnknown(
          data['portion_size']!,
          _portionSizeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_portionSizeMeta);
    }
    if (data.containsKey('preparation_method')) {
      context.handle(
        _preparationMethodMeta,
        preparationMethod.isAcceptableOrUnknown(
          data['preparation_method']!,
          _preparationMethodMeta,
        ),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('recognition')) {
      context.handle(
        _recognitionMeta,
        recognition.isAcceptableOrUnknown(
          data['recognition']!,
          _recognitionMeta,
        ),
      );
    }
    if (data.containsKey('is_demo')) {
      context.handle(
        _isDemoMeta,
        isDemo.isAcceptableOrUnknown(data['is_demo']!, _isDemoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      consumedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}consumed_at'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      portionSize: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}portion_size'],
      )!,
      preparationMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preparation_method'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      recognition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recognition'],
      ),
      isDemo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_demo'],
      )!,
    );
  }

  @override
  $MealsTable createAlias(String alias) {
    return $MealsTable(attachedDatabase, alias);
  }
}

class MealRow extends DataClass implements Insertable<MealRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String name;
  final DateTime consumedAt;
  final String category;
  final String portionSize;
  final String? preparationMethod;
  final String? photoPath;
  final String notes;
  final String? recipeId;
  final String source;

  /// JSON of the photo recognition, see `MealRecognition`.
  final String? recognition;
  final bool isDemo;
  const MealRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.name,
    required this.consumedAt,
    required this.category,
    required this.portionSize,
    this.preparationMethod,
    this.photoPath,
    required this.notes,
    this.recipeId,
    required this.source,
    this.recognition,
    required this.isDemo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['name'] = Variable<String>(name);
    map['consumed_at'] = Variable<DateTime>(consumedAt);
    map['category'] = Variable<String>(category);
    map['portion_size'] = Variable<String>(portionSize);
    if (!nullToAbsent || preparationMethod != null) {
      map['preparation_method'] = Variable<String>(preparationMethod);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['notes'] = Variable<String>(notes);
    if (!nullToAbsent || recipeId != null) {
      map['recipe_id'] = Variable<String>(recipeId);
    }
    map['source'] = Variable<String>(source);
    if (!nullToAbsent || recognition != null) {
      map['recognition'] = Variable<String>(recognition);
    }
    map['is_demo'] = Variable<bool>(isDemo);
    return map;
  }

  MealsCompanion toCompanion(bool nullToAbsent) {
    return MealsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      name: Value(name),
      consumedAt: Value(consumedAt),
      category: Value(category),
      portionSize: Value(portionSize),
      preparationMethod: preparationMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(preparationMethod),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      notes: Value(notes),
      recipeId: recipeId == null && nullToAbsent
          ? const Value.absent()
          : Value(recipeId),
      source: Value(source),
      recognition: recognition == null && nullToAbsent
          ? const Value.absent()
          : Value(recognition),
      isDemo: Value(isDemo),
    );
  }

  factory MealRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      name: serializer.fromJson<String>(json['name']),
      consumedAt: serializer.fromJson<DateTime>(json['consumedAt']),
      category: serializer.fromJson<String>(json['category']),
      portionSize: serializer.fromJson<String>(json['portionSize']),
      preparationMethod: serializer.fromJson<String?>(
        json['preparationMethod'],
      ),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      notes: serializer.fromJson<String>(json['notes']),
      recipeId: serializer.fromJson<String?>(json['recipeId']),
      source: serializer.fromJson<String>(json['source']),
      recognition: serializer.fromJson<String?>(json['recognition']),
      isDemo: serializer.fromJson<bool>(json['isDemo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'name': serializer.toJson<String>(name),
      'consumedAt': serializer.toJson<DateTime>(consumedAt),
      'category': serializer.toJson<String>(category),
      'portionSize': serializer.toJson<String>(portionSize),
      'preparationMethod': serializer.toJson<String?>(preparationMethod),
      'photoPath': serializer.toJson<String?>(photoPath),
      'notes': serializer.toJson<String>(notes),
      'recipeId': serializer.toJson<String?>(recipeId),
      'source': serializer.toJson<String>(source),
      'recognition': serializer.toJson<String?>(recognition),
      'isDemo': serializer.toJson<bool>(isDemo),
    };
  }

  MealRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? name,
    DateTime? consumedAt,
    String? category,
    String? portionSize,
    Value<String?> preparationMethod = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
    String? notes,
    Value<String?> recipeId = const Value.absent(),
    String? source,
    Value<String?> recognition = const Value.absent(),
    bool? isDemo,
  }) => MealRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    name: name ?? this.name,
    consumedAt: consumedAt ?? this.consumedAt,
    category: category ?? this.category,
    portionSize: portionSize ?? this.portionSize,
    preparationMethod: preparationMethod.present
        ? preparationMethod.value
        : this.preparationMethod,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    notes: notes ?? this.notes,
    recipeId: recipeId.present ? recipeId.value : this.recipeId,
    source: source ?? this.source,
    recognition: recognition.present ? recognition.value : this.recognition,
    isDemo: isDemo ?? this.isDemo,
  );
  MealRow copyWithCompanion(MealsCompanion data) {
    return MealRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      name: data.name.present ? data.name.value : this.name,
      consumedAt: data.consumedAt.present
          ? data.consumedAt.value
          : this.consumedAt,
      category: data.category.present ? data.category.value : this.category,
      portionSize: data.portionSize.present
          ? data.portionSize.value
          : this.portionSize,
      preparationMethod: data.preparationMethod.present
          ? data.preparationMethod.value
          : this.preparationMethod,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      notes: data.notes.present ? data.notes.value : this.notes,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      source: data.source.present ? data.source.value : this.source,
      recognition: data.recognition.present
          ? data.recognition.value
          : this.recognition,
      isDemo: data.isDemo.present ? data.isDemo.value : this.isDemo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('consumedAt: $consumedAt, ')
          ..write('category: $category, ')
          ..write('portionSize: $portionSize, ')
          ..write('preparationMethod: $preparationMethod, ')
          ..write('photoPath: $photoPath, ')
          ..write('notes: $notes, ')
          ..write('recipeId: $recipeId, ')
          ..write('source: $source, ')
          ..write('recognition: $recognition, ')
          ..write('isDemo: $isDemo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    name,
    consumedAt,
    category,
    portionSize,
    preparationMethod,
    photoPath,
    notes,
    recipeId,
    source,
    recognition,
    isDemo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.name == this.name &&
          other.consumedAt == this.consumedAt &&
          other.category == this.category &&
          other.portionSize == this.portionSize &&
          other.preparationMethod == this.preparationMethod &&
          other.photoPath == this.photoPath &&
          other.notes == this.notes &&
          other.recipeId == this.recipeId &&
          other.source == this.source &&
          other.recognition == this.recognition &&
          other.isDemo == this.isDemo);
}

class MealsCompanion extends UpdateCompanion<MealRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> name;
  final Value<DateTime> consumedAt;
  final Value<String> category;
  final Value<String> portionSize;
  final Value<String?> preparationMethod;
  final Value<String?> photoPath;
  final Value<String> notes;
  final Value<String?> recipeId;
  final Value<String> source;
  final Value<String?> recognition;
  final Value<bool> isDemo;
  final Value<int> rowid;
  const MealsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.name = const Value.absent(),
    this.consumedAt = const Value.absent(),
    this.category = const Value.absent(),
    this.portionSize = const Value.absent(),
    this.preparationMethod = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.notes = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.source = const Value.absent(),
    this.recognition = const Value.absent(),
    this.isDemo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String name,
    required DateTime consumedAt,
    required String category,
    required String portionSize,
    this.preparationMethod = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.notes = const Value.absent(),
    this.recipeId = const Value.absent(),
    required String source,
    this.recognition = const Value.absent(),
    this.isDemo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       name = Value(name),
       consumedAt = Value(consumedAt),
       category = Value(category),
       portionSize = Value(portionSize),
       source = Value(source);
  static Insertable<MealRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? name,
    Expression<DateTime>? consumedAt,
    Expression<String>? category,
    Expression<String>? portionSize,
    Expression<String>? preparationMethod,
    Expression<String>? photoPath,
    Expression<String>? notes,
    Expression<String>? recipeId,
    Expression<String>? source,
    Expression<String>? recognition,
    Expression<bool>? isDemo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (name != null) 'name': name,
      if (consumedAt != null) 'consumed_at': consumedAt,
      if (category != null) 'category': category,
      if (portionSize != null) 'portion_size': portionSize,
      if (preparationMethod != null) 'preparation_method': preparationMethod,
      if (photoPath != null) 'photo_path': photoPath,
      if (notes != null) 'notes': notes,
      if (recipeId != null) 'recipe_id': recipeId,
      if (source != null) 'source': source,
      if (recognition != null) 'recognition': recognition,
      if (isDemo != null) 'is_demo': isDemo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? name,
    Value<DateTime>? consumedAt,
    Value<String>? category,
    Value<String>? portionSize,
    Value<String?>? preparationMethod,
    Value<String?>? photoPath,
    Value<String>? notes,
    Value<String?>? recipeId,
    Value<String>? source,
    Value<String?>? recognition,
    Value<bool>? isDemo,
    Value<int>? rowid,
  }) {
    return MealsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      name: name ?? this.name,
      consumedAt: consumedAt ?? this.consumedAt,
      category: category ?? this.category,
      portionSize: portionSize ?? this.portionSize,
      preparationMethod: preparationMethod ?? this.preparationMethod,
      photoPath: photoPath ?? this.photoPath,
      notes: notes ?? this.notes,
      recipeId: recipeId ?? this.recipeId,
      source: source ?? this.source,
      recognition: recognition ?? this.recognition,
      isDemo: isDemo ?? this.isDemo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (consumedAt.present) {
      map['consumed_at'] = Variable<DateTime>(consumedAt.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (portionSize.present) {
      map['portion_size'] = Variable<String>(portionSize.value);
    }
    if (preparationMethod.present) {
      map['preparation_method'] = Variable<String>(preparationMethod.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (recognition.present) {
      map['recognition'] = Variable<String>(recognition.value);
    }
    if (isDemo.present) {
      map['is_demo'] = Variable<bool>(isDemo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('consumedAt: $consumedAt, ')
          ..write('category: $category, ')
          ..write('portionSize: $portionSize, ')
          ..write('preparationMethod: $preparationMethod, ')
          ..write('photoPath: $photoPath, ')
          ..write('notes: $notes, ')
          ..write('recipeId: $recipeId, ')
          ..write('source: $source, ')
          ..write('recognition: $recognition, ')
          ..write('isDemo: $isDemo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealIngredientsTable extends MealIngredients
    with TableInfo<$MealIngredientsTable, MealIngredientRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealIngredientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<String> foodId = GeneratedColumn<String>(
    'food_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseAmountMeta = const VerificationMeta(
    'baseAmount',
  );
  @override
  late final GeneratedColumn<double> baseAmount = GeneratedColumn<double>(
    'base_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _traitsMeta = const VerificationMeta('traits');
  @override
  late final GeneratedColumn<String> traits = GeneratedColumn<String>(
    'traits',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _traitsKnownMeta = const VerificationMeta(
    'traitsKnown',
  );
  @override
  late final GeneratedColumn<bool> traitsKnown = GeneratedColumn<bool>(
    'traits_known',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("traits_known" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _allergensMeta = const VerificationMeta(
    'allergens',
  );
  @override
  late final GeneratedColumn<String> allergens = GeneratedColumn<String>(
    'allergens',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _isUncertainMeta = const VerificationMeta(
    'isUncertain',
  );
  @override
  late final GeneratedColumn<bool> isUncertain = GeneratedColumn<bool>(
    'is_uncertain',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_uncertain" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<double> kcal = GeneratedColumn<double>(
    'kcal',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proteinMeta = const VerificationMeta(
    'protein',
  );
  @override
  late final GeneratedColumn<double> protein = GeneratedColumn<double>(
    'protein',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _carbsMeta = const VerificationMeta('carbs');
  @override
  late final GeneratedColumn<double> carbs = GeneratedColumn<double>(
    'carbs',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sugarsMeta = const VerificationMeta('sugars');
  @override
  late final GeneratedColumn<double> sugars = GeneratedColumn<double>(
    'sugars',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fatMeta = const VerificationMeta('fat');
  @override
  late final GeneratedColumn<double> fat = GeneratedColumn<double>(
    'fat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _saturatedFatMeta = const VerificationMeta(
    'saturatedFat',
  );
  @override
  late final GeneratedColumn<double> saturatedFat = GeneratedColumn<double>(
    'saturated_fat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fiberMeta = const VerificationMeta('fiber');
  @override
  late final GeneratedColumn<double> fiber = GeneratedColumn<double>(
    'fiber',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _saltMeta = const VerificationMeta('salt');
  @override
  late final GeneratedColumn<double> salt = GeneratedColumn<double>(
    'salt',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _caffeineMeta = const VerificationMeta(
    'caffeine',
  );
  @override
  late final GeneratedColumn<double> caffeine = GeneratedColumn<double>(
    'caffeine',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mealIdMeta = const VerificationMeta('mealId');
  @override
  late final GeneratedColumn<String> mealId = GeneratedColumn<String>(
    'meal_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meals (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    position,
    foodId,
    name,
    amount,
    unit,
    baseAmount,
    traits,
    traitsKnown,
    allergens,
    isUncertain,
    kcal,
    protein,
    carbs,
    sugars,
    fat,
    saturatedFat,
    fiber,
    salt,
    caffeine,
    mealId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_ingredients';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealIngredientRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('base_amount')) {
      context.handle(
        _baseAmountMeta,
        baseAmount.isAcceptableOrUnknown(data['base_amount']!, _baseAmountMeta),
      );
    }
    if (data.containsKey('traits')) {
      context.handle(
        _traitsMeta,
        traits.isAcceptableOrUnknown(data['traits']!, _traitsMeta),
      );
    }
    if (data.containsKey('traits_known')) {
      context.handle(
        _traitsKnownMeta,
        traitsKnown.isAcceptableOrUnknown(
          data['traits_known']!,
          _traitsKnownMeta,
        ),
      );
    }
    if (data.containsKey('allergens')) {
      context.handle(
        _allergensMeta,
        allergens.isAcceptableOrUnknown(data['allergens']!, _allergensMeta),
      );
    }
    if (data.containsKey('is_uncertain')) {
      context.handle(
        _isUncertainMeta,
        isUncertain.isAcceptableOrUnknown(
          data['is_uncertain']!,
          _isUncertainMeta,
        ),
      );
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    }
    if (data.containsKey('protein')) {
      context.handle(
        _proteinMeta,
        protein.isAcceptableOrUnknown(data['protein']!, _proteinMeta),
      );
    }
    if (data.containsKey('carbs')) {
      context.handle(
        _carbsMeta,
        carbs.isAcceptableOrUnknown(data['carbs']!, _carbsMeta),
      );
    }
    if (data.containsKey('sugars')) {
      context.handle(
        _sugarsMeta,
        sugars.isAcceptableOrUnknown(data['sugars']!, _sugarsMeta),
      );
    }
    if (data.containsKey('fat')) {
      context.handle(
        _fatMeta,
        fat.isAcceptableOrUnknown(data['fat']!, _fatMeta),
      );
    }
    if (data.containsKey('saturated_fat')) {
      context.handle(
        _saturatedFatMeta,
        saturatedFat.isAcceptableOrUnknown(
          data['saturated_fat']!,
          _saturatedFatMeta,
        ),
      );
    }
    if (data.containsKey('fiber')) {
      context.handle(
        _fiberMeta,
        fiber.isAcceptableOrUnknown(data['fiber']!, _fiberMeta),
      );
    }
    if (data.containsKey('salt')) {
      context.handle(
        _saltMeta,
        salt.isAcceptableOrUnknown(data['salt']!, _saltMeta),
      );
    }
    if (data.containsKey('caffeine')) {
      context.handle(
        _caffeineMeta,
        caffeine.isAcceptableOrUnknown(data['caffeine']!, _caffeineMeta),
      );
    }
    if (data.containsKey('meal_id')) {
      context.handle(
        _mealIdMeta,
        mealId.isAcceptableOrUnknown(data['meal_id']!, _mealIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mealIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealIngredientRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealIngredientRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      ),
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      baseAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}base_amount'],
      ),
      traits: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}traits'],
      )!,
      traitsKnown: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}traits_known'],
      )!,
      allergens: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergens'],
      )!,
      isUncertain: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_uncertain'],
      )!,
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal'],
      ),
      protein: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein'],
      ),
      carbs: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs'],
      ),
      sugars: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sugars'],
      ),
      fat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat'],
      ),
      saturatedFat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}saturated_fat'],
      ),
      fiber: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fiber'],
      ),
      salt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}salt'],
      ),
      caffeine: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}caffeine'],
      ),
      mealId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_id'],
      )!,
    );
  }

  @override
  $MealIngredientsTable createAlias(String alias) {
    return $MealIngredientsTable(attachedDatabase, alias);
  }
}

class MealIngredientRow extends DataClass
    implements Insertable<MealIngredientRow> {
  final String id;
  final int position;
  final String? foodId;
  final String name;
  final double? amount;
  final String unit;
  final double? baseAmount;
  final String traits;
  final bool traitsKnown;
  final String allergens;
  final bool isUncertain;
  final double? kcal;
  final double? protein;
  final double? carbs;
  final double? sugars;
  final double? fat;
  final double? saturatedFat;
  final double? fiber;
  final double? salt;
  final double? caffeine;
  final String mealId;
  const MealIngredientRow({
    required this.id,
    required this.position,
    this.foodId,
    required this.name,
    this.amount,
    required this.unit,
    this.baseAmount,
    required this.traits,
    required this.traitsKnown,
    required this.allergens,
    required this.isUncertain,
    this.kcal,
    this.protein,
    this.carbs,
    this.sugars,
    this.fat,
    this.saturatedFat,
    this.fiber,
    this.salt,
    this.caffeine,
    required this.mealId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['position'] = Variable<int>(position);
    if (!nullToAbsent || foodId != null) {
      map['food_id'] = Variable<String>(foodId);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<double>(amount);
    }
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || baseAmount != null) {
      map['base_amount'] = Variable<double>(baseAmount);
    }
    map['traits'] = Variable<String>(traits);
    map['traits_known'] = Variable<bool>(traitsKnown);
    map['allergens'] = Variable<String>(allergens);
    map['is_uncertain'] = Variable<bool>(isUncertain);
    if (!nullToAbsent || kcal != null) {
      map['kcal'] = Variable<double>(kcal);
    }
    if (!nullToAbsent || protein != null) {
      map['protein'] = Variable<double>(protein);
    }
    if (!nullToAbsent || carbs != null) {
      map['carbs'] = Variable<double>(carbs);
    }
    if (!nullToAbsent || sugars != null) {
      map['sugars'] = Variable<double>(sugars);
    }
    if (!nullToAbsent || fat != null) {
      map['fat'] = Variable<double>(fat);
    }
    if (!nullToAbsent || saturatedFat != null) {
      map['saturated_fat'] = Variable<double>(saturatedFat);
    }
    if (!nullToAbsent || fiber != null) {
      map['fiber'] = Variable<double>(fiber);
    }
    if (!nullToAbsent || salt != null) {
      map['salt'] = Variable<double>(salt);
    }
    if (!nullToAbsent || caffeine != null) {
      map['caffeine'] = Variable<double>(caffeine);
    }
    map['meal_id'] = Variable<String>(mealId);
    return map;
  }

  MealIngredientsCompanion toCompanion(bool nullToAbsent) {
    return MealIngredientsCompanion(
      id: Value(id),
      position: Value(position),
      foodId: foodId == null && nullToAbsent
          ? const Value.absent()
          : Value(foodId),
      name: Value(name),
      amount: amount == null && nullToAbsent
          ? const Value.absent()
          : Value(amount),
      unit: Value(unit),
      baseAmount: baseAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(baseAmount),
      traits: Value(traits),
      traitsKnown: Value(traitsKnown),
      allergens: Value(allergens),
      isUncertain: Value(isUncertain),
      kcal: kcal == null && nullToAbsent ? const Value.absent() : Value(kcal),
      protein: protein == null && nullToAbsent
          ? const Value.absent()
          : Value(protein),
      carbs: carbs == null && nullToAbsent
          ? const Value.absent()
          : Value(carbs),
      sugars: sugars == null && nullToAbsent
          ? const Value.absent()
          : Value(sugars),
      fat: fat == null && nullToAbsent ? const Value.absent() : Value(fat),
      saturatedFat: saturatedFat == null && nullToAbsent
          ? const Value.absent()
          : Value(saturatedFat),
      fiber: fiber == null && nullToAbsent
          ? const Value.absent()
          : Value(fiber),
      salt: salt == null && nullToAbsent ? const Value.absent() : Value(salt),
      caffeine: caffeine == null && nullToAbsent
          ? const Value.absent()
          : Value(caffeine),
      mealId: Value(mealId),
    );
  }

  factory MealIngredientRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealIngredientRow(
      id: serializer.fromJson<String>(json['id']),
      position: serializer.fromJson<int>(json['position']),
      foodId: serializer.fromJson<String?>(json['foodId']),
      name: serializer.fromJson<String>(json['name']),
      amount: serializer.fromJson<double?>(json['amount']),
      unit: serializer.fromJson<String>(json['unit']),
      baseAmount: serializer.fromJson<double?>(json['baseAmount']),
      traits: serializer.fromJson<String>(json['traits']),
      traitsKnown: serializer.fromJson<bool>(json['traitsKnown']),
      allergens: serializer.fromJson<String>(json['allergens']),
      isUncertain: serializer.fromJson<bool>(json['isUncertain']),
      kcal: serializer.fromJson<double?>(json['kcal']),
      protein: serializer.fromJson<double?>(json['protein']),
      carbs: serializer.fromJson<double?>(json['carbs']),
      sugars: serializer.fromJson<double?>(json['sugars']),
      fat: serializer.fromJson<double?>(json['fat']),
      saturatedFat: serializer.fromJson<double?>(json['saturatedFat']),
      fiber: serializer.fromJson<double?>(json['fiber']),
      salt: serializer.fromJson<double?>(json['salt']),
      caffeine: serializer.fromJson<double?>(json['caffeine']),
      mealId: serializer.fromJson<String>(json['mealId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'position': serializer.toJson<int>(position),
      'foodId': serializer.toJson<String?>(foodId),
      'name': serializer.toJson<String>(name),
      'amount': serializer.toJson<double?>(amount),
      'unit': serializer.toJson<String>(unit),
      'baseAmount': serializer.toJson<double?>(baseAmount),
      'traits': serializer.toJson<String>(traits),
      'traitsKnown': serializer.toJson<bool>(traitsKnown),
      'allergens': serializer.toJson<String>(allergens),
      'isUncertain': serializer.toJson<bool>(isUncertain),
      'kcal': serializer.toJson<double?>(kcal),
      'protein': serializer.toJson<double?>(protein),
      'carbs': serializer.toJson<double?>(carbs),
      'sugars': serializer.toJson<double?>(sugars),
      'fat': serializer.toJson<double?>(fat),
      'saturatedFat': serializer.toJson<double?>(saturatedFat),
      'fiber': serializer.toJson<double?>(fiber),
      'salt': serializer.toJson<double?>(salt),
      'caffeine': serializer.toJson<double?>(caffeine),
      'mealId': serializer.toJson<String>(mealId),
    };
  }

  MealIngredientRow copyWith({
    String? id,
    int? position,
    Value<String?> foodId = const Value.absent(),
    String? name,
    Value<double?> amount = const Value.absent(),
    String? unit,
    Value<double?> baseAmount = const Value.absent(),
    String? traits,
    bool? traitsKnown,
    String? allergens,
    bool? isUncertain,
    Value<double?> kcal = const Value.absent(),
    Value<double?> protein = const Value.absent(),
    Value<double?> carbs = const Value.absent(),
    Value<double?> sugars = const Value.absent(),
    Value<double?> fat = const Value.absent(),
    Value<double?> saturatedFat = const Value.absent(),
    Value<double?> fiber = const Value.absent(),
    Value<double?> salt = const Value.absent(),
    Value<double?> caffeine = const Value.absent(),
    String? mealId,
  }) => MealIngredientRow(
    id: id ?? this.id,
    position: position ?? this.position,
    foodId: foodId.present ? foodId.value : this.foodId,
    name: name ?? this.name,
    amount: amount.present ? amount.value : this.amount,
    unit: unit ?? this.unit,
    baseAmount: baseAmount.present ? baseAmount.value : this.baseAmount,
    traits: traits ?? this.traits,
    traitsKnown: traitsKnown ?? this.traitsKnown,
    allergens: allergens ?? this.allergens,
    isUncertain: isUncertain ?? this.isUncertain,
    kcal: kcal.present ? kcal.value : this.kcal,
    protein: protein.present ? protein.value : this.protein,
    carbs: carbs.present ? carbs.value : this.carbs,
    sugars: sugars.present ? sugars.value : this.sugars,
    fat: fat.present ? fat.value : this.fat,
    saturatedFat: saturatedFat.present ? saturatedFat.value : this.saturatedFat,
    fiber: fiber.present ? fiber.value : this.fiber,
    salt: salt.present ? salt.value : this.salt,
    caffeine: caffeine.present ? caffeine.value : this.caffeine,
    mealId: mealId ?? this.mealId,
  );
  MealIngredientRow copyWithCompanion(MealIngredientsCompanion data) {
    return MealIngredientRow(
      id: data.id.present ? data.id.value : this.id,
      position: data.position.present ? data.position.value : this.position,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      name: data.name.present ? data.name.value : this.name,
      amount: data.amount.present ? data.amount.value : this.amount,
      unit: data.unit.present ? data.unit.value : this.unit,
      baseAmount: data.baseAmount.present
          ? data.baseAmount.value
          : this.baseAmount,
      traits: data.traits.present ? data.traits.value : this.traits,
      traitsKnown: data.traitsKnown.present
          ? data.traitsKnown.value
          : this.traitsKnown,
      allergens: data.allergens.present ? data.allergens.value : this.allergens,
      isUncertain: data.isUncertain.present
          ? data.isUncertain.value
          : this.isUncertain,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      protein: data.protein.present ? data.protein.value : this.protein,
      carbs: data.carbs.present ? data.carbs.value : this.carbs,
      sugars: data.sugars.present ? data.sugars.value : this.sugars,
      fat: data.fat.present ? data.fat.value : this.fat,
      saturatedFat: data.saturatedFat.present
          ? data.saturatedFat.value
          : this.saturatedFat,
      fiber: data.fiber.present ? data.fiber.value : this.fiber,
      salt: data.salt.present ? data.salt.value : this.salt,
      caffeine: data.caffeine.present ? data.caffeine.value : this.caffeine,
      mealId: data.mealId.present ? data.mealId.value : this.mealId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealIngredientRow(')
          ..write('id: $id, ')
          ..write('position: $position, ')
          ..write('foodId: $foodId, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('baseAmount: $baseAmount, ')
          ..write('traits: $traits, ')
          ..write('traitsKnown: $traitsKnown, ')
          ..write('allergens: $allergens, ')
          ..write('isUncertain: $isUncertain, ')
          ..write('kcal: $kcal, ')
          ..write('protein: $protein, ')
          ..write('carbs: $carbs, ')
          ..write('sugars: $sugars, ')
          ..write('fat: $fat, ')
          ..write('saturatedFat: $saturatedFat, ')
          ..write('fiber: $fiber, ')
          ..write('salt: $salt, ')
          ..write('caffeine: $caffeine, ')
          ..write('mealId: $mealId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    position,
    foodId,
    name,
    amount,
    unit,
    baseAmount,
    traits,
    traitsKnown,
    allergens,
    isUncertain,
    kcal,
    protein,
    carbs,
    sugars,
    fat,
    saturatedFat,
    fiber,
    salt,
    caffeine,
    mealId,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealIngredientRow &&
          other.id == this.id &&
          other.position == this.position &&
          other.foodId == this.foodId &&
          other.name == this.name &&
          other.amount == this.amount &&
          other.unit == this.unit &&
          other.baseAmount == this.baseAmount &&
          other.traits == this.traits &&
          other.traitsKnown == this.traitsKnown &&
          other.allergens == this.allergens &&
          other.isUncertain == this.isUncertain &&
          other.kcal == this.kcal &&
          other.protein == this.protein &&
          other.carbs == this.carbs &&
          other.sugars == this.sugars &&
          other.fat == this.fat &&
          other.saturatedFat == this.saturatedFat &&
          other.fiber == this.fiber &&
          other.salt == this.salt &&
          other.caffeine == this.caffeine &&
          other.mealId == this.mealId);
}

class MealIngredientsCompanion extends UpdateCompanion<MealIngredientRow> {
  final Value<String> id;
  final Value<int> position;
  final Value<String?> foodId;
  final Value<String> name;
  final Value<double?> amount;
  final Value<String> unit;
  final Value<double?> baseAmount;
  final Value<String> traits;
  final Value<bool> traitsKnown;
  final Value<String> allergens;
  final Value<bool> isUncertain;
  final Value<double?> kcal;
  final Value<double?> protein;
  final Value<double?> carbs;
  final Value<double?> sugars;
  final Value<double?> fat;
  final Value<double?> saturatedFat;
  final Value<double?> fiber;
  final Value<double?> salt;
  final Value<double?> caffeine;
  final Value<String> mealId;
  final Value<int> rowid;
  const MealIngredientsCompanion({
    this.id = const Value.absent(),
    this.position = const Value.absent(),
    this.foodId = const Value.absent(),
    this.name = const Value.absent(),
    this.amount = const Value.absent(),
    this.unit = const Value.absent(),
    this.baseAmount = const Value.absent(),
    this.traits = const Value.absent(),
    this.traitsKnown = const Value.absent(),
    this.allergens = const Value.absent(),
    this.isUncertain = const Value.absent(),
    this.kcal = const Value.absent(),
    this.protein = const Value.absent(),
    this.carbs = const Value.absent(),
    this.sugars = const Value.absent(),
    this.fat = const Value.absent(),
    this.saturatedFat = const Value.absent(),
    this.fiber = const Value.absent(),
    this.salt = const Value.absent(),
    this.caffeine = const Value.absent(),
    this.mealId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealIngredientsCompanion.insert({
    required String id,
    required int position,
    this.foodId = const Value.absent(),
    required String name,
    this.amount = const Value.absent(),
    required String unit,
    this.baseAmount = const Value.absent(),
    this.traits = const Value.absent(),
    this.traitsKnown = const Value.absent(),
    this.allergens = const Value.absent(),
    this.isUncertain = const Value.absent(),
    this.kcal = const Value.absent(),
    this.protein = const Value.absent(),
    this.carbs = const Value.absent(),
    this.sugars = const Value.absent(),
    this.fat = const Value.absent(),
    this.saturatedFat = const Value.absent(),
    this.fiber = const Value.absent(),
    this.salt = const Value.absent(),
    this.caffeine = const Value.absent(),
    required String mealId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       position = Value(position),
       name = Value(name),
       unit = Value(unit),
       mealId = Value(mealId);
  static Insertable<MealIngredientRow> custom({
    Expression<String>? id,
    Expression<int>? position,
    Expression<String>? foodId,
    Expression<String>? name,
    Expression<double>? amount,
    Expression<String>? unit,
    Expression<double>? baseAmount,
    Expression<String>? traits,
    Expression<bool>? traitsKnown,
    Expression<String>? allergens,
    Expression<bool>? isUncertain,
    Expression<double>? kcal,
    Expression<double>? protein,
    Expression<double>? carbs,
    Expression<double>? sugars,
    Expression<double>? fat,
    Expression<double>? saturatedFat,
    Expression<double>? fiber,
    Expression<double>? salt,
    Expression<double>? caffeine,
    Expression<String>? mealId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (position != null) 'position': position,
      if (foodId != null) 'food_id': foodId,
      if (name != null) 'name': name,
      if (amount != null) 'amount': amount,
      if (unit != null) 'unit': unit,
      if (baseAmount != null) 'base_amount': baseAmount,
      if (traits != null) 'traits': traits,
      if (traitsKnown != null) 'traits_known': traitsKnown,
      if (allergens != null) 'allergens': allergens,
      if (isUncertain != null) 'is_uncertain': isUncertain,
      if (kcal != null) 'kcal': kcal,
      if (protein != null) 'protein': protein,
      if (carbs != null) 'carbs': carbs,
      if (sugars != null) 'sugars': sugars,
      if (fat != null) 'fat': fat,
      if (saturatedFat != null) 'saturated_fat': saturatedFat,
      if (fiber != null) 'fiber': fiber,
      if (salt != null) 'salt': salt,
      if (caffeine != null) 'caffeine': caffeine,
      if (mealId != null) 'meal_id': mealId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealIngredientsCompanion copyWith({
    Value<String>? id,
    Value<int>? position,
    Value<String?>? foodId,
    Value<String>? name,
    Value<double?>? amount,
    Value<String>? unit,
    Value<double?>? baseAmount,
    Value<String>? traits,
    Value<bool>? traitsKnown,
    Value<String>? allergens,
    Value<bool>? isUncertain,
    Value<double?>? kcal,
    Value<double?>? protein,
    Value<double?>? carbs,
    Value<double?>? sugars,
    Value<double?>? fat,
    Value<double?>? saturatedFat,
    Value<double?>? fiber,
    Value<double?>? salt,
    Value<double?>? caffeine,
    Value<String>? mealId,
    Value<int>? rowid,
  }) {
    return MealIngredientsCompanion(
      id: id ?? this.id,
      position: position ?? this.position,
      foodId: foodId ?? this.foodId,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      unit: unit ?? this.unit,
      baseAmount: baseAmount ?? this.baseAmount,
      traits: traits ?? this.traits,
      traitsKnown: traitsKnown ?? this.traitsKnown,
      allergens: allergens ?? this.allergens,
      isUncertain: isUncertain ?? this.isUncertain,
      kcal: kcal ?? this.kcal,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      sugars: sugars ?? this.sugars,
      fat: fat ?? this.fat,
      saturatedFat: saturatedFat ?? this.saturatedFat,
      fiber: fiber ?? this.fiber,
      salt: salt ?? this.salt,
      caffeine: caffeine ?? this.caffeine,
      mealId: mealId ?? this.mealId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<String>(foodId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (baseAmount.present) {
      map['base_amount'] = Variable<double>(baseAmount.value);
    }
    if (traits.present) {
      map['traits'] = Variable<String>(traits.value);
    }
    if (traitsKnown.present) {
      map['traits_known'] = Variable<bool>(traitsKnown.value);
    }
    if (allergens.present) {
      map['allergens'] = Variable<String>(allergens.value);
    }
    if (isUncertain.present) {
      map['is_uncertain'] = Variable<bool>(isUncertain.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<double>(kcal.value);
    }
    if (protein.present) {
      map['protein'] = Variable<double>(protein.value);
    }
    if (carbs.present) {
      map['carbs'] = Variable<double>(carbs.value);
    }
    if (sugars.present) {
      map['sugars'] = Variable<double>(sugars.value);
    }
    if (fat.present) {
      map['fat'] = Variable<double>(fat.value);
    }
    if (saturatedFat.present) {
      map['saturated_fat'] = Variable<double>(saturatedFat.value);
    }
    if (fiber.present) {
      map['fiber'] = Variable<double>(fiber.value);
    }
    if (salt.present) {
      map['salt'] = Variable<double>(salt.value);
    }
    if (caffeine.present) {
      map['caffeine'] = Variable<double>(caffeine.value);
    }
    if (mealId.present) {
      map['meal_id'] = Variable<String>(mealId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealIngredientsCompanion(')
          ..write('id: $id, ')
          ..write('position: $position, ')
          ..write('foodId: $foodId, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('baseAmount: $baseAmount, ')
          ..write('traits: $traits, ')
          ..write('traitsKnown: $traitsKnown, ')
          ..write('allergens: $allergens, ')
          ..write('isUncertain: $isUncertain, ')
          ..write('kcal: $kcal, ')
          ..write('protein: $protein, ')
          ..write('carbs: $carbs, ')
          ..write('sugars: $sugars, ')
          ..write('fat: $fat, ')
          ..write('saturatedFat: $saturatedFat, ')
          ..write('fiber: $fiber, ')
          ..write('salt: $salt, ')
          ..write('caffeine: $caffeine, ')
          ..write('mealId: $mealId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SymptomTypesTable extends SymptomTypes
    with TableInfo<$SymptomTypesTable, SymptomTypeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SymptomTypesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
    'is_custom',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_custom" IN (0, 1))',
    ),
  );
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    name,
    isCustom,
    isEnabled,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'symptom_types';
  @override
  VerificationContext validateIntegrity(
    Insertable<SymptomTypeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
      );
    } else if (isInserting) {
      context.missing(_isCustomMeta);
    }
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SymptomTypeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SymptomTypeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_custom'],
      )!,
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $SymptomTypesTable createAlias(String alias) {
    return $SymptomTypesTable(attachedDatabase, alias);
  }
}

class SymptomTypeRow extends DataClass implements Insertable<SymptomTypeRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String name;
  final bool isCustom;
  final bool isEnabled;
  final int sortOrder;
  const SymptomTypeRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.name,
    required this.isCustom,
    required this.isEnabled,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['name'] = Variable<String>(name);
    map['is_custom'] = Variable<bool>(isCustom);
    map['is_enabled'] = Variable<bool>(isEnabled);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  SymptomTypesCompanion toCompanion(bool nullToAbsent) {
    return SymptomTypesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      name: Value(name),
      isCustom: Value(isCustom),
      isEnabled: Value(isEnabled),
      sortOrder: Value(sortOrder),
    );
  }

  factory SymptomTypeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SymptomTypeRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      name: serializer.fromJson<String>(json['name']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'name': serializer.toJson<String>(name),
      'isCustom': serializer.toJson<bool>(isCustom),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  SymptomTypeRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? name,
    bool? isCustom,
    bool? isEnabled,
    int? sortOrder,
  }) => SymptomTypeRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    name: name ?? this.name,
    isCustom: isCustom ?? this.isCustom,
    isEnabled: isEnabled ?? this.isEnabled,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  SymptomTypeRow copyWithCompanion(SymptomTypesCompanion data) {
    return SymptomTypeRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      name: data.name.present ? data.name.value : this.name,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SymptomTypeRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('isCustom: $isCustom, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    name,
    isCustom,
    isEnabled,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SymptomTypeRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.name == this.name &&
          other.isCustom == this.isCustom &&
          other.isEnabled == this.isEnabled &&
          other.sortOrder == this.sortOrder);
}

class SymptomTypesCompanion extends UpdateCompanion<SymptomTypeRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> name;
  final Value<bool> isCustom;
  final Value<bool> isEnabled;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const SymptomTypesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.name = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SymptomTypesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String name,
    required bool isCustom,
    this.isEnabled = const Value.absent(),
    required int sortOrder,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       name = Value(name),
       isCustom = Value(isCustom),
       sortOrder = Value(sortOrder);
  static Insertable<SymptomTypeRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? name,
    Expression<bool>? isCustom,
    Expression<bool>? isEnabled,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (name != null) 'name': name,
      if (isCustom != null) 'is_custom': isCustom,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SymptomTypesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? name,
    Value<bool>? isCustom,
    Value<bool>? isEnabled,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return SymptomTypesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      name: name ?? this.name,
      isCustom: isCustom ?? this.isCustom,
      isEnabled: isEnabled ?? this.isEnabled,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SymptomTypesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('name: $name, ')
          ..write('isCustom: $isCustom, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SymptomEntriesTable extends SymptomEntries
    with TableInfo<$SymptomEntriesTable, SymptomEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SymptomEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _typeIdMeta = const VerificationMeta('typeId');
  @override
  late final GeneratedColumn<String> typeId = GeneratedColumn<String>(
    'type_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeNameMeta = const VerificationMeta(
    'typeName',
  );
  @override
  late final GeneratedColumn<String> typeName = GeneratedColumn<String>(
    'type_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _intensityMeta = const VerificationMeta(
    'intensity',
  );
  @override
  late final GeneratedColumn<int> intensity = GeneratedColumn<int>(
    'intensity',
    aliasedName,
    false,
    check: () => ComparableExpr(intensity).isBetweenValues(0, 10),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMinutesMeta = const VerificationMeta(
    'durationMinutes',
  );
  @override
  late final GeneratedColumn<int> durationMinutes = GeneratedColumn<int>(
    'duration_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _medicationMeta = const VerificationMeta(
    'medication',
  );
  @override
  late final GeneratedColumn<String> medication = GeneratedColumn<String>(
    'medication',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _reliefAfterMedicationMeta =
      const VerificationMeta('reliefAfterMedication');
  @override
  late final GeneratedColumn<String> reliefAfterMedication =
      GeneratedColumn<String>(
        'relief_after_medication',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _stressMeta = const VerificationMeta('stress');
  @override
  late final GeneratedColumn<int> stress = GeneratedColumn<int>(
    'stress',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sleepQualityMeta = const VerificationMeta(
    'sleepQuality',
  );
  @override
  late final GeneratedColumn<int> sleepQuality = GeneratedColumn<int>(
    'sleep_quality',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activityMeta = const VerificationMeta(
    'activity',
  );
  @override
  late final GeneratedColumn<String> activity = GeneratedColumn<String>(
    'activity',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<String> position = GeneratedColumn<String>(
    'position',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastMealAtMeta = const VerificationMeta(
    'lastMealAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastMealAt = GeneratedColumn<DateTime>(
    'last_meal_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bedtimeAtMeta = const VerificationMeta(
    'bedtimeAt',
  );
  @override
  late final GeneratedColumn<DateTime> bedtimeAt = GeneratedColumn<DateTime>(
    'bedtime_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sleepHoursMeta = const VerificationMeta(
    'sleepHours',
  );
  @override
  late final GeneratedColumn<double> sleepHours = GeneratedColumn<double>(
    'sleep_hours',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDemoMeta = const VerificationMeta('isDemo');
  @override
  late final GeneratedColumn<bool> isDemo = GeneratedColumn<bool>(
    'is_demo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_demo" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    typeId,
    typeName,
    intensity,
    startedAt,
    durationMinutes,
    notes,
    medication,
    reliefAfterMedication,
    stress,
    sleepQuality,
    activity,
    position,
    lastMealAt,
    bedtimeAt,
    sleepHours,
    isDemo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'symptom_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<SymptomEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('type_id')) {
      context.handle(
        _typeIdMeta,
        typeId.isAcceptableOrUnknown(data['type_id']!, _typeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_typeIdMeta);
    }
    if (data.containsKey('type_name')) {
      context.handle(
        _typeNameMeta,
        typeName.isAcceptableOrUnknown(data['type_name']!, _typeNameMeta),
      );
    } else if (isInserting) {
      context.missing(_typeNameMeta);
    }
    if (data.containsKey('intensity')) {
      context.handle(
        _intensityMeta,
        intensity.isAcceptableOrUnknown(data['intensity']!, _intensityMeta),
      );
    } else if (isInserting) {
      context.missing(_intensityMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('duration_minutes')) {
      context.handle(
        _durationMinutesMeta,
        durationMinutes.isAcceptableOrUnknown(
          data['duration_minutes']!,
          _durationMinutesMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('medication')) {
      context.handle(
        _medicationMeta,
        medication.isAcceptableOrUnknown(data['medication']!, _medicationMeta),
      );
    }
    if (data.containsKey('relief_after_medication')) {
      context.handle(
        _reliefAfterMedicationMeta,
        reliefAfterMedication.isAcceptableOrUnknown(
          data['relief_after_medication']!,
          _reliefAfterMedicationMeta,
        ),
      );
    }
    if (data.containsKey('stress')) {
      context.handle(
        _stressMeta,
        stress.isAcceptableOrUnknown(data['stress']!, _stressMeta),
      );
    }
    if (data.containsKey('sleep_quality')) {
      context.handle(
        _sleepQualityMeta,
        sleepQuality.isAcceptableOrUnknown(
          data['sleep_quality']!,
          _sleepQualityMeta,
        ),
      );
    }
    if (data.containsKey('activity')) {
      context.handle(
        _activityMeta,
        activity.isAcceptableOrUnknown(data['activity']!, _activityMeta),
      );
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('last_meal_at')) {
      context.handle(
        _lastMealAtMeta,
        lastMealAt.isAcceptableOrUnknown(
          data['last_meal_at']!,
          _lastMealAtMeta,
        ),
      );
    }
    if (data.containsKey('bedtime_at')) {
      context.handle(
        _bedtimeAtMeta,
        bedtimeAt.isAcceptableOrUnknown(data['bedtime_at']!, _bedtimeAtMeta),
      );
    }
    if (data.containsKey('sleep_hours')) {
      context.handle(
        _sleepHoursMeta,
        sleepHours.isAcceptableOrUnknown(data['sleep_hours']!, _sleepHoursMeta),
      );
    }
    if (data.containsKey('is_demo')) {
      context.handle(
        _isDemoMeta,
        isDemo.isAcceptableOrUnknown(data['is_demo']!, _isDemoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SymptomEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SymptomEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      typeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_id'],
      )!,
      typeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type_name'],
      )!,
      intensity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}intensity'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      durationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_minutes'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      medication: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication'],
      )!,
      reliefAfterMedication: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relief_after_medication'],
      ),
      stress: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stress'],
      ),
      sleepQuality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleep_quality'],
      ),
      activity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activity'],
      ),
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}position'],
      ),
      lastMealAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_meal_at'],
      ),
      bedtimeAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}bedtime_at'],
      ),
      sleepHours: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sleep_hours'],
      ),
      isDemo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_demo'],
      )!,
    );
  }

  @override
  $SymptomEntriesTable createAlias(String alias) {
    return $SymptomEntriesTable(attachedDatabase, alias);
  }
}

class SymptomEntryRow extends DataClass implements Insertable<SymptomEntryRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String typeId;
  final String typeName;
  final int intensity;
  final DateTime startedAt;
  final int? durationMinutes;
  final String notes;
  final String medication;
  final String? reliefAfterMedication;
  final int? stress;
  final int? sleepQuality;
  final String? activity;
  final String? position;
  final DateTime? lastMealAt;
  final DateTime? bedtimeAt;
  final double? sleepHours;
  final bool isDemo;
  const SymptomEntryRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.typeId,
    required this.typeName,
    required this.intensity,
    required this.startedAt,
    this.durationMinutes,
    required this.notes,
    required this.medication,
    this.reliefAfterMedication,
    this.stress,
    this.sleepQuality,
    this.activity,
    this.position,
    this.lastMealAt,
    this.bedtimeAt,
    this.sleepHours,
    required this.isDemo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['type_id'] = Variable<String>(typeId);
    map['type_name'] = Variable<String>(typeName);
    map['intensity'] = Variable<int>(intensity);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || durationMinutes != null) {
      map['duration_minutes'] = Variable<int>(durationMinutes);
    }
    map['notes'] = Variable<String>(notes);
    map['medication'] = Variable<String>(medication);
    if (!nullToAbsent || reliefAfterMedication != null) {
      map['relief_after_medication'] = Variable<String>(reliefAfterMedication);
    }
    if (!nullToAbsent || stress != null) {
      map['stress'] = Variable<int>(stress);
    }
    if (!nullToAbsent || sleepQuality != null) {
      map['sleep_quality'] = Variable<int>(sleepQuality);
    }
    if (!nullToAbsent || activity != null) {
      map['activity'] = Variable<String>(activity);
    }
    if (!nullToAbsent || position != null) {
      map['position'] = Variable<String>(position);
    }
    if (!nullToAbsent || lastMealAt != null) {
      map['last_meal_at'] = Variable<DateTime>(lastMealAt);
    }
    if (!nullToAbsent || bedtimeAt != null) {
      map['bedtime_at'] = Variable<DateTime>(bedtimeAt);
    }
    if (!nullToAbsent || sleepHours != null) {
      map['sleep_hours'] = Variable<double>(sleepHours);
    }
    map['is_demo'] = Variable<bool>(isDemo);
    return map;
  }

  SymptomEntriesCompanion toCompanion(bool nullToAbsent) {
    return SymptomEntriesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      typeId: Value(typeId),
      typeName: Value(typeName),
      intensity: Value(intensity),
      startedAt: Value(startedAt),
      durationMinutes: durationMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMinutes),
      notes: Value(notes),
      medication: Value(medication),
      reliefAfterMedication: reliefAfterMedication == null && nullToAbsent
          ? const Value.absent()
          : Value(reliefAfterMedication),
      stress: stress == null && nullToAbsent
          ? const Value.absent()
          : Value(stress),
      sleepQuality: sleepQuality == null && nullToAbsent
          ? const Value.absent()
          : Value(sleepQuality),
      activity: activity == null && nullToAbsent
          ? const Value.absent()
          : Value(activity),
      position: position == null && nullToAbsent
          ? const Value.absent()
          : Value(position),
      lastMealAt: lastMealAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastMealAt),
      bedtimeAt: bedtimeAt == null && nullToAbsent
          ? const Value.absent()
          : Value(bedtimeAt),
      sleepHours: sleepHours == null && nullToAbsent
          ? const Value.absent()
          : Value(sleepHours),
      isDemo: Value(isDemo),
    );
  }

  factory SymptomEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SymptomEntryRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      typeId: serializer.fromJson<String>(json['typeId']),
      typeName: serializer.fromJson<String>(json['typeName']),
      intensity: serializer.fromJson<int>(json['intensity']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      durationMinutes: serializer.fromJson<int?>(json['durationMinutes']),
      notes: serializer.fromJson<String>(json['notes']),
      medication: serializer.fromJson<String>(json['medication']),
      reliefAfterMedication: serializer.fromJson<String?>(
        json['reliefAfterMedication'],
      ),
      stress: serializer.fromJson<int?>(json['stress']),
      sleepQuality: serializer.fromJson<int?>(json['sleepQuality']),
      activity: serializer.fromJson<String?>(json['activity']),
      position: serializer.fromJson<String?>(json['position']),
      lastMealAt: serializer.fromJson<DateTime?>(json['lastMealAt']),
      bedtimeAt: serializer.fromJson<DateTime?>(json['bedtimeAt']),
      sleepHours: serializer.fromJson<double?>(json['sleepHours']),
      isDemo: serializer.fromJson<bool>(json['isDemo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'typeId': serializer.toJson<String>(typeId),
      'typeName': serializer.toJson<String>(typeName),
      'intensity': serializer.toJson<int>(intensity),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'durationMinutes': serializer.toJson<int?>(durationMinutes),
      'notes': serializer.toJson<String>(notes),
      'medication': serializer.toJson<String>(medication),
      'reliefAfterMedication': serializer.toJson<String?>(
        reliefAfterMedication,
      ),
      'stress': serializer.toJson<int?>(stress),
      'sleepQuality': serializer.toJson<int?>(sleepQuality),
      'activity': serializer.toJson<String?>(activity),
      'position': serializer.toJson<String?>(position),
      'lastMealAt': serializer.toJson<DateTime?>(lastMealAt),
      'bedtimeAt': serializer.toJson<DateTime?>(bedtimeAt),
      'sleepHours': serializer.toJson<double?>(sleepHours),
      'isDemo': serializer.toJson<bool>(isDemo),
    };
  }

  SymptomEntryRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? typeId,
    String? typeName,
    int? intensity,
    DateTime? startedAt,
    Value<int?> durationMinutes = const Value.absent(),
    String? notes,
    String? medication,
    Value<String?> reliefAfterMedication = const Value.absent(),
    Value<int?> stress = const Value.absent(),
    Value<int?> sleepQuality = const Value.absent(),
    Value<String?> activity = const Value.absent(),
    Value<String?> position = const Value.absent(),
    Value<DateTime?> lastMealAt = const Value.absent(),
    Value<DateTime?> bedtimeAt = const Value.absent(),
    Value<double?> sleepHours = const Value.absent(),
    bool? isDemo,
  }) => SymptomEntryRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    typeId: typeId ?? this.typeId,
    typeName: typeName ?? this.typeName,
    intensity: intensity ?? this.intensity,
    startedAt: startedAt ?? this.startedAt,
    durationMinutes: durationMinutes.present
        ? durationMinutes.value
        : this.durationMinutes,
    notes: notes ?? this.notes,
    medication: medication ?? this.medication,
    reliefAfterMedication: reliefAfterMedication.present
        ? reliefAfterMedication.value
        : this.reliefAfterMedication,
    stress: stress.present ? stress.value : this.stress,
    sleepQuality: sleepQuality.present ? sleepQuality.value : this.sleepQuality,
    activity: activity.present ? activity.value : this.activity,
    position: position.present ? position.value : this.position,
    lastMealAt: lastMealAt.present ? lastMealAt.value : this.lastMealAt,
    bedtimeAt: bedtimeAt.present ? bedtimeAt.value : this.bedtimeAt,
    sleepHours: sleepHours.present ? sleepHours.value : this.sleepHours,
    isDemo: isDemo ?? this.isDemo,
  );
  SymptomEntryRow copyWithCompanion(SymptomEntriesCompanion data) {
    return SymptomEntryRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      typeId: data.typeId.present ? data.typeId.value : this.typeId,
      typeName: data.typeName.present ? data.typeName.value : this.typeName,
      intensity: data.intensity.present ? data.intensity.value : this.intensity,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      durationMinutes: data.durationMinutes.present
          ? data.durationMinutes.value
          : this.durationMinutes,
      notes: data.notes.present ? data.notes.value : this.notes,
      medication: data.medication.present
          ? data.medication.value
          : this.medication,
      reliefAfterMedication: data.reliefAfterMedication.present
          ? data.reliefAfterMedication.value
          : this.reliefAfterMedication,
      stress: data.stress.present ? data.stress.value : this.stress,
      sleepQuality: data.sleepQuality.present
          ? data.sleepQuality.value
          : this.sleepQuality,
      activity: data.activity.present ? data.activity.value : this.activity,
      position: data.position.present ? data.position.value : this.position,
      lastMealAt: data.lastMealAt.present
          ? data.lastMealAt.value
          : this.lastMealAt,
      bedtimeAt: data.bedtimeAt.present ? data.bedtimeAt.value : this.bedtimeAt,
      sleepHours: data.sleepHours.present
          ? data.sleepHours.value
          : this.sleepHours,
      isDemo: data.isDemo.present ? data.isDemo.value : this.isDemo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SymptomEntryRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('typeId: $typeId, ')
          ..write('typeName: $typeName, ')
          ..write('intensity: $intensity, ')
          ..write('startedAt: $startedAt, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('notes: $notes, ')
          ..write('medication: $medication, ')
          ..write('reliefAfterMedication: $reliefAfterMedication, ')
          ..write('stress: $stress, ')
          ..write('sleepQuality: $sleepQuality, ')
          ..write('activity: $activity, ')
          ..write('position: $position, ')
          ..write('lastMealAt: $lastMealAt, ')
          ..write('bedtimeAt: $bedtimeAt, ')
          ..write('sleepHours: $sleepHours, ')
          ..write('isDemo: $isDemo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    typeId,
    typeName,
    intensity,
    startedAt,
    durationMinutes,
    notes,
    medication,
    reliefAfterMedication,
    stress,
    sleepQuality,
    activity,
    position,
    lastMealAt,
    bedtimeAt,
    sleepHours,
    isDemo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SymptomEntryRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.typeId == this.typeId &&
          other.typeName == this.typeName &&
          other.intensity == this.intensity &&
          other.startedAt == this.startedAt &&
          other.durationMinutes == this.durationMinutes &&
          other.notes == this.notes &&
          other.medication == this.medication &&
          other.reliefAfterMedication == this.reliefAfterMedication &&
          other.stress == this.stress &&
          other.sleepQuality == this.sleepQuality &&
          other.activity == this.activity &&
          other.position == this.position &&
          other.lastMealAt == this.lastMealAt &&
          other.bedtimeAt == this.bedtimeAt &&
          other.sleepHours == this.sleepHours &&
          other.isDemo == this.isDemo);
}

class SymptomEntriesCompanion extends UpdateCompanion<SymptomEntryRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> typeId;
  final Value<String> typeName;
  final Value<int> intensity;
  final Value<DateTime> startedAt;
  final Value<int?> durationMinutes;
  final Value<String> notes;
  final Value<String> medication;
  final Value<String?> reliefAfterMedication;
  final Value<int?> stress;
  final Value<int?> sleepQuality;
  final Value<String?> activity;
  final Value<String?> position;
  final Value<DateTime?> lastMealAt;
  final Value<DateTime?> bedtimeAt;
  final Value<double?> sleepHours;
  final Value<bool> isDemo;
  final Value<int> rowid;
  const SymptomEntriesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.typeId = const Value.absent(),
    this.typeName = const Value.absent(),
    this.intensity = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.durationMinutes = const Value.absent(),
    this.notes = const Value.absent(),
    this.medication = const Value.absent(),
    this.reliefAfterMedication = const Value.absent(),
    this.stress = const Value.absent(),
    this.sleepQuality = const Value.absent(),
    this.activity = const Value.absent(),
    this.position = const Value.absent(),
    this.lastMealAt = const Value.absent(),
    this.bedtimeAt = const Value.absent(),
    this.sleepHours = const Value.absent(),
    this.isDemo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SymptomEntriesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String typeId,
    required String typeName,
    required int intensity,
    required DateTime startedAt,
    this.durationMinutes = const Value.absent(),
    this.notes = const Value.absent(),
    this.medication = const Value.absent(),
    this.reliefAfterMedication = const Value.absent(),
    this.stress = const Value.absent(),
    this.sleepQuality = const Value.absent(),
    this.activity = const Value.absent(),
    this.position = const Value.absent(),
    this.lastMealAt = const Value.absent(),
    this.bedtimeAt = const Value.absent(),
    this.sleepHours = const Value.absent(),
    this.isDemo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       typeId = Value(typeId),
       typeName = Value(typeName),
       intensity = Value(intensity),
       startedAt = Value(startedAt);
  static Insertable<SymptomEntryRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? typeId,
    Expression<String>? typeName,
    Expression<int>? intensity,
    Expression<DateTime>? startedAt,
    Expression<int>? durationMinutes,
    Expression<String>? notes,
    Expression<String>? medication,
    Expression<String>? reliefAfterMedication,
    Expression<int>? stress,
    Expression<int>? sleepQuality,
    Expression<String>? activity,
    Expression<String>? position,
    Expression<DateTime>? lastMealAt,
    Expression<DateTime>? bedtimeAt,
    Expression<double>? sleepHours,
    Expression<bool>? isDemo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (typeId != null) 'type_id': typeId,
      if (typeName != null) 'type_name': typeName,
      if (intensity != null) 'intensity': intensity,
      if (startedAt != null) 'started_at': startedAt,
      if (durationMinutes != null) 'duration_minutes': durationMinutes,
      if (notes != null) 'notes': notes,
      if (medication != null) 'medication': medication,
      if (reliefAfterMedication != null)
        'relief_after_medication': reliefAfterMedication,
      if (stress != null) 'stress': stress,
      if (sleepQuality != null) 'sleep_quality': sleepQuality,
      if (activity != null) 'activity': activity,
      if (position != null) 'position': position,
      if (lastMealAt != null) 'last_meal_at': lastMealAt,
      if (bedtimeAt != null) 'bedtime_at': bedtimeAt,
      if (sleepHours != null) 'sleep_hours': sleepHours,
      if (isDemo != null) 'is_demo': isDemo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SymptomEntriesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? typeId,
    Value<String>? typeName,
    Value<int>? intensity,
    Value<DateTime>? startedAt,
    Value<int?>? durationMinutes,
    Value<String>? notes,
    Value<String>? medication,
    Value<String?>? reliefAfterMedication,
    Value<int?>? stress,
    Value<int?>? sleepQuality,
    Value<String?>? activity,
    Value<String?>? position,
    Value<DateTime?>? lastMealAt,
    Value<DateTime?>? bedtimeAt,
    Value<double?>? sleepHours,
    Value<bool>? isDemo,
    Value<int>? rowid,
  }) {
    return SymptomEntriesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      typeId: typeId ?? this.typeId,
      typeName: typeName ?? this.typeName,
      intensity: intensity ?? this.intensity,
      startedAt: startedAt ?? this.startedAt,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      notes: notes ?? this.notes,
      medication: medication ?? this.medication,
      reliefAfterMedication:
          reliefAfterMedication ?? this.reliefAfterMedication,
      stress: stress ?? this.stress,
      sleepQuality: sleepQuality ?? this.sleepQuality,
      activity: activity ?? this.activity,
      position: position ?? this.position,
      lastMealAt: lastMealAt ?? this.lastMealAt,
      bedtimeAt: bedtimeAt ?? this.bedtimeAt,
      sleepHours: sleepHours ?? this.sleepHours,
      isDemo: isDemo ?? this.isDemo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (typeId.present) {
      map['type_id'] = Variable<String>(typeId.value);
    }
    if (typeName.present) {
      map['type_name'] = Variable<String>(typeName.value);
    }
    if (intensity.present) {
      map['intensity'] = Variable<int>(intensity.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (durationMinutes.present) {
      map['duration_minutes'] = Variable<int>(durationMinutes.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (medication.present) {
      map['medication'] = Variable<String>(medication.value);
    }
    if (reliefAfterMedication.present) {
      map['relief_after_medication'] = Variable<String>(
        reliefAfterMedication.value,
      );
    }
    if (stress.present) {
      map['stress'] = Variable<int>(stress.value);
    }
    if (sleepQuality.present) {
      map['sleep_quality'] = Variable<int>(sleepQuality.value);
    }
    if (activity.present) {
      map['activity'] = Variable<String>(activity.value);
    }
    if (position.present) {
      map['position'] = Variable<String>(position.value);
    }
    if (lastMealAt.present) {
      map['last_meal_at'] = Variable<DateTime>(lastMealAt.value);
    }
    if (bedtimeAt.present) {
      map['bedtime_at'] = Variable<DateTime>(bedtimeAt.value);
    }
    if (sleepHours.present) {
      map['sleep_hours'] = Variable<double>(sleepHours.value);
    }
    if (isDemo.present) {
      map['is_demo'] = Variable<bool>(isDemo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SymptomEntriesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('typeId: $typeId, ')
          ..write('typeName: $typeName, ')
          ..write('intensity: $intensity, ')
          ..write('startedAt: $startedAt, ')
          ..write('durationMinutes: $durationMinutes, ')
          ..write('notes: $notes, ')
          ..write('medication: $medication, ')
          ..write('reliefAfterMedication: $reliefAfterMedication, ')
          ..write('stress: $stress, ')
          ..write('sleepQuality: $sleepQuality, ')
          ..write('activity: $activity, ')
          ..write('position: $position, ')
          ..write('lastMealAt: $lastMealAt, ')
          ..write('bedtimeAt: $bedtimeAt, ')
          ..write('sleepHours: $sleepHours, ')
          ..write('isDemo: $isDemo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecipesTable extends Recipes with TableInfo<$RecipesTable, RecipeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<String> steps = GeneratedColumn<String>(
    'steps',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _preparationMinutesMeta =
      const VerificationMeta('preparationMinutes');
  @override
  late final GeneratedColumn<int> preparationMinutes = GeneratedColumn<int>(
    'preparation_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _preparationMethodMeta = const VerificationMeta(
    'preparationMethod',
  );
  @override
  late final GeneratedColumn<String> preparationMethod =
      GeneratedColumn<String>(
        'preparation_method',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _servingsMeta = const VerificationMeta(
    'servings',
  );
  @override
  late final GeneratedColumn<int> servings = GeneratedColumn<int>(
    'servings',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorMeta = const VerificationMeta('author');
  @override
  late final GeneratedColumn<String> author = GeneratedColumn<String>(
    'author',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<double> rating = GeneratedColumn<double>(
    'rating',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _likesCountMeta = const VerificationMeta(
    'likesCount',
  );
  @override
  late final GeneratedColumn<int> likesCount = GeneratedColumn<int>(
    'likes_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
    'is_custom',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_custom" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    title,
    description,
    imagePath,
    steps,
    preparationMinutes,
    preparationMethod,
    servings,
    category,
    author,
    rating,
    likesCount,
    isCustom,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipes';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecipeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    if (data.containsKey('steps')) {
      context.handle(
        _stepsMeta,
        steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta),
      );
    }
    if (data.containsKey('preparation_minutes')) {
      context.handle(
        _preparationMinutesMeta,
        preparationMinutes.isAcceptableOrUnknown(
          data['preparation_minutes']!,
          _preparationMinutesMeta,
        ),
      );
    }
    if (data.containsKey('preparation_method')) {
      context.handle(
        _preparationMethodMeta,
        preparationMethod.isAcceptableOrUnknown(
          data['preparation_method']!,
          _preparationMethodMeta,
        ),
      );
    }
    if (data.containsKey('servings')) {
      context.handle(
        _servingsMeta,
        servings.isAcceptableOrUnknown(data['servings']!, _servingsMeta),
      );
    } else if (isInserting) {
      context.missing(_servingsMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('author')) {
      context.handle(
        _authorMeta,
        author.isAcceptableOrUnknown(data['author']!, _authorMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('likes_count')) {
      context.handle(
        _likesCountMeta,
        likesCount.isAcceptableOrUnknown(data['likes_count']!, _likesCountMeta),
      );
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
      );
    } else if (isInserting) {
      context.missing(_isCustomMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecipeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
      steps: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}steps'],
      )!,
      preparationMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}preparation_minutes'],
      ),
      preparationMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preparation_method'],
      ),
      servings: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}servings'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      author: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author'],
      )!,
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating'],
      ),
      likesCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}likes_count'],
      )!,
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_custom'],
      )!,
    );
  }

  @override
  $RecipesTable createAlias(String alias) {
    return $RecipesTable(attachedDatabase, alias);
  }
}

class RecipeRow extends DataClass implements Insertable<RecipeRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String title;
  final String description;
  final String? imagePath;
  final String steps;
  final int? preparationMinutes;
  final String? preparationMethod;
  final int servings;
  final String category;
  final String author;
  final double? rating;
  final int likesCount;
  final bool isCustom;
  const RecipeRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.title,
    required this.description,
    this.imagePath,
    required this.steps,
    this.preparationMinutes,
    this.preparationMethod,
    required this.servings,
    required this.category,
    required this.author,
    this.rating,
    required this.likesCount,
    required this.isCustom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    map['steps'] = Variable<String>(steps);
    if (!nullToAbsent || preparationMinutes != null) {
      map['preparation_minutes'] = Variable<int>(preparationMinutes);
    }
    if (!nullToAbsent || preparationMethod != null) {
      map['preparation_method'] = Variable<String>(preparationMethod);
    }
    map['servings'] = Variable<int>(servings);
    map['category'] = Variable<String>(category);
    map['author'] = Variable<String>(author);
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<double>(rating);
    }
    map['likes_count'] = Variable<int>(likesCount);
    map['is_custom'] = Variable<bool>(isCustom);
    return map;
  }

  RecipesCompanion toCompanion(bool nullToAbsent) {
    return RecipesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      title: Value(title),
      description: Value(description),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      steps: Value(steps),
      preparationMinutes: preparationMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(preparationMinutes),
      preparationMethod: preparationMethod == null && nullToAbsent
          ? const Value.absent()
          : Value(preparationMethod),
      servings: Value(servings),
      category: Value(category),
      author: Value(author),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
      likesCount: Value(likesCount),
      isCustom: Value(isCustom),
    );
  }

  factory RecipeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      steps: serializer.fromJson<String>(json['steps']),
      preparationMinutes: serializer.fromJson<int?>(json['preparationMinutes']),
      preparationMethod: serializer.fromJson<String?>(
        json['preparationMethod'],
      ),
      servings: serializer.fromJson<int>(json['servings']),
      category: serializer.fromJson<String>(json['category']),
      author: serializer.fromJson<String>(json['author']),
      rating: serializer.fromJson<double?>(json['rating']),
      likesCount: serializer.fromJson<int>(json['likesCount']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'imagePath': serializer.toJson<String?>(imagePath),
      'steps': serializer.toJson<String>(steps),
      'preparationMinutes': serializer.toJson<int?>(preparationMinutes),
      'preparationMethod': serializer.toJson<String?>(preparationMethod),
      'servings': serializer.toJson<int>(servings),
      'category': serializer.toJson<String>(category),
      'author': serializer.toJson<String>(author),
      'rating': serializer.toJson<double?>(rating),
      'likesCount': serializer.toJson<int>(likesCount),
      'isCustom': serializer.toJson<bool>(isCustom),
    };
  }

  RecipeRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? title,
    String? description,
    Value<String?> imagePath = const Value.absent(),
    String? steps,
    Value<int?> preparationMinutes = const Value.absent(),
    Value<String?> preparationMethod = const Value.absent(),
    int? servings,
    String? category,
    String? author,
    Value<double?> rating = const Value.absent(),
    int? likesCount,
    bool? isCustom,
  }) => RecipeRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    title: title ?? this.title,
    description: description ?? this.description,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
    steps: steps ?? this.steps,
    preparationMinutes: preparationMinutes.present
        ? preparationMinutes.value
        : this.preparationMinutes,
    preparationMethod: preparationMethod.present
        ? preparationMethod.value
        : this.preparationMethod,
    servings: servings ?? this.servings,
    category: category ?? this.category,
    author: author ?? this.author,
    rating: rating.present ? rating.value : this.rating,
    likesCount: likesCount ?? this.likesCount,
    isCustom: isCustom ?? this.isCustom,
  );
  RecipeRow copyWithCompanion(RecipesCompanion data) {
    return RecipeRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      steps: data.steps.present ? data.steps.value : this.steps,
      preparationMinutes: data.preparationMinutes.present
          ? data.preparationMinutes.value
          : this.preparationMinutes,
      preparationMethod: data.preparationMethod.present
          ? data.preparationMethod.value
          : this.preparationMethod,
      servings: data.servings.present ? data.servings.value : this.servings,
      category: data.category.present ? data.category.value : this.category,
      author: data.author.present ? data.author.value : this.author,
      rating: data.rating.present ? data.rating.value : this.rating,
      likesCount: data.likesCount.present
          ? data.likesCount.value
          : this.likesCount,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('imagePath: $imagePath, ')
          ..write('steps: $steps, ')
          ..write('preparationMinutes: $preparationMinutes, ')
          ..write('preparationMethod: $preparationMethod, ')
          ..write('servings: $servings, ')
          ..write('category: $category, ')
          ..write('author: $author, ')
          ..write('rating: $rating, ')
          ..write('likesCount: $likesCount, ')
          ..write('isCustom: $isCustom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    title,
    description,
    imagePath,
    steps,
    preparationMinutes,
    preparationMethod,
    servings,
    category,
    author,
    rating,
    likesCount,
    isCustom,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.title == this.title &&
          other.description == this.description &&
          other.imagePath == this.imagePath &&
          other.steps == this.steps &&
          other.preparationMinutes == this.preparationMinutes &&
          other.preparationMethod == this.preparationMethod &&
          other.servings == this.servings &&
          other.category == this.category &&
          other.author == this.author &&
          other.rating == this.rating &&
          other.likesCount == this.likesCount &&
          other.isCustom == this.isCustom);
}

class RecipesCompanion extends UpdateCompanion<RecipeRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> title;
  final Value<String> description;
  final Value<String?> imagePath;
  final Value<String> steps;
  final Value<int?> preparationMinutes;
  final Value<String?> preparationMethod;
  final Value<int> servings;
  final Value<String> category;
  final Value<String> author;
  final Value<double?> rating;
  final Value<int> likesCount;
  final Value<bool> isCustom;
  final Value<int> rowid;
  const RecipesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.steps = const Value.absent(),
    this.preparationMinutes = const Value.absent(),
    this.preparationMethod = const Value.absent(),
    this.servings = const Value.absent(),
    this.category = const Value.absent(),
    this.author = const Value.absent(),
    this.rating = const Value.absent(),
    this.likesCount = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecipesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String title,
    this.description = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.steps = const Value.absent(),
    this.preparationMinutes = const Value.absent(),
    this.preparationMethod = const Value.absent(),
    required int servings,
    required String category,
    this.author = const Value.absent(),
    this.rating = const Value.absent(),
    this.likesCount = const Value.absent(),
    required bool isCustom,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       title = Value(title),
       servings = Value(servings),
       category = Value(category),
       isCustom = Value(isCustom);
  static Insertable<RecipeRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? imagePath,
    Expression<String>? steps,
    Expression<int>? preparationMinutes,
    Expression<String>? preparationMethod,
    Expression<int>? servings,
    Expression<String>? category,
    Expression<String>? author,
    Expression<double>? rating,
    Expression<int>? likesCount,
    Expression<bool>? isCustom,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (imagePath != null) 'image_path': imagePath,
      if (steps != null) 'steps': steps,
      if (preparationMinutes != null) 'preparation_minutes': preparationMinutes,
      if (preparationMethod != null) 'preparation_method': preparationMethod,
      if (servings != null) 'servings': servings,
      if (category != null) 'category': category,
      if (author != null) 'author': author,
      if (rating != null) 'rating': rating,
      if (likesCount != null) 'likes_count': likesCount,
      if (isCustom != null) 'is_custom': isCustom,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecipesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? title,
    Value<String>? description,
    Value<String?>? imagePath,
    Value<String>? steps,
    Value<int?>? preparationMinutes,
    Value<String?>? preparationMethod,
    Value<int>? servings,
    Value<String>? category,
    Value<String>? author,
    Value<double?>? rating,
    Value<int>? likesCount,
    Value<bool>? isCustom,
    Value<int>? rowid,
  }) {
    return RecipesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      title: title ?? this.title,
      description: description ?? this.description,
      imagePath: imagePath ?? this.imagePath,
      steps: steps ?? this.steps,
      preparationMinutes: preparationMinutes ?? this.preparationMinutes,
      preparationMethod: preparationMethod ?? this.preparationMethod,
      servings: servings ?? this.servings,
      category: category ?? this.category,
      author: author ?? this.author,
      rating: rating ?? this.rating,
      likesCount: likesCount ?? this.likesCount,
      isCustom: isCustom ?? this.isCustom,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (steps.present) {
      map['steps'] = Variable<String>(steps.value);
    }
    if (preparationMinutes.present) {
      map['preparation_minutes'] = Variable<int>(preparationMinutes.value);
    }
    if (preparationMethod.present) {
      map['preparation_method'] = Variable<String>(preparationMethod.value);
    }
    if (servings.present) {
      map['servings'] = Variable<int>(servings.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (author.present) {
      map['author'] = Variable<String>(author.value);
    }
    if (rating.present) {
      map['rating'] = Variable<double>(rating.value);
    }
    if (likesCount.present) {
      map['likes_count'] = Variable<int>(likesCount.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('imagePath: $imagePath, ')
          ..write('steps: $steps, ')
          ..write('preparationMinutes: $preparationMinutes, ')
          ..write('preparationMethod: $preparationMethod, ')
          ..write('servings: $servings, ')
          ..write('category: $category, ')
          ..write('author: $author, ')
          ..write('rating: $rating, ')
          ..write('likesCount: $likesCount, ')
          ..write('isCustom: $isCustom, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecipeIngredientsTable extends RecipeIngredients
    with TableInfo<$RecipeIngredientsTable, RecipeIngredientRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipeIngredientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<String> foodId = GeneratedColumn<String>(
    'food_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseAmountMeta = const VerificationMeta(
    'baseAmount',
  );
  @override
  late final GeneratedColumn<double> baseAmount = GeneratedColumn<double>(
    'base_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _traitsMeta = const VerificationMeta('traits');
  @override
  late final GeneratedColumn<String> traits = GeneratedColumn<String>(
    'traits',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _traitsKnownMeta = const VerificationMeta(
    'traitsKnown',
  );
  @override
  late final GeneratedColumn<bool> traitsKnown = GeneratedColumn<bool>(
    'traits_known',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("traits_known" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _allergensMeta = const VerificationMeta(
    'allergens',
  );
  @override
  late final GeneratedColumn<String> allergens = GeneratedColumn<String>(
    'allergens',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _isUncertainMeta = const VerificationMeta(
    'isUncertain',
  );
  @override
  late final GeneratedColumn<bool> isUncertain = GeneratedColumn<bool>(
    'is_uncertain',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_uncertain" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<double> kcal = GeneratedColumn<double>(
    'kcal',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proteinMeta = const VerificationMeta(
    'protein',
  );
  @override
  late final GeneratedColumn<double> protein = GeneratedColumn<double>(
    'protein',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _carbsMeta = const VerificationMeta('carbs');
  @override
  late final GeneratedColumn<double> carbs = GeneratedColumn<double>(
    'carbs',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sugarsMeta = const VerificationMeta('sugars');
  @override
  late final GeneratedColumn<double> sugars = GeneratedColumn<double>(
    'sugars',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fatMeta = const VerificationMeta('fat');
  @override
  late final GeneratedColumn<double> fat = GeneratedColumn<double>(
    'fat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _saturatedFatMeta = const VerificationMeta(
    'saturatedFat',
  );
  @override
  late final GeneratedColumn<double> saturatedFat = GeneratedColumn<double>(
    'saturated_fat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fiberMeta = const VerificationMeta('fiber');
  @override
  late final GeneratedColumn<double> fiber = GeneratedColumn<double>(
    'fiber',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _saltMeta = const VerificationMeta('salt');
  @override
  late final GeneratedColumn<double> salt = GeneratedColumn<double>(
    'salt',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _caffeineMeta = const VerificationMeta(
    'caffeine',
  );
  @override
  late final GeneratedColumn<double> caffeine = GeneratedColumn<double>(
    'caffeine',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
    'recipe_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES recipes (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    position,
    foodId,
    name,
    amount,
    unit,
    baseAmount,
    traits,
    traitsKnown,
    allergens,
    isUncertain,
    kcal,
    protein,
    carbs,
    sugars,
    fat,
    saturatedFat,
    fiber,
    salt,
    caffeine,
    recipeId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipe_ingredients';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecipeIngredientRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('base_amount')) {
      context.handle(
        _baseAmountMeta,
        baseAmount.isAcceptableOrUnknown(data['base_amount']!, _baseAmountMeta),
      );
    }
    if (data.containsKey('traits')) {
      context.handle(
        _traitsMeta,
        traits.isAcceptableOrUnknown(data['traits']!, _traitsMeta),
      );
    }
    if (data.containsKey('traits_known')) {
      context.handle(
        _traitsKnownMeta,
        traitsKnown.isAcceptableOrUnknown(
          data['traits_known']!,
          _traitsKnownMeta,
        ),
      );
    }
    if (data.containsKey('allergens')) {
      context.handle(
        _allergensMeta,
        allergens.isAcceptableOrUnknown(data['allergens']!, _allergensMeta),
      );
    }
    if (data.containsKey('is_uncertain')) {
      context.handle(
        _isUncertainMeta,
        isUncertain.isAcceptableOrUnknown(
          data['is_uncertain']!,
          _isUncertainMeta,
        ),
      );
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    }
    if (data.containsKey('protein')) {
      context.handle(
        _proteinMeta,
        protein.isAcceptableOrUnknown(data['protein']!, _proteinMeta),
      );
    }
    if (data.containsKey('carbs')) {
      context.handle(
        _carbsMeta,
        carbs.isAcceptableOrUnknown(data['carbs']!, _carbsMeta),
      );
    }
    if (data.containsKey('sugars')) {
      context.handle(
        _sugarsMeta,
        sugars.isAcceptableOrUnknown(data['sugars']!, _sugarsMeta),
      );
    }
    if (data.containsKey('fat')) {
      context.handle(
        _fatMeta,
        fat.isAcceptableOrUnknown(data['fat']!, _fatMeta),
      );
    }
    if (data.containsKey('saturated_fat')) {
      context.handle(
        _saturatedFatMeta,
        saturatedFat.isAcceptableOrUnknown(
          data['saturated_fat']!,
          _saturatedFatMeta,
        ),
      );
    }
    if (data.containsKey('fiber')) {
      context.handle(
        _fiberMeta,
        fiber.isAcceptableOrUnknown(data['fiber']!, _fiberMeta),
      );
    }
    if (data.containsKey('salt')) {
      context.handle(
        _saltMeta,
        salt.isAcceptableOrUnknown(data['salt']!, _saltMeta),
      );
    }
    if (data.containsKey('caffeine')) {
      context.handle(
        _caffeineMeta,
        caffeine.isAcceptableOrUnknown(data['caffeine']!, _caffeineMeta),
      );
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecipeIngredientRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeIngredientRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      ),
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      baseAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}base_amount'],
      ),
      traits: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}traits'],
      )!,
      traitsKnown: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}traits_known'],
      )!,
      allergens: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergens'],
      )!,
      isUncertain: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_uncertain'],
      )!,
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal'],
      ),
      protein: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein'],
      ),
      carbs: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs'],
      ),
      sugars: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sugars'],
      ),
      fat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat'],
      ),
      saturatedFat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}saturated_fat'],
      ),
      fiber: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fiber'],
      ),
      salt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}salt'],
      ),
      caffeine: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}caffeine'],
      ),
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      )!,
    );
  }

  @override
  $RecipeIngredientsTable createAlias(String alias) {
    return $RecipeIngredientsTable(attachedDatabase, alias);
  }
}

class RecipeIngredientRow extends DataClass
    implements Insertable<RecipeIngredientRow> {
  final String id;
  final int position;
  final String? foodId;
  final String name;
  final double? amount;
  final String unit;
  final double? baseAmount;
  final String traits;
  final bool traitsKnown;
  final String allergens;
  final bool isUncertain;
  final double? kcal;
  final double? protein;
  final double? carbs;
  final double? sugars;
  final double? fat;
  final double? saturatedFat;
  final double? fiber;
  final double? salt;
  final double? caffeine;
  final String recipeId;
  const RecipeIngredientRow({
    required this.id,
    required this.position,
    this.foodId,
    required this.name,
    this.amount,
    required this.unit,
    this.baseAmount,
    required this.traits,
    required this.traitsKnown,
    required this.allergens,
    required this.isUncertain,
    this.kcal,
    this.protein,
    this.carbs,
    this.sugars,
    this.fat,
    this.saturatedFat,
    this.fiber,
    this.salt,
    this.caffeine,
    required this.recipeId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['position'] = Variable<int>(position);
    if (!nullToAbsent || foodId != null) {
      map['food_id'] = Variable<String>(foodId);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<double>(amount);
    }
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || baseAmount != null) {
      map['base_amount'] = Variable<double>(baseAmount);
    }
    map['traits'] = Variable<String>(traits);
    map['traits_known'] = Variable<bool>(traitsKnown);
    map['allergens'] = Variable<String>(allergens);
    map['is_uncertain'] = Variable<bool>(isUncertain);
    if (!nullToAbsent || kcal != null) {
      map['kcal'] = Variable<double>(kcal);
    }
    if (!nullToAbsent || protein != null) {
      map['protein'] = Variable<double>(protein);
    }
    if (!nullToAbsent || carbs != null) {
      map['carbs'] = Variable<double>(carbs);
    }
    if (!nullToAbsent || sugars != null) {
      map['sugars'] = Variable<double>(sugars);
    }
    if (!nullToAbsent || fat != null) {
      map['fat'] = Variable<double>(fat);
    }
    if (!nullToAbsent || saturatedFat != null) {
      map['saturated_fat'] = Variable<double>(saturatedFat);
    }
    if (!nullToAbsent || fiber != null) {
      map['fiber'] = Variable<double>(fiber);
    }
    if (!nullToAbsent || salt != null) {
      map['salt'] = Variable<double>(salt);
    }
    if (!nullToAbsent || caffeine != null) {
      map['caffeine'] = Variable<double>(caffeine);
    }
    map['recipe_id'] = Variable<String>(recipeId);
    return map;
  }

  RecipeIngredientsCompanion toCompanion(bool nullToAbsent) {
    return RecipeIngredientsCompanion(
      id: Value(id),
      position: Value(position),
      foodId: foodId == null && nullToAbsent
          ? const Value.absent()
          : Value(foodId),
      name: Value(name),
      amount: amount == null && nullToAbsent
          ? const Value.absent()
          : Value(amount),
      unit: Value(unit),
      baseAmount: baseAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(baseAmount),
      traits: Value(traits),
      traitsKnown: Value(traitsKnown),
      allergens: Value(allergens),
      isUncertain: Value(isUncertain),
      kcal: kcal == null && nullToAbsent ? const Value.absent() : Value(kcal),
      protein: protein == null && nullToAbsent
          ? const Value.absent()
          : Value(protein),
      carbs: carbs == null && nullToAbsent
          ? const Value.absent()
          : Value(carbs),
      sugars: sugars == null && nullToAbsent
          ? const Value.absent()
          : Value(sugars),
      fat: fat == null && nullToAbsent ? const Value.absent() : Value(fat),
      saturatedFat: saturatedFat == null && nullToAbsent
          ? const Value.absent()
          : Value(saturatedFat),
      fiber: fiber == null && nullToAbsent
          ? const Value.absent()
          : Value(fiber),
      salt: salt == null && nullToAbsent ? const Value.absent() : Value(salt),
      caffeine: caffeine == null && nullToAbsent
          ? const Value.absent()
          : Value(caffeine),
      recipeId: Value(recipeId),
    );
  }

  factory RecipeIngredientRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeIngredientRow(
      id: serializer.fromJson<String>(json['id']),
      position: serializer.fromJson<int>(json['position']),
      foodId: serializer.fromJson<String?>(json['foodId']),
      name: serializer.fromJson<String>(json['name']),
      amount: serializer.fromJson<double?>(json['amount']),
      unit: serializer.fromJson<String>(json['unit']),
      baseAmount: serializer.fromJson<double?>(json['baseAmount']),
      traits: serializer.fromJson<String>(json['traits']),
      traitsKnown: serializer.fromJson<bool>(json['traitsKnown']),
      allergens: serializer.fromJson<String>(json['allergens']),
      isUncertain: serializer.fromJson<bool>(json['isUncertain']),
      kcal: serializer.fromJson<double?>(json['kcal']),
      protein: serializer.fromJson<double?>(json['protein']),
      carbs: serializer.fromJson<double?>(json['carbs']),
      sugars: serializer.fromJson<double?>(json['sugars']),
      fat: serializer.fromJson<double?>(json['fat']),
      saturatedFat: serializer.fromJson<double?>(json['saturatedFat']),
      fiber: serializer.fromJson<double?>(json['fiber']),
      salt: serializer.fromJson<double?>(json['salt']),
      caffeine: serializer.fromJson<double?>(json['caffeine']),
      recipeId: serializer.fromJson<String>(json['recipeId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'position': serializer.toJson<int>(position),
      'foodId': serializer.toJson<String?>(foodId),
      'name': serializer.toJson<String>(name),
      'amount': serializer.toJson<double?>(amount),
      'unit': serializer.toJson<String>(unit),
      'baseAmount': serializer.toJson<double?>(baseAmount),
      'traits': serializer.toJson<String>(traits),
      'traitsKnown': serializer.toJson<bool>(traitsKnown),
      'allergens': serializer.toJson<String>(allergens),
      'isUncertain': serializer.toJson<bool>(isUncertain),
      'kcal': serializer.toJson<double?>(kcal),
      'protein': serializer.toJson<double?>(protein),
      'carbs': serializer.toJson<double?>(carbs),
      'sugars': serializer.toJson<double?>(sugars),
      'fat': serializer.toJson<double?>(fat),
      'saturatedFat': serializer.toJson<double?>(saturatedFat),
      'fiber': serializer.toJson<double?>(fiber),
      'salt': serializer.toJson<double?>(salt),
      'caffeine': serializer.toJson<double?>(caffeine),
      'recipeId': serializer.toJson<String>(recipeId),
    };
  }

  RecipeIngredientRow copyWith({
    String? id,
    int? position,
    Value<String?> foodId = const Value.absent(),
    String? name,
    Value<double?> amount = const Value.absent(),
    String? unit,
    Value<double?> baseAmount = const Value.absent(),
    String? traits,
    bool? traitsKnown,
    String? allergens,
    bool? isUncertain,
    Value<double?> kcal = const Value.absent(),
    Value<double?> protein = const Value.absent(),
    Value<double?> carbs = const Value.absent(),
    Value<double?> sugars = const Value.absent(),
    Value<double?> fat = const Value.absent(),
    Value<double?> saturatedFat = const Value.absent(),
    Value<double?> fiber = const Value.absent(),
    Value<double?> salt = const Value.absent(),
    Value<double?> caffeine = const Value.absent(),
    String? recipeId,
  }) => RecipeIngredientRow(
    id: id ?? this.id,
    position: position ?? this.position,
    foodId: foodId.present ? foodId.value : this.foodId,
    name: name ?? this.name,
    amount: amount.present ? amount.value : this.amount,
    unit: unit ?? this.unit,
    baseAmount: baseAmount.present ? baseAmount.value : this.baseAmount,
    traits: traits ?? this.traits,
    traitsKnown: traitsKnown ?? this.traitsKnown,
    allergens: allergens ?? this.allergens,
    isUncertain: isUncertain ?? this.isUncertain,
    kcal: kcal.present ? kcal.value : this.kcal,
    protein: protein.present ? protein.value : this.protein,
    carbs: carbs.present ? carbs.value : this.carbs,
    sugars: sugars.present ? sugars.value : this.sugars,
    fat: fat.present ? fat.value : this.fat,
    saturatedFat: saturatedFat.present ? saturatedFat.value : this.saturatedFat,
    fiber: fiber.present ? fiber.value : this.fiber,
    salt: salt.present ? salt.value : this.salt,
    caffeine: caffeine.present ? caffeine.value : this.caffeine,
    recipeId: recipeId ?? this.recipeId,
  );
  RecipeIngredientRow copyWithCompanion(RecipeIngredientsCompanion data) {
    return RecipeIngredientRow(
      id: data.id.present ? data.id.value : this.id,
      position: data.position.present ? data.position.value : this.position,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      name: data.name.present ? data.name.value : this.name,
      amount: data.amount.present ? data.amount.value : this.amount,
      unit: data.unit.present ? data.unit.value : this.unit,
      baseAmount: data.baseAmount.present
          ? data.baseAmount.value
          : this.baseAmount,
      traits: data.traits.present ? data.traits.value : this.traits,
      traitsKnown: data.traitsKnown.present
          ? data.traitsKnown.value
          : this.traitsKnown,
      allergens: data.allergens.present ? data.allergens.value : this.allergens,
      isUncertain: data.isUncertain.present
          ? data.isUncertain.value
          : this.isUncertain,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      protein: data.protein.present ? data.protein.value : this.protein,
      carbs: data.carbs.present ? data.carbs.value : this.carbs,
      sugars: data.sugars.present ? data.sugars.value : this.sugars,
      fat: data.fat.present ? data.fat.value : this.fat,
      saturatedFat: data.saturatedFat.present
          ? data.saturatedFat.value
          : this.saturatedFat,
      fiber: data.fiber.present ? data.fiber.value : this.fiber,
      salt: data.salt.present ? data.salt.value : this.salt,
      caffeine: data.caffeine.present ? data.caffeine.value : this.caffeine,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeIngredientRow(')
          ..write('id: $id, ')
          ..write('position: $position, ')
          ..write('foodId: $foodId, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('baseAmount: $baseAmount, ')
          ..write('traits: $traits, ')
          ..write('traitsKnown: $traitsKnown, ')
          ..write('allergens: $allergens, ')
          ..write('isUncertain: $isUncertain, ')
          ..write('kcal: $kcal, ')
          ..write('protein: $protein, ')
          ..write('carbs: $carbs, ')
          ..write('sugars: $sugars, ')
          ..write('fat: $fat, ')
          ..write('saturatedFat: $saturatedFat, ')
          ..write('fiber: $fiber, ')
          ..write('salt: $salt, ')
          ..write('caffeine: $caffeine, ')
          ..write('recipeId: $recipeId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    position,
    foodId,
    name,
    amount,
    unit,
    baseAmount,
    traits,
    traitsKnown,
    allergens,
    isUncertain,
    kcal,
    protein,
    carbs,
    sugars,
    fat,
    saturatedFat,
    fiber,
    salt,
    caffeine,
    recipeId,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeIngredientRow &&
          other.id == this.id &&
          other.position == this.position &&
          other.foodId == this.foodId &&
          other.name == this.name &&
          other.amount == this.amount &&
          other.unit == this.unit &&
          other.baseAmount == this.baseAmount &&
          other.traits == this.traits &&
          other.traitsKnown == this.traitsKnown &&
          other.allergens == this.allergens &&
          other.isUncertain == this.isUncertain &&
          other.kcal == this.kcal &&
          other.protein == this.protein &&
          other.carbs == this.carbs &&
          other.sugars == this.sugars &&
          other.fat == this.fat &&
          other.saturatedFat == this.saturatedFat &&
          other.fiber == this.fiber &&
          other.salt == this.salt &&
          other.caffeine == this.caffeine &&
          other.recipeId == this.recipeId);
}

class RecipeIngredientsCompanion extends UpdateCompanion<RecipeIngredientRow> {
  final Value<String> id;
  final Value<int> position;
  final Value<String?> foodId;
  final Value<String> name;
  final Value<double?> amount;
  final Value<String> unit;
  final Value<double?> baseAmount;
  final Value<String> traits;
  final Value<bool> traitsKnown;
  final Value<String> allergens;
  final Value<bool> isUncertain;
  final Value<double?> kcal;
  final Value<double?> protein;
  final Value<double?> carbs;
  final Value<double?> sugars;
  final Value<double?> fat;
  final Value<double?> saturatedFat;
  final Value<double?> fiber;
  final Value<double?> salt;
  final Value<double?> caffeine;
  final Value<String> recipeId;
  final Value<int> rowid;
  const RecipeIngredientsCompanion({
    this.id = const Value.absent(),
    this.position = const Value.absent(),
    this.foodId = const Value.absent(),
    this.name = const Value.absent(),
    this.amount = const Value.absent(),
    this.unit = const Value.absent(),
    this.baseAmount = const Value.absent(),
    this.traits = const Value.absent(),
    this.traitsKnown = const Value.absent(),
    this.allergens = const Value.absent(),
    this.isUncertain = const Value.absent(),
    this.kcal = const Value.absent(),
    this.protein = const Value.absent(),
    this.carbs = const Value.absent(),
    this.sugars = const Value.absent(),
    this.fat = const Value.absent(),
    this.saturatedFat = const Value.absent(),
    this.fiber = const Value.absent(),
    this.salt = const Value.absent(),
    this.caffeine = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecipeIngredientsCompanion.insert({
    required String id,
    required int position,
    this.foodId = const Value.absent(),
    required String name,
    this.amount = const Value.absent(),
    required String unit,
    this.baseAmount = const Value.absent(),
    this.traits = const Value.absent(),
    this.traitsKnown = const Value.absent(),
    this.allergens = const Value.absent(),
    this.isUncertain = const Value.absent(),
    this.kcal = const Value.absent(),
    this.protein = const Value.absent(),
    this.carbs = const Value.absent(),
    this.sugars = const Value.absent(),
    this.fat = const Value.absent(),
    this.saturatedFat = const Value.absent(),
    this.fiber = const Value.absent(),
    this.salt = const Value.absent(),
    this.caffeine = const Value.absent(),
    required String recipeId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       position = Value(position),
       name = Value(name),
       unit = Value(unit),
       recipeId = Value(recipeId);
  static Insertable<RecipeIngredientRow> custom({
    Expression<String>? id,
    Expression<int>? position,
    Expression<String>? foodId,
    Expression<String>? name,
    Expression<double>? amount,
    Expression<String>? unit,
    Expression<double>? baseAmount,
    Expression<String>? traits,
    Expression<bool>? traitsKnown,
    Expression<String>? allergens,
    Expression<bool>? isUncertain,
    Expression<double>? kcal,
    Expression<double>? protein,
    Expression<double>? carbs,
    Expression<double>? sugars,
    Expression<double>? fat,
    Expression<double>? saturatedFat,
    Expression<double>? fiber,
    Expression<double>? salt,
    Expression<double>? caffeine,
    Expression<String>? recipeId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (position != null) 'position': position,
      if (foodId != null) 'food_id': foodId,
      if (name != null) 'name': name,
      if (amount != null) 'amount': amount,
      if (unit != null) 'unit': unit,
      if (baseAmount != null) 'base_amount': baseAmount,
      if (traits != null) 'traits': traits,
      if (traitsKnown != null) 'traits_known': traitsKnown,
      if (allergens != null) 'allergens': allergens,
      if (isUncertain != null) 'is_uncertain': isUncertain,
      if (kcal != null) 'kcal': kcal,
      if (protein != null) 'protein': protein,
      if (carbs != null) 'carbs': carbs,
      if (sugars != null) 'sugars': sugars,
      if (fat != null) 'fat': fat,
      if (saturatedFat != null) 'saturated_fat': saturatedFat,
      if (fiber != null) 'fiber': fiber,
      if (salt != null) 'salt': salt,
      if (caffeine != null) 'caffeine': caffeine,
      if (recipeId != null) 'recipe_id': recipeId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecipeIngredientsCompanion copyWith({
    Value<String>? id,
    Value<int>? position,
    Value<String?>? foodId,
    Value<String>? name,
    Value<double?>? amount,
    Value<String>? unit,
    Value<double?>? baseAmount,
    Value<String>? traits,
    Value<bool>? traitsKnown,
    Value<String>? allergens,
    Value<bool>? isUncertain,
    Value<double?>? kcal,
    Value<double?>? protein,
    Value<double?>? carbs,
    Value<double?>? sugars,
    Value<double?>? fat,
    Value<double?>? saturatedFat,
    Value<double?>? fiber,
    Value<double?>? salt,
    Value<double?>? caffeine,
    Value<String>? recipeId,
    Value<int>? rowid,
  }) {
    return RecipeIngredientsCompanion(
      id: id ?? this.id,
      position: position ?? this.position,
      foodId: foodId ?? this.foodId,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      unit: unit ?? this.unit,
      baseAmount: baseAmount ?? this.baseAmount,
      traits: traits ?? this.traits,
      traitsKnown: traitsKnown ?? this.traitsKnown,
      allergens: allergens ?? this.allergens,
      isUncertain: isUncertain ?? this.isUncertain,
      kcal: kcal ?? this.kcal,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      sugars: sugars ?? this.sugars,
      fat: fat ?? this.fat,
      saturatedFat: saturatedFat ?? this.saturatedFat,
      fiber: fiber ?? this.fiber,
      salt: salt ?? this.salt,
      caffeine: caffeine ?? this.caffeine,
      recipeId: recipeId ?? this.recipeId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<String>(foodId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (baseAmount.present) {
      map['base_amount'] = Variable<double>(baseAmount.value);
    }
    if (traits.present) {
      map['traits'] = Variable<String>(traits.value);
    }
    if (traitsKnown.present) {
      map['traits_known'] = Variable<bool>(traitsKnown.value);
    }
    if (allergens.present) {
      map['allergens'] = Variable<String>(allergens.value);
    }
    if (isUncertain.present) {
      map['is_uncertain'] = Variable<bool>(isUncertain.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<double>(kcal.value);
    }
    if (protein.present) {
      map['protein'] = Variable<double>(protein.value);
    }
    if (carbs.present) {
      map['carbs'] = Variable<double>(carbs.value);
    }
    if (sugars.present) {
      map['sugars'] = Variable<double>(sugars.value);
    }
    if (fat.present) {
      map['fat'] = Variable<double>(fat.value);
    }
    if (saturatedFat.present) {
      map['saturated_fat'] = Variable<double>(saturatedFat.value);
    }
    if (fiber.present) {
      map['fiber'] = Variable<double>(fiber.value);
    }
    if (salt.present) {
      map['salt'] = Variable<double>(salt.value);
    }
    if (caffeine.present) {
      map['caffeine'] = Variable<double>(caffeine.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipeIngredientsCompanion(')
          ..write('id: $id, ')
          ..write('position: $position, ')
          ..write('foodId: $foodId, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('baseAmount: $baseAmount, ')
          ..write('traits: $traits, ')
          ..write('traitsKnown: $traitsKnown, ')
          ..write('allergens: $allergens, ')
          ..write('isUncertain: $isUncertain, ')
          ..write('kcal: $kcal, ')
          ..write('protein: $protein, ')
          ..write('carbs: $carbs, ')
          ..write('sugars: $sugars, ')
          ..write('fat: $fat, ')
          ..write('saturatedFat: $saturatedFat, ')
          ..write('fiber: $fiber, ')
          ..write('salt: $salt, ')
          ..write('caffeine: $caffeine, ')
          ..write('recipeId: $recipeId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecipeUserDataTableTable extends RecipeUserDataTable
    with TableInfo<$RecipeUserDataTableTable, RecipeUserDataRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipeUserDataTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
    'recipe_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES recipes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _isFavoriteMeta = const VerificationMeta(
    'isFavorite',
  );
  @override
  late final GeneratedColumn<bool> isFavorite = GeneratedColumn<bool>(
    'is_favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isLikedMeta = const VerificationMeta(
    'isLiked',
  );
  @override
  late final GeneratedColumn<bool> isLiked = GeneratedColumn<bool>(
    'is_liked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_liked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
    'rating',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    recipeId,
    isFavorite,
    isLiked,
    rating,
    note,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipe_user_data';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecipeUserDataRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('is_favorite')) {
      context.handle(
        _isFavoriteMeta,
        isFavorite.isAcceptableOrUnknown(data['is_favorite']!, _isFavoriteMeta),
      );
    }
    if (data.containsKey('is_liked')) {
      context.handle(
        _isLikedMeta,
        isLiked.isAcceptableOrUnknown(data['is_liked']!, _isLikedMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {recipeId};
  @override
  RecipeUserDataRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeUserDataRow(
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      )!,
      isFavorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favorite'],
      )!,
      isLiked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_liked'],
      )!,
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $RecipeUserDataTableTable createAlias(String alias) {
    return $RecipeUserDataTableTable(attachedDatabase, alias);
  }
}

class RecipeUserDataRow extends DataClass
    implements Insertable<RecipeUserDataRow> {
  final String recipeId;
  final bool isFavorite;
  final bool isLiked;
  final int? rating;
  final String note;
  final DateTime updatedAt;
  const RecipeUserDataRow({
    required this.recipeId,
    required this.isFavorite,
    required this.isLiked,
    this.rating,
    required this.note,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['recipe_id'] = Variable<String>(recipeId);
    map['is_favorite'] = Variable<bool>(isFavorite);
    map['is_liked'] = Variable<bool>(isLiked);
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<int>(rating);
    }
    map['note'] = Variable<String>(note);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  RecipeUserDataTableCompanion toCompanion(bool nullToAbsent) {
    return RecipeUserDataTableCompanion(
      recipeId: Value(recipeId),
      isFavorite: Value(isFavorite),
      isLiked: Value(isLiked),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
      note: Value(note),
      updatedAt: Value(updatedAt),
    );
  }

  factory RecipeUserDataRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeUserDataRow(
      recipeId: serializer.fromJson<String>(json['recipeId']),
      isFavorite: serializer.fromJson<bool>(json['isFavorite']),
      isLiked: serializer.fromJson<bool>(json['isLiked']),
      rating: serializer.fromJson<int?>(json['rating']),
      note: serializer.fromJson<String>(json['note']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'recipeId': serializer.toJson<String>(recipeId),
      'isFavorite': serializer.toJson<bool>(isFavorite),
      'isLiked': serializer.toJson<bool>(isLiked),
      'rating': serializer.toJson<int?>(rating),
      'note': serializer.toJson<String>(note),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  RecipeUserDataRow copyWith({
    String? recipeId,
    bool? isFavorite,
    bool? isLiked,
    Value<int?> rating = const Value.absent(),
    String? note,
    DateTime? updatedAt,
  }) => RecipeUserDataRow(
    recipeId: recipeId ?? this.recipeId,
    isFavorite: isFavorite ?? this.isFavorite,
    isLiked: isLiked ?? this.isLiked,
    rating: rating.present ? rating.value : this.rating,
    note: note ?? this.note,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  RecipeUserDataRow copyWithCompanion(RecipeUserDataTableCompanion data) {
    return RecipeUserDataRow(
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      isFavorite: data.isFavorite.present
          ? data.isFavorite.value
          : this.isFavorite,
      isLiked: data.isLiked.present ? data.isLiked.value : this.isLiked,
      rating: data.rating.present ? data.rating.value : this.rating,
      note: data.note.present ? data.note.value : this.note,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeUserDataRow(')
          ..write('recipeId: $recipeId, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('isLiked: $isLiked, ')
          ..write('rating: $rating, ')
          ..write('note: $note, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(recipeId, isFavorite, isLiked, rating, note, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeUserDataRow &&
          other.recipeId == this.recipeId &&
          other.isFavorite == this.isFavorite &&
          other.isLiked == this.isLiked &&
          other.rating == this.rating &&
          other.note == this.note &&
          other.updatedAt == this.updatedAt);
}

class RecipeUserDataTableCompanion extends UpdateCompanion<RecipeUserDataRow> {
  final Value<String> recipeId;
  final Value<bool> isFavorite;
  final Value<bool> isLiked;
  final Value<int?> rating;
  final Value<String> note;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const RecipeUserDataTableCompanion({
    this.recipeId = const Value.absent(),
    this.isFavorite = const Value.absent(),
    this.isLiked = const Value.absent(),
    this.rating = const Value.absent(),
    this.note = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecipeUserDataTableCompanion.insert({
    required String recipeId,
    this.isFavorite = const Value.absent(),
    this.isLiked = const Value.absent(),
    this.rating = const Value.absent(),
    this.note = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : recipeId = Value(recipeId),
       updatedAt = Value(updatedAt);
  static Insertable<RecipeUserDataRow> custom({
    Expression<String>? recipeId,
    Expression<bool>? isFavorite,
    Expression<bool>? isLiked,
    Expression<int>? rating,
    Expression<String>? note,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (recipeId != null) 'recipe_id': recipeId,
      if (isFavorite != null) 'is_favorite': isFavorite,
      if (isLiked != null) 'is_liked': isLiked,
      if (rating != null) 'rating': rating,
      if (note != null) 'note': note,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecipeUserDataTableCompanion copyWith({
    Value<String>? recipeId,
    Value<bool>? isFavorite,
    Value<bool>? isLiked,
    Value<int?>? rating,
    Value<String>? note,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return RecipeUserDataTableCompanion(
      recipeId: recipeId ?? this.recipeId,
      isFavorite: isFavorite ?? this.isFavorite,
      isLiked: isLiked ?? this.isLiked,
      rating: rating ?? this.rating,
      note: note ?? this.note,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (isFavorite.present) {
      map['is_favorite'] = Variable<bool>(isFavorite.value);
    }
    if (isLiked.present) {
      map['is_liked'] = Variable<bool>(isLiked.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipeUserDataTableCompanion(')
          ..write('recipeId: $recipeId, ')
          ..write('isFavorite: $isFavorite, ')
          ..write('isLiked: $isLiked, ')
          ..write('rating: $rating, ')
          ..write('note: $note, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlannedMealsTable extends PlannedMeals
    with TableInfo<$PlannedMealsTable, PlannedMealRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlannedMealsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
    'recipe_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _servingsMeta = const VerificationMeta(
    'servings',
  );
  @override
  late final GeneratedColumn<double> servings = GeneratedColumn<double>(
    'servings',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _consumedMealIdMeta = const VerificationMeta(
    'consumedMealId',
  );
  @override
  late final GeneratedColumn<String> consumedMealId = GeneratedColumn<String>(
    'consumed_meal_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDemoMeta = const VerificationMeta('isDemo');
  @override
  late final GeneratedColumn<bool> isDemo = GeneratedColumn<bool>(
    'is_demo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_demo" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    day,
    category,
    name,
    recipeId,
    servings,
    notes,
    consumedMealId,
    isDemo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'planned_meals';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlannedMealRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    }
    if (data.containsKey('servings')) {
      context.handle(
        _servingsMeta,
        servings.isAcceptableOrUnknown(data['servings']!, _servingsMeta),
      );
    } else if (isInserting) {
      context.missing(_servingsMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('consumed_meal_id')) {
      context.handle(
        _consumedMealIdMeta,
        consumedMealId.isAcceptableOrUnknown(
          data['consumed_meal_id']!,
          _consumedMealIdMeta,
        ),
      );
    }
    if (data.containsKey('is_demo')) {
      context.handle(
        _isDemoMeta,
        isDemo.isAcceptableOrUnknown(data['is_demo']!, _isDemoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlannedMealRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlannedMealRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      ),
      servings: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}servings'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      consumedMealId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}consumed_meal_id'],
      ),
      isDemo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_demo'],
      )!,
    );
  }

  @override
  $PlannedMealsTable createAlias(String alias) {
    return $PlannedMealsTable(attachedDatabase, alias);
  }
}

class PlannedMealRow extends DataClass implements Insertable<PlannedMealRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;

  /// Calendar day `yyyy-MM-dd`, intentionally without a timezone.
  final String day;
  final String category;
  final String name;
  final String? recipeId;
  final double servings;
  final String notes;
  final String? consumedMealId;
  final bool isDemo;
  const PlannedMealRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.day,
    required this.category,
    required this.name,
    this.recipeId,
    required this.servings,
    required this.notes,
    this.consumedMealId,
    required this.isDemo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['day'] = Variable<String>(day);
    map['category'] = Variable<String>(category);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || recipeId != null) {
      map['recipe_id'] = Variable<String>(recipeId);
    }
    map['servings'] = Variable<double>(servings);
    map['notes'] = Variable<String>(notes);
    if (!nullToAbsent || consumedMealId != null) {
      map['consumed_meal_id'] = Variable<String>(consumedMealId);
    }
    map['is_demo'] = Variable<bool>(isDemo);
    return map;
  }

  PlannedMealsCompanion toCompanion(bool nullToAbsent) {
    return PlannedMealsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      day: Value(day),
      category: Value(category),
      name: Value(name),
      recipeId: recipeId == null && nullToAbsent
          ? const Value.absent()
          : Value(recipeId),
      servings: Value(servings),
      notes: Value(notes),
      consumedMealId: consumedMealId == null && nullToAbsent
          ? const Value.absent()
          : Value(consumedMealId),
      isDemo: Value(isDemo),
    );
  }

  factory PlannedMealRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlannedMealRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      day: serializer.fromJson<String>(json['day']),
      category: serializer.fromJson<String>(json['category']),
      name: serializer.fromJson<String>(json['name']),
      recipeId: serializer.fromJson<String?>(json['recipeId']),
      servings: serializer.fromJson<double>(json['servings']),
      notes: serializer.fromJson<String>(json['notes']),
      consumedMealId: serializer.fromJson<String?>(json['consumedMealId']),
      isDemo: serializer.fromJson<bool>(json['isDemo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'day': serializer.toJson<String>(day),
      'category': serializer.toJson<String>(category),
      'name': serializer.toJson<String>(name),
      'recipeId': serializer.toJson<String?>(recipeId),
      'servings': serializer.toJson<double>(servings),
      'notes': serializer.toJson<String>(notes),
      'consumedMealId': serializer.toJson<String?>(consumedMealId),
      'isDemo': serializer.toJson<bool>(isDemo),
    };
  }

  PlannedMealRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? day,
    String? category,
    String? name,
    Value<String?> recipeId = const Value.absent(),
    double? servings,
    String? notes,
    Value<String?> consumedMealId = const Value.absent(),
    bool? isDemo,
  }) => PlannedMealRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    day: day ?? this.day,
    category: category ?? this.category,
    name: name ?? this.name,
    recipeId: recipeId.present ? recipeId.value : this.recipeId,
    servings: servings ?? this.servings,
    notes: notes ?? this.notes,
    consumedMealId: consumedMealId.present
        ? consumedMealId.value
        : this.consumedMealId,
    isDemo: isDemo ?? this.isDemo,
  );
  PlannedMealRow copyWithCompanion(PlannedMealsCompanion data) {
    return PlannedMealRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      day: data.day.present ? data.day.value : this.day,
      category: data.category.present ? data.category.value : this.category,
      name: data.name.present ? data.name.value : this.name,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      servings: data.servings.present ? data.servings.value : this.servings,
      notes: data.notes.present ? data.notes.value : this.notes,
      consumedMealId: data.consumedMealId.present
          ? data.consumedMealId.value
          : this.consumedMealId,
      isDemo: data.isDemo.present ? data.isDemo.value : this.isDemo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlannedMealRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('day: $day, ')
          ..write('category: $category, ')
          ..write('name: $name, ')
          ..write('recipeId: $recipeId, ')
          ..write('servings: $servings, ')
          ..write('notes: $notes, ')
          ..write('consumedMealId: $consumedMealId, ')
          ..write('isDemo: $isDemo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    day,
    category,
    name,
    recipeId,
    servings,
    notes,
    consumedMealId,
    isDemo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlannedMealRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.day == this.day &&
          other.category == this.category &&
          other.name == this.name &&
          other.recipeId == this.recipeId &&
          other.servings == this.servings &&
          other.notes == this.notes &&
          other.consumedMealId == this.consumedMealId &&
          other.isDemo == this.isDemo);
}

class PlannedMealsCompanion extends UpdateCompanion<PlannedMealRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> day;
  final Value<String> category;
  final Value<String> name;
  final Value<String?> recipeId;
  final Value<double> servings;
  final Value<String> notes;
  final Value<String?> consumedMealId;
  final Value<bool> isDemo;
  final Value<int> rowid;
  const PlannedMealsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.day = const Value.absent(),
    this.category = const Value.absent(),
    this.name = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.servings = const Value.absent(),
    this.notes = const Value.absent(),
    this.consumedMealId = const Value.absent(),
    this.isDemo = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlannedMealsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String day,
    required String category,
    required String name,
    this.recipeId = const Value.absent(),
    required double servings,
    this.notes = const Value.absent(),
    this.consumedMealId = const Value.absent(),
    this.isDemo = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       day = Value(day),
       category = Value(category),
       name = Value(name),
       servings = Value(servings);
  static Insertable<PlannedMealRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? day,
    Expression<String>? category,
    Expression<String>? name,
    Expression<String>? recipeId,
    Expression<double>? servings,
    Expression<String>? notes,
    Expression<String>? consumedMealId,
    Expression<bool>? isDemo,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (day != null) 'day': day,
      if (category != null) 'category': category,
      if (name != null) 'name': name,
      if (recipeId != null) 'recipe_id': recipeId,
      if (servings != null) 'servings': servings,
      if (notes != null) 'notes': notes,
      if (consumedMealId != null) 'consumed_meal_id': consumedMealId,
      if (isDemo != null) 'is_demo': isDemo,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlannedMealsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? day,
    Value<String>? category,
    Value<String>? name,
    Value<String?>? recipeId,
    Value<double>? servings,
    Value<String>? notes,
    Value<String?>? consumedMealId,
    Value<bool>? isDemo,
    Value<int>? rowid,
  }) {
    return PlannedMealsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      day: day ?? this.day,
      category: category ?? this.category,
      name: name ?? this.name,
      recipeId: recipeId ?? this.recipeId,
      servings: servings ?? this.servings,
      notes: notes ?? this.notes,
      consumedMealId: consumedMealId ?? this.consumedMealId,
      isDemo: isDemo ?? this.isDemo,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (servings.present) {
      map['servings'] = Variable<double>(servings.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (consumedMealId.present) {
      map['consumed_meal_id'] = Variable<String>(consumedMealId.value);
    }
    if (isDemo.present) {
      map['is_demo'] = Variable<bool>(isDemo.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlannedMealsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('day: $day, ')
          ..write('category: $category, ')
          ..write('name: $name, ')
          ..write('recipeId: $recipeId, ')
          ..write('servings: $servings, ')
          ..write('notes: $notes, ')
          ..write('consumedMealId: $consumedMealId, ')
          ..write('isDemo: $isDemo, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlannedMealIngredientsTable extends PlannedMealIngredients
    with TableInfo<$PlannedMealIngredientsTable, PlannedMealIngredientRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlannedMealIngredientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<String> foodId = GeneratedColumn<String>(
    'food_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _baseAmountMeta = const VerificationMeta(
    'baseAmount',
  );
  @override
  late final GeneratedColumn<double> baseAmount = GeneratedColumn<double>(
    'base_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _traitsMeta = const VerificationMeta('traits');
  @override
  late final GeneratedColumn<String> traits = GeneratedColumn<String>(
    'traits',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _traitsKnownMeta = const VerificationMeta(
    'traitsKnown',
  );
  @override
  late final GeneratedColumn<bool> traitsKnown = GeneratedColumn<bool>(
    'traits_known',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("traits_known" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _allergensMeta = const VerificationMeta(
    'allergens',
  );
  @override
  late final GeneratedColumn<String> allergens = GeneratedColumn<String>(
    'allergens',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _isUncertainMeta = const VerificationMeta(
    'isUncertain',
  );
  @override
  late final GeneratedColumn<bool> isUncertain = GeneratedColumn<bool>(
    'is_uncertain',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_uncertain" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<double> kcal = GeneratedColumn<double>(
    'kcal',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proteinMeta = const VerificationMeta(
    'protein',
  );
  @override
  late final GeneratedColumn<double> protein = GeneratedColumn<double>(
    'protein',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _carbsMeta = const VerificationMeta('carbs');
  @override
  late final GeneratedColumn<double> carbs = GeneratedColumn<double>(
    'carbs',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sugarsMeta = const VerificationMeta('sugars');
  @override
  late final GeneratedColumn<double> sugars = GeneratedColumn<double>(
    'sugars',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fatMeta = const VerificationMeta('fat');
  @override
  late final GeneratedColumn<double> fat = GeneratedColumn<double>(
    'fat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _saturatedFatMeta = const VerificationMeta(
    'saturatedFat',
  );
  @override
  late final GeneratedColumn<double> saturatedFat = GeneratedColumn<double>(
    'saturated_fat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fiberMeta = const VerificationMeta('fiber');
  @override
  late final GeneratedColumn<double> fiber = GeneratedColumn<double>(
    'fiber',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _saltMeta = const VerificationMeta('salt');
  @override
  late final GeneratedColumn<double> salt = GeneratedColumn<double>(
    'salt',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _caffeineMeta = const VerificationMeta(
    'caffeine',
  );
  @override
  late final GeneratedColumn<double> caffeine = GeneratedColumn<double>(
    'caffeine',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _plannedMealIdMeta = const VerificationMeta(
    'plannedMealId',
  );
  @override
  late final GeneratedColumn<String> plannedMealId = GeneratedColumn<String>(
    'planned_meal_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES planned_meals (id) ON DELETE CASCADE',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    position,
    foodId,
    name,
    amount,
    unit,
    baseAmount,
    traits,
    traitsKnown,
    allergens,
    isUncertain,
    kcal,
    protein,
    carbs,
    sugars,
    fat,
    saturatedFat,
    fiber,
    salt,
    caffeine,
    plannedMealId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'planned_meal_ingredients';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlannedMealIngredientRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('base_amount')) {
      context.handle(
        _baseAmountMeta,
        baseAmount.isAcceptableOrUnknown(data['base_amount']!, _baseAmountMeta),
      );
    }
    if (data.containsKey('traits')) {
      context.handle(
        _traitsMeta,
        traits.isAcceptableOrUnknown(data['traits']!, _traitsMeta),
      );
    }
    if (data.containsKey('traits_known')) {
      context.handle(
        _traitsKnownMeta,
        traitsKnown.isAcceptableOrUnknown(
          data['traits_known']!,
          _traitsKnownMeta,
        ),
      );
    }
    if (data.containsKey('allergens')) {
      context.handle(
        _allergensMeta,
        allergens.isAcceptableOrUnknown(data['allergens']!, _allergensMeta),
      );
    }
    if (data.containsKey('is_uncertain')) {
      context.handle(
        _isUncertainMeta,
        isUncertain.isAcceptableOrUnknown(
          data['is_uncertain']!,
          _isUncertainMeta,
        ),
      );
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    }
    if (data.containsKey('protein')) {
      context.handle(
        _proteinMeta,
        protein.isAcceptableOrUnknown(data['protein']!, _proteinMeta),
      );
    }
    if (data.containsKey('carbs')) {
      context.handle(
        _carbsMeta,
        carbs.isAcceptableOrUnknown(data['carbs']!, _carbsMeta),
      );
    }
    if (data.containsKey('sugars')) {
      context.handle(
        _sugarsMeta,
        sugars.isAcceptableOrUnknown(data['sugars']!, _sugarsMeta),
      );
    }
    if (data.containsKey('fat')) {
      context.handle(
        _fatMeta,
        fat.isAcceptableOrUnknown(data['fat']!, _fatMeta),
      );
    }
    if (data.containsKey('saturated_fat')) {
      context.handle(
        _saturatedFatMeta,
        saturatedFat.isAcceptableOrUnknown(
          data['saturated_fat']!,
          _saturatedFatMeta,
        ),
      );
    }
    if (data.containsKey('fiber')) {
      context.handle(
        _fiberMeta,
        fiber.isAcceptableOrUnknown(data['fiber']!, _fiberMeta),
      );
    }
    if (data.containsKey('salt')) {
      context.handle(
        _saltMeta,
        salt.isAcceptableOrUnknown(data['salt']!, _saltMeta),
      );
    }
    if (data.containsKey('caffeine')) {
      context.handle(
        _caffeineMeta,
        caffeine.isAcceptableOrUnknown(data['caffeine']!, _caffeineMeta),
      );
    }
    if (data.containsKey('planned_meal_id')) {
      context.handle(
        _plannedMealIdMeta,
        plannedMealId.isAcceptableOrUnknown(
          data['planned_meal_id']!,
          _plannedMealIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_plannedMealIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlannedMealIngredientRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlannedMealIngredientRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      ),
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      baseAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}base_amount'],
      ),
      traits: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}traits'],
      )!,
      traitsKnown: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}traits_known'],
      )!,
      allergens: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergens'],
      )!,
      isUncertain: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_uncertain'],
      )!,
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal'],
      ),
      protein: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein'],
      ),
      carbs: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs'],
      ),
      sugars: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sugars'],
      ),
      fat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat'],
      ),
      saturatedFat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}saturated_fat'],
      ),
      fiber: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fiber'],
      ),
      salt: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}salt'],
      ),
      caffeine: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}caffeine'],
      ),
      plannedMealId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}planned_meal_id'],
      )!,
    );
  }

  @override
  $PlannedMealIngredientsTable createAlias(String alias) {
    return $PlannedMealIngredientsTable(attachedDatabase, alias);
  }
}

class PlannedMealIngredientRow extends DataClass
    implements Insertable<PlannedMealIngredientRow> {
  final String id;
  final int position;
  final String? foodId;
  final String name;
  final double? amount;
  final String unit;
  final double? baseAmount;
  final String traits;
  final bool traitsKnown;
  final String allergens;
  final bool isUncertain;
  final double? kcal;
  final double? protein;
  final double? carbs;
  final double? sugars;
  final double? fat;
  final double? saturatedFat;
  final double? fiber;
  final double? salt;
  final double? caffeine;
  final String plannedMealId;
  const PlannedMealIngredientRow({
    required this.id,
    required this.position,
    this.foodId,
    required this.name,
    this.amount,
    required this.unit,
    this.baseAmount,
    required this.traits,
    required this.traitsKnown,
    required this.allergens,
    required this.isUncertain,
    this.kcal,
    this.protein,
    this.carbs,
    this.sugars,
    this.fat,
    this.saturatedFat,
    this.fiber,
    this.salt,
    this.caffeine,
    required this.plannedMealId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['position'] = Variable<int>(position);
    if (!nullToAbsent || foodId != null) {
      map['food_id'] = Variable<String>(foodId);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<double>(amount);
    }
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || baseAmount != null) {
      map['base_amount'] = Variable<double>(baseAmount);
    }
    map['traits'] = Variable<String>(traits);
    map['traits_known'] = Variable<bool>(traitsKnown);
    map['allergens'] = Variable<String>(allergens);
    map['is_uncertain'] = Variable<bool>(isUncertain);
    if (!nullToAbsent || kcal != null) {
      map['kcal'] = Variable<double>(kcal);
    }
    if (!nullToAbsent || protein != null) {
      map['protein'] = Variable<double>(protein);
    }
    if (!nullToAbsent || carbs != null) {
      map['carbs'] = Variable<double>(carbs);
    }
    if (!nullToAbsent || sugars != null) {
      map['sugars'] = Variable<double>(sugars);
    }
    if (!nullToAbsent || fat != null) {
      map['fat'] = Variable<double>(fat);
    }
    if (!nullToAbsent || saturatedFat != null) {
      map['saturated_fat'] = Variable<double>(saturatedFat);
    }
    if (!nullToAbsent || fiber != null) {
      map['fiber'] = Variable<double>(fiber);
    }
    if (!nullToAbsent || salt != null) {
      map['salt'] = Variable<double>(salt);
    }
    if (!nullToAbsent || caffeine != null) {
      map['caffeine'] = Variable<double>(caffeine);
    }
    map['planned_meal_id'] = Variable<String>(plannedMealId);
    return map;
  }

  PlannedMealIngredientsCompanion toCompanion(bool nullToAbsent) {
    return PlannedMealIngredientsCompanion(
      id: Value(id),
      position: Value(position),
      foodId: foodId == null && nullToAbsent
          ? const Value.absent()
          : Value(foodId),
      name: Value(name),
      amount: amount == null && nullToAbsent
          ? const Value.absent()
          : Value(amount),
      unit: Value(unit),
      baseAmount: baseAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(baseAmount),
      traits: Value(traits),
      traitsKnown: Value(traitsKnown),
      allergens: Value(allergens),
      isUncertain: Value(isUncertain),
      kcal: kcal == null && nullToAbsent ? const Value.absent() : Value(kcal),
      protein: protein == null && nullToAbsent
          ? const Value.absent()
          : Value(protein),
      carbs: carbs == null && nullToAbsent
          ? const Value.absent()
          : Value(carbs),
      sugars: sugars == null && nullToAbsent
          ? const Value.absent()
          : Value(sugars),
      fat: fat == null && nullToAbsent ? const Value.absent() : Value(fat),
      saturatedFat: saturatedFat == null && nullToAbsent
          ? const Value.absent()
          : Value(saturatedFat),
      fiber: fiber == null && nullToAbsent
          ? const Value.absent()
          : Value(fiber),
      salt: salt == null && nullToAbsent ? const Value.absent() : Value(salt),
      caffeine: caffeine == null && nullToAbsent
          ? const Value.absent()
          : Value(caffeine),
      plannedMealId: Value(plannedMealId),
    );
  }

  factory PlannedMealIngredientRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlannedMealIngredientRow(
      id: serializer.fromJson<String>(json['id']),
      position: serializer.fromJson<int>(json['position']),
      foodId: serializer.fromJson<String?>(json['foodId']),
      name: serializer.fromJson<String>(json['name']),
      amount: serializer.fromJson<double?>(json['amount']),
      unit: serializer.fromJson<String>(json['unit']),
      baseAmount: serializer.fromJson<double?>(json['baseAmount']),
      traits: serializer.fromJson<String>(json['traits']),
      traitsKnown: serializer.fromJson<bool>(json['traitsKnown']),
      allergens: serializer.fromJson<String>(json['allergens']),
      isUncertain: serializer.fromJson<bool>(json['isUncertain']),
      kcal: serializer.fromJson<double?>(json['kcal']),
      protein: serializer.fromJson<double?>(json['protein']),
      carbs: serializer.fromJson<double?>(json['carbs']),
      sugars: serializer.fromJson<double?>(json['sugars']),
      fat: serializer.fromJson<double?>(json['fat']),
      saturatedFat: serializer.fromJson<double?>(json['saturatedFat']),
      fiber: serializer.fromJson<double?>(json['fiber']),
      salt: serializer.fromJson<double?>(json['salt']),
      caffeine: serializer.fromJson<double?>(json['caffeine']),
      plannedMealId: serializer.fromJson<String>(json['plannedMealId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'position': serializer.toJson<int>(position),
      'foodId': serializer.toJson<String?>(foodId),
      'name': serializer.toJson<String>(name),
      'amount': serializer.toJson<double?>(amount),
      'unit': serializer.toJson<String>(unit),
      'baseAmount': serializer.toJson<double?>(baseAmount),
      'traits': serializer.toJson<String>(traits),
      'traitsKnown': serializer.toJson<bool>(traitsKnown),
      'allergens': serializer.toJson<String>(allergens),
      'isUncertain': serializer.toJson<bool>(isUncertain),
      'kcal': serializer.toJson<double?>(kcal),
      'protein': serializer.toJson<double?>(protein),
      'carbs': serializer.toJson<double?>(carbs),
      'sugars': serializer.toJson<double?>(sugars),
      'fat': serializer.toJson<double?>(fat),
      'saturatedFat': serializer.toJson<double?>(saturatedFat),
      'fiber': serializer.toJson<double?>(fiber),
      'salt': serializer.toJson<double?>(salt),
      'caffeine': serializer.toJson<double?>(caffeine),
      'plannedMealId': serializer.toJson<String>(plannedMealId),
    };
  }

  PlannedMealIngredientRow copyWith({
    String? id,
    int? position,
    Value<String?> foodId = const Value.absent(),
    String? name,
    Value<double?> amount = const Value.absent(),
    String? unit,
    Value<double?> baseAmount = const Value.absent(),
    String? traits,
    bool? traitsKnown,
    String? allergens,
    bool? isUncertain,
    Value<double?> kcal = const Value.absent(),
    Value<double?> protein = const Value.absent(),
    Value<double?> carbs = const Value.absent(),
    Value<double?> sugars = const Value.absent(),
    Value<double?> fat = const Value.absent(),
    Value<double?> saturatedFat = const Value.absent(),
    Value<double?> fiber = const Value.absent(),
    Value<double?> salt = const Value.absent(),
    Value<double?> caffeine = const Value.absent(),
    String? plannedMealId,
  }) => PlannedMealIngredientRow(
    id: id ?? this.id,
    position: position ?? this.position,
    foodId: foodId.present ? foodId.value : this.foodId,
    name: name ?? this.name,
    amount: amount.present ? amount.value : this.amount,
    unit: unit ?? this.unit,
    baseAmount: baseAmount.present ? baseAmount.value : this.baseAmount,
    traits: traits ?? this.traits,
    traitsKnown: traitsKnown ?? this.traitsKnown,
    allergens: allergens ?? this.allergens,
    isUncertain: isUncertain ?? this.isUncertain,
    kcal: kcal.present ? kcal.value : this.kcal,
    protein: protein.present ? protein.value : this.protein,
    carbs: carbs.present ? carbs.value : this.carbs,
    sugars: sugars.present ? sugars.value : this.sugars,
    fat: fat.present ? fat.value : this.fat,
    saturatedFat: saturatedFat.present ? saturatedFat.value : this.saturatedFat,
    fiber: fiber.present ? fiber.value : this.fiber,
    salt: salt.present ? salt.value : this.salt,
    caffeine: caffeine.present ? caffeine.value : this.caffeine,
    plannedMealId: plannedMealId ?? this.plannedMealId,
  );
  PlannedMealIngredientRow copyWithCompanion(
    PlannedMealIngredientsCompanion data,
  ) {
    return PlannedMealIngredientRow(
      id: data.id.present ? data.id.value : this.id,
      position: data.position.present ? data.position.value : this.position,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      name: data.name.present ? data.name.value : this.name,
      amount: data.amount.present ? data.amount.value : this.amount,
      unit: data.unit.present ? data.unit.value : this.unit,
      baseAmount: data.baseAmount.present
          ? data.baseAmount.value
          : this.baseAmount,
      traits: data.traits.present ? data.traits.value : this.traits,
      traitsKnown: data.traitsKnown.present
          ? data.traitsKnown.value
          : this.traitsKnown,
      allergens: data.allergens.present ? data.allergens.value : this.allergens,
      isUncertain: data.isUncertain.present
          ? data.isUncertain.value
          : this.isUncertain,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      protein: data.protein.present ? data.protein.value : this.protein,
      carbs: data.carbs.present ? data.carbs.value : this.carbs,
      sugars: data.sugars.present ? data.sugars.value : this.sugars,
      fat: data.fat.present ? data.fat.value : this.fat,
      saturatedFat: data.saturatedFat.present
          ? data.saturatedFat.value
          : this.saturatedFat,
      fiber: data.fiber.present ? data.fiber.value : this.fiber,
      salt: data.salt.present ? data.salt.value : this.salt,
      caffeine: data.caffeine.present ? data.caffeine.value : this.caffeine,
      plannedMealId: data.plannedMealId.present
          ? data.plannedMealId.value
          : this.plannedMealId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlannedMealIngredientRow(')
          ..write('id: $id, ')
          ..write('position: $position, ')
          ..write('foodId: $foodId, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('baseAmount: $baseAmount, ')
          ..write('traits: $traits, ')
          ..write('traitsKnown: $traitsKnown, ')
          ..write('allergens: $allergens, ')
          ..write('isUncertain: $isUncertain, ')
          ..write('kcal: $kcal, ')
          ..write('protein: $protein, ')
          ..write('carbs: $carbs, ')
          ..write('sugars: $sugars, ')
          ..write('fat: $fat, ')
          ..write('saturatedFat: $saturatedFat, ')
          ..write('fiber: $fiber, ')
          ..write('salt: $salt, ')
          ..write('caffeine: $caffeine, ')
          ..write('plannedMealId: $plannedMealId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    position,
    foodId,
    name,
    amount,
    unit,
    baseAmount,
    traits,
    traitsKnown,
    allergens,
    isUncertain,
    kcal,
    protein,
    carbs,
    sugars,
    fat,
    saturatedFat,
    fiber,
    salt,
    caffeine,
    plannedMealId,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlannedMealIngredientRow &&
          other.id == this.id &&
          other.position == this.position &&
          other.foodId == this.foodId &&
          other.name == this.name &&
          other.amount == this.amount &&
          other.unit == this.unit &&
          other.baseAmount == this.baseAmount &&
          other.traits == this.traits &&
          other.traitsKnown == this.traitsKnown &&
          other.allergens == this.allergens &&
          other.isUncertain == this.isUncertain &&
          other.kcal == this.kcal &&
          other.protein == this.protein &&
          other.carbs == this.carbs &&
          other.sugars == this.sugars &&
          other.fat == this.fat &&
          other.saturatedFat == this.saturatedFat &&
          other.fiber == this.fiber &&
          other.salt == this.salt &&
          other.caffeine == this.caffeine &&
          other.plannedMealId == this.plannedMealId);
}

class PlannedMealIngredientsCompanion
    extends UpdateCompanion<PlannedMealIngredientRow> {
  final Value<String> id;
  final Value<int> position;
  final Value<String?> foodId;
  final Value<String> name;
  final Value<double?> amount;
  final Value<String> unit;
  final Value<double?> baseAmount;
  final Value<String> traits;
  final Value<bool> traitsKnown;
  final Value<String> allergens;
  final Value<bool> isUncertain;
  final Value<double?> kcal;
  final Value<double?> protein;
  final Value<double?> carbs;
  final Value<double?> sugars;
  final Value<double?> fat;
  final Value<double?> saturatedFat;
  final Value<double?> fiber;
  final Value<double?> salt;
  final Value<double?> caffeine;
  final Value<String> plannedMealId;
  final Value<int> rowid;
  const PlannedMealIngredientsCompanion({
    this.id = const Value.absent(),
    this.position = const Value.absent(),
    this.foodId = const Value.absent(),
    this.name = const Value.absent(),
    this.amount = const Value.absent(),
    this.unit = const Value.absent(),
    this.baseAmount = const Value.absent(),
    this.traits = const Value.absent(),
    this.traitsKnown = const Value.absent(),
    this.allergens = const Value.absent(),
    this.isUncertain = const Value.absent(),
    this.kcal = const Value.absent(),
    this.protein = const Value.absent(),
    this.carbs = const Value.absent(),
    this.sugars = const Value.absent(),
    this.fat = const Value.absent(),
    this.saturatedFat = const Value.absent(),
    this.fiber = const Value.absent(),
    this.salt = const Value.absent(),
    this.caffeine = const Value.absent(),
    this.plannedMealId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlannedMealIngredientsCompanion.insert({
    required String id,
    required int position,
    this.foodId = const Value.absent(),
    required String name,
    this.amount = const Value.absent(),
    required String unit,
    this.baseAmount = const Value.absent(),
    this.traits = const Value.absent(),
    this.traitsKnown = const Value.absent(),
    this.allergens = const Value.absent(),
    this.isUncertain = const Value.absent(),
    this.kcal = const Value.absent(),
    this.protein = const Value.absent(),
    this.carbs = const Value.absent(),
    this.sugars = const Value.absent(),
    this.fat = const Value.absent(),
    this.saturatedFat = const Value.absent(),
    this.fiber = const Value.absent(),
    this.salt = const Value.absent(),
    this.caffeine = const Value.absent(),
    required String plannedMealId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       position = Value(position),
       name = Value(name),
       unit = Value(unit),
       plannedMealId = Value(plannedMealId);
  static Insertable<PlannedMealIngredientRow> custom({
    Expression<String>? id,
    Expression<int>? position,
    Expression<String>? foodId,
    Expression<String>? name,
    Expression<double>? amount,
    Expression<String>? unit,
    Expression<double>? baseAmount,
    Expression<String>? traits,
    Expression<bool>? traitsKnown,
    Expression<String>? allergens,
    Expression<bool>? isUncertain,
    Expression<double>? kcal,
    Expression<double>? protein,
    Expression<double>? carbs,
    Expression<double>? sugars,
    Expression<double>? fat,
    Expression<double>? saturatedFat,
    Expression<double>? fiber,
    Expression<double>? salt,
    Expression<double>? caffeine,
    Expression<String>? plannedMealId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (position != null) 'position': position,
      if (foodId != null) 'food_id': foodId,
      if (name != null) 'name': name,
      if (amount != null) 'amount': amount,
      if (unit != null) 'unit': unit,
      if (baseAmount != null) 'base_amount': baseAmount,
      if (traits != null) 'traits': traits,
      if (traitsKnown != null) 'traits_known': traitsKnown,
      if (allergens != null) 'allergens': allergens,
      if (isUncertain != null) 'is_uncertain': isUncertain,
      if (kcal != null) 'kcal': kcal,
      if (protein != null) 'protein': protein,
      if (carbs != null) 'carbs': carbs,
      if (sugars != null) 'sugars': sugars,
      if (fat != null) 'fat': fat,
      if (saturatedFat != null) 'saturated_fat': saturatedFat,
      if (fiber != null) 'fiber': fiber,
      if (salt != null) 'salt': salt,
      if (caffeine != null) 'caffeine': caffeine,
      if (plannedMealId != null) 'planned_meal_id': plannedMealId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlannedMealIngredientsCompanion copyWith({
    Value<String>? id,
    Value<int>? position,
    Value<String?>? foodId,
    Value<String>? name,
    Value<double?>? amount,
    Value<String>? unit,
    Value<double?>? baseAmount,
    Value<String>? traits,
    Value<bool>? traitsKnown,
    Value<String>? allergens,
    Value<bool>? isUncertain,
    Value<double?>? kcal,
    Value<double?>? protein,
    Value<double?>? carbs,
    Value<double?>? sugars,
    Value<double?>? fat,
    Value<double?>? saturatedFat,
    Value<double?>? fiber,
    Value<double?>? salt,
    Value<double?>? caffeine,
    Value<String>? plannedMealId,
    Value<int>? rowid,
  }) {
    return PlannedMealIngredientsCompanion(
      id: id ?? this.id,
      position: position ?? this.position,
      foodId: foodId ?? this.foodId,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      unit: unit ?? this.unit,
      baseAmount: baseAmount ?? this.baseAmount,
      traits: traits ?? this.traits,
      traitsKnown: traitsKnown ?? this.traitsKnown,
      allergens: allergens ?? this.allergens,
      isUncertain: isUncertain ?? this.isUncertain,
      kcal: kcal ?? this.kcal,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      sugars: sugars ?? this.sugars,
      fat: fat ?? this.fat,
      saturatedFat: saturatedFat ?? this.saturatedFat,
      fiber: fiber ?? this.fiber,
      salt: salt ?? this.salt,
      caffeine: caffeine ?? this.caffeine,
      plannedMealId: plannedMealId ?? this.plannedMealId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<String>(foodId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (baseAmount.present) {
      map['base_amount'] = Variable<double>(baseAmount.value);
    }
    if (traits.present) {
      map['traits'] = Variable<String>(traits.value);
    }
    if (traitsKnown.present) {
      map['traits_known'] = Variable<bool>(traitsKnown.value);
    }
    if (allergens.present) {
      map['allergens'] = Variable<String>(allergens.value);
    }
    if (isUncertain.present) {
      map['is_uncertain'] = Variable<bool>(isUncertain.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<double>(kcal.value);
    }
    if (protein.present) {
      map['protein'] = Variable<double>(protein.value);
    }
    if (carbs.present) {
      map['carbs'] = Variable<double>(carbs.value);
    }
    if (sugars.present) {
      map['sugars'] = Variable<double>(sugars.value);
    }
    if (fat.present) {
      map['fat'] = Variable<double>(fat.value);
    }
    if (saturatedFat.present) {
      map['saturated_fat'] = Variable<double>(saturatedFat.value);
    }
    if (fiber.present) {
      map['fiber'] = Variable<double>(fiber.value);
    }
    if (salt.present) {
      map['salt'] = Variable<double>(salt.value);
    }
    if (caffeine.present) {
      map['caffeine'] = Variable<double>(caffeine.value);
    }
    if (plannedMealId.present) {
      map['planned_meal_id'] = Variable<String>(plannedMealId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlannedMealIngredientsCompanion(')
          ..write('id: $id, ')
          ..write('position: $position, ')
          ..write('foodId: $foodId, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('baseAmount: $baseAmount, ')
          ..write('traits: $traits, ')
          ..write('traitsKnown: $traitsKnown, ')
          ..write('allergens: $allergens, ')
          ..write('isUncertain: $isUncertain, ')
          ..write('kcal: $kcal, ')
          ..write('protein: $protein, ')
          ..write('carbs: $carbs, ')
          ..write('sugars: $sugars, ')
          ..write('fat: $fat, ')
          ..write('saturatedFat: $saturatedFat, ')
          ..write('fiber: $fiber, ')
          ..write('salt: $salt, ')
          ..write('caffeine: $caffeine, ')
          ..write('plannedMealId: $plannedMealId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShoppingStatesTable extends ShoppingStates
    with TableInfo<$ShoppingStatesTable, ShoppingStateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShoppingStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _weekStartMeta = const VerificationMeta(
    'weekStart',
  );
  @override
  late final GeneratedColumn<String> weekStart = GeneratedColumn<String>(
    'week_start',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemKeyMeta = const VerificationMeta(
    'itemKey',
  );
  @override
  late final GeneratedColumn<String> itemKey = GeneratedColumn<String>(
    'item_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isCheckedMeta = const VerificationMeta(
    'isChecked',
  );
  @override
  late final GeneratedColumn<bool> isChecked = GeneratedColumn<bool>(
    'is_checked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_checked" IN (0, 1))',
    ),
  );
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
    'is_custom',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_custom" IN (0, 1))',
    ),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    weekStart,
    itemKey,
    name,
    isChecked,
    isCustom,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shopping_states';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShoppingStateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('week_start')) {
      context.handle(
        _weekStartMeta,
        weekStart.isAcceptableOrUnknown(data['week_start']!, _weekStartMeta),
      );
    } else if (isInserting) {
      context.missing(_weekStartMeta);
    }
    if (data.containsKey('item_key')) {
      context.handle(
        _itemKeyMeta,
        itemKey.isAcceptableOrUnknown(data['item_key']!, _itemKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_itemKeyMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_checked')) {
      context.handle(
        _isCheckedMeta,
        isChecked.isAcceptableOrUnknown(data['is_checked']!, _isCheckedMeta),
      );
    } else if (isInserting) {
      context.missing(_isCheckedMeta);
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
      );
    } else if (isInserting) {
      context.missing(_isCustomMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {weekStart, itemKey};
  @override
  ShoppingStateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShoppingStateRow(
      weekStart: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}week_start'],
      )!,
      itemKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_key'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isChecked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_checked'],
      )!,
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_custom'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ShoppingStatesTable createAlias(String alias) {
    return $ShoppingStatesTable(attachedDatabase, alias);
  }
}

class ShoppingStateRow extends DataClass
    implements Insertable<ShoppingStateRow> {
  final String weekStart;
  final String itemKey;
  final String name;
  final bool isChecked;
  final bool isCustom;
  final DateTime updatedAt;
  const ShoppingStateRow({
    required this.weekStart,
    required this.itemKey,
    required this.name,
    required this.isChecked,
    required this.isCustom,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['week_start'] = Variable<String>(weekStart);
    map['item_key'] = Variable<String>(itemKey);
    map['name'] = Variable<String>(name);
    map['is_checked'] = Variable<bool>(isChecked);
    map['is_custom'] = Variable<bool>(isCustom);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ShoppingStatesCompanion toCompanion(bool nullToAbsent) {
    return ShoppingStatesCompanion(
      weekStart: Value(weekStart),
      itemKey: Value(itemKey),
      name: Value(name),
      isChecked: Value(isChecked),
      isCustom: Value(isCustom),
      updatedAt: Value(updatedAt),
    );
  }

  factory ShoppingStateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShoppingStateRow(
      weekStart: serializer.fromJson<String>(json['weekStart']),
      itemKey: serializer.fromJson<String>(json['itemKey']),
      name: serializer.fromJson<String>(json['name']),
      isChecked: serializer.fromJson<bool>(json['isChecked']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'weekStart': serializer.toJson<String>(weekStart),
      'itemKey': serializer.toJson<String>(itemKey),
      'name': serializer.toJson<String>(name),
      'isChecked': serializer.toJson<bool>(isChecked),
      'isCustom': serializer.toJson<bool>(isCustom),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ShoppingStateRow copyWith({
    String? weekStart,
    String? itemKey,
    String? name,
    bool? isChecked,
    bool? isCustom,
    DateTime? updatedAt,
  }) => ShoppingStateRow(
    weekStart: weekStart ?? this.weekStart,
    itemKey: itemKey ?? this.itemKey,
    name: name ?? this.name,
    isChecked: isChecked ?? this.isChecked,
    isCustom: isCustom ?? this.isCustom,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ShoppingStateRow copyWithCompanion(ShoppingStatesCompanion data) {
    return ShoppingStateRow(
      weekStart: data.weekStart.present ? data.weekStart.value : this.weekStart,
      itemKey: data.itemKey.present ? data.itemKey.value : this.itemKey,
      name: data.name.present ? data.name.value : this.name,
      isChecked: data.isChecked.present ? data.isChecked.value : this.isChecked,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShoppingStateRow(')
          ..write('weekStart: $weekStart, ')
          ..write('itemKey: $itemKey, ')
          ..write('name: $name, ')
          ..write('isChecked: $isChecked, ')
          ..write('isCustom: $isCustom, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(weekStart, itemKey, name, isChecked, isCustom, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShoppingStateRow &&
          other.weekStart == this.weekStart &&
          other.itemKey == this.itemKey &&
          other.name == this.name &&
          other.isChecked == this.isChecked &&
          other.isCustom == this.isCustom &&
          other.updatedAt == this.updatedAt);
}

class ShoppingStatesCompanion extends UpdateCompanion<ShoppingStateRow> {
  final Value<String> weekStart;
  final Value<String> itemKey;
  final Value<String> name;
  final Value<bool> isChecked;
  final Value<bool> isCustom;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ShoppingStatesCompanion({
    this.weekStart = const Value.absent(),
    this.itemKey = const Value.absent(),
    this.name = const Value.absent(),
    this.isChecked = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShoppingStatesCompanion.insert({
    required String weekStart,
    required String itemKey,
    required String name,
    required bool isChecked,
    required bool isCustom,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : weekStart = Value(weekStart),
       itemKey = Value(itemKey),
       name = Value(name),
       isChecked = Value(isChecked),
       isCustom = Value(isCustom),
       updatedAt = Value(updatedAt);
  static Insertable<ShoppingStateRow> custom({
    Expression<String>? weekStart,
    Expression<String>? itemKey,
    Expression<String>? name,
    Expression<bool>? isChecked,
    Expression<bool>? isCustom,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (weekStart != null) 'week_start': weekStart,
      if (itemKey != null) 'item_key': itemKey,
      if (name != null) 'name': name,
      if (isChecked != null) 'is_checked': isChecked,
      if (isCustom != null) 'is_custom': isCustom,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShoppingStatesCompanion copyWith({
    Value<String>? weekStart,
    Value<String>? itemKey,
    Value<String>? name,
    Value<bool>? isChecked,
    Value<bool>? isCustom,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ShoppingStatesCompanion(
      weekStart: weekStart ?? this.weekStart,
      itemKey: itemKey ?? this.itemKey,
      name: name ?? this.name,
      isChecked: isChecked ?? this.isChecked,
      isCustom: isCustom ?? this.isCustom,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (weekStart.present) {
      map['week_start'] = Variable<String>(weekStart.value);
    }
    if (itemKey.present) {
      map['item_key'] = Variable<String>(itemKey.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (isChecked.present) {
      map['is_checked'] = Variable<bool>(isChecked.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShoppingStatesCompanion(')
          ..write('weekStart: $weekStart, ')
          ..write('itemKey: $itemKey, ')
          ..write('name: $name, ')
          ..write('isChecked: $isChecked, ')
          ..write('isCustom: $isCustom, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProfilesTable extends Profiles
    with TableInfo<$ProfilesTable, ProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nicknameMeta = const VerificationMeta(
    'nickname',
  );
  @override
  late final GeneratedColumn<String> nickname = GeneratedColumn<String>(
    'nickname',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
    'age',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightCmMeta = const VerificationMeta(
    'heightCm',
  );
  @override
  late final GeneratedColumn<double> heightCm = GeneratedColumn<double>(
    'height_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dietaryPreferencesMeta =
      const VerificationMeta('dietaryPreferences');
  @override
  late final GeneratedColumn<String> dietaryPreferences =
      GeneratedColumn<String>(
        'dietary_preferences',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _allergensMeta = const VerificationMeta(
    'allergens',
  );
  @override
  late final GeneratedColumn<String> allergens = GeneratedColumn<String>(
    'allergens',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _otherIntolerancesMeta = const VerificationMeta(
    'otherIntolerances',
  );
  @override
  late final GeneratedColumn<String> otherIntolerances =
      GeneratedColumn<String>(
        'other_intolerances',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _triggerTraitsMeta = const VerificationMeta(
    'triggerTraits',
  );
  @override
  late final GeneratedColumn<String> triggerTraits = GeneratedColumn<String>(
    'trigger_traits',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _triggerFoodIdsMeta = const VerificationMeta(
    'triggerFoodIds',
  );
  @override
  late final GeneratedColumn<String> triggerFoodIds = GeneratedColumn<String>(
    'trigger_food_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _preferredFoodIdsMeta = const VerificationMeta(
    'preferredFoodIds',
  );
  @override
  late final GeneratedColumn<String> preferredFoodIds = GeneratedColumn<String>(
    'preferred_food_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _goalsMeta = const VerificationMeta('goals');
  @override
  late final GeneratedColumn<String> goals = GeneratedColumn<String>(
    'goals',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    nickname,
    age,
    heightCm,
    weightKg,
    dietaryPreferences,
    allergens,
    otherIntolerances,
    triggerTraits,
    triggerFoodIds,
    preferredFoodIds,
    goals,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('nickname')) {
      context.handle(
        _nicknameMeta,
        nickname.isAcceptableOrUnknown(data['nickname']!, _nicknameMeta),
      );
    }
    if (data.containsKey('age')) {
      context.handle(
        _ageMeta,
        age.isAcceptableOrUnknown(data['age']!, _ageMeta),
      );
    }
    if (data.containsKey('height_cm')) {
      context.handle(
        _heightCmMeta,
        heightCm.isAcceptableOrUnknown(data['height_cm']!, _heightCmMeta),
      );
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('dietary_preferences')) {
      context.handle(
        _dietaryPreferencesMeta,
        dietaryPreferences.isAcceptableOrUnknown(
          data['dietary_preferences']!,
          _dietaryPreferencesMeta,
        ),
      );
    }
    if (data.containsKey('allergens')) {
      context.handle(
        _allergensMeta,
        allergens.isAcceptableOrUnknown(data['allergens']!, _allergensMeta),
      );
    }
    if (data.containsKey('other_intolerances')) {
      context.handle(
        _otherIntolerancesMeta,
        otherIntolerances.isAcceptableOrUnknown(
          data['other_intolerances']!,
          _otherIntolerancesMeta,
        ),
      );
    }
    if (data.containsKey('trigger_traits')) {
      context.handle(
        _triggerTraitsMeta,
        triggerTraits.isAcceptableOrUnknown(
          data['trigger_traits']!,
          _triggerTraitsMeta,
        ),
      );
    }
    if (data.containsKey('trigger_food_ids')) {
      context.handle(
        _triggerFoodIdsMeta,
        triggerFoodIds.isAcceptableOrUnknown(
          data['trigger_food_ids']!,
          _triggerFoodIdsMeta,
        ),
      );
    }
    if (data.containsKey('preferred_food_ids')) {
      context.handle(
        _preferredFoodIdsMeta,
        preferredFoodIds.isAcceptableOrUnknown(
          data['preferred_food_ids']!,
          _preferredFoodIdsMeta,
        ),
      );
    }
    if (data.containsKey('goals')) {
      context.handle(
        _goalsMeta,
        goals.isAcceptableOrUnknown(data['goals']!, _goalsMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfileRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      nickname: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nickname'],
      )!,
      age: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age'],
      ),
      heightCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_cm'],
      ),
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      dietaryPreferences: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dietary_preferences'],
      )!,
      allergens: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergens'],
      )!,
      otherIntolerances: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}other_intolerances'],
      )!,
      triggerTraits: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trigger_traits'],
      )!,
      triggerFoodIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trigger_food_ids'],
      )!,
      preferredFoodIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_food_ids'],
      )!,
      goals: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}goals'],
      )!,
    );
  }

  @override
  $ProfilesTable createAlias(String alias) {
    return $ProfilesTable(attachedDatabase, alias);
  }
}

class ProfileRow extends DataClass implements Insertable<ProfileRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String nickname;
  final int? age;
  final double? heightCm;
  final double? weightKg;
  final String dietaryPreferences;
  final String allergens;
  final String otherIntolerances;
  final String triggerTraits;
  final String triggerFoodIds;
  final String preferredFoodIds;
  final String goals;
  const ProfileRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.nickname,
    this.age,
    this.heightCm,
    this.weightKg,
    required this.dietaryPreferences,
    required this.allergens,
    required this.otherIntolerances,
    required this.triggerTraits,
    required this.triggerFoodIds,
    required this.preferredFoodIds,
    required this.goals,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['nickname'] = Variable<String>(nickname);
    if (!nullToAbsent || age != null) {
      map['age'] = Variable<int>(age);
    }
    if (!nullToAbsent || heightCm != null) {
      map['height_cm'] = Variable<double>(heightCm);
    }
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    map['dietary_preferences'] = Variable<String>(dietaryPreferences);
    map['allergens'] = Variable<String>(allergens);
    map['other_intolerances'] = Variable<String>(otherIntolerances);
    map['trigger_traits'] = Variable<String>(triggerTraits);
    map['trigger_food_ids'] = Variable<String>(triggerFoodIds);
    map['preferred_food_ids'] = Variable<String>(preferredFoodIds);
    map['goals'] = Variable<String>(goals);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      nickname: Value(nickname),
      age: age == null && nullToAbsent ? const Value.absent() : Value(age),
      heightCm: heightCm == null && nullToAbsent
          ? const Value.absent()
          : Value(heightCm),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      dietaryPreferences: Value(dietaryPreferences),
      allergens: Value(allergens),
      otherIntolerances: Value(otherIntolerances),
      triggerTraits: Value(triggerTraits),
      triggerFoodIds: Value(triggerFoodIds),
      preferredFoodIds: Value(preferredFoodIds),
      goals: Value(goals),
    );
  }

  factory ProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfileRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      nickname: serializer.fromJson<String>(json['nickname']),
      age: serializer.fromJson<int?>(json['age']),
      heightCm: serializer.fromJson<double?>(json['heightCm']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      dietaryPreferences: serializer.fromJson<String>(
        json['dietaryPreferences'],
      ),
      allergens: serializer.fromJson<String>(json['allergens']),
      otherIntolerances: serializer.fromJson<String>(json['otherIntolerances']),
      triggerTraits: serializer.fromJson<String>(json['triggerTraits']),
      triggerFoodIds: serializer.fromJson<String>(json['triggerFoodIds']),
      preferredFoodIds: serializer.fromJson<String>(json['preferredFoodIds']),
      goals: serializer.fromJson<String>(json['goals']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'nickname': serializer.toJson<String>(nickname),
      'age': serializer.toJson<int?>(age),
      'heightCm': serializer.toJson<double?>(heightCm),
      'weightKg': serializer.toJson<double?>(weightKg),
      'dietaryPreferences': serializer.toJson<String>(dietaryPreferences),
      'allergens': serializer.toJson<String>(allergens),
      'otherIntolerances': serializer.toJson<String>(otherIntolerances),
      'triggerTraits': serializer.toJson<String>(triggerTraits),
      'triggerFoodIds': serializer.toJson<String>(triggerFoodIds),
      'preferredFoodIds': serializer.toJson<String>(preferredFoodIds),
      'goals': serializer.toJson<String>(goals),
    };
  }

  ProfileRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? nickname,
    Value<int?> age = const Value.absent(),
    Value<double?> heightCm = const Value.absent(),
    Value<double?> weightKg = const Value.absent(),
    String? dietaryPreferences,
    String? allergens,
    String? otherIntolerances,
    String? triggerTraits,
    String? triggerFoodIds,
    String? preferredFoodIds,
    String? goals,
  }) => ProfileRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    nickname: nickname ?? this.nickname,
    age: age.present ? age.value : this.age,
    heightCm: heightCm.present ? heightCm.value : this.heightCm,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    dietaryPreferences: dietaryPreferences ?? this.dietaryPreferences,
    allergens: allergens ?? this.allergens,
    otherIntolerances: otherIntolerances ?? this.otherIntolerances,
    triggerTraits: triggerTraits ?? this.triggerTraits,
    triggerFoodIds: triggerFoodIds ?? this.triggerFoodIds,
    preferredFoodIds: preferredFoodIds ?? this.preferredFoodIds,
    goals: goals ?? this.goals,
  );
  ProfileRow copyWithCompanion(ProfilesCompanion data) {
    return ProfileRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      nickname: data.nickname.present ? data.nickname.value : this.nickname,
      age: data.age.present ? data.age.value : this.age,
      heightCm: data.heightCm.present ? data.heightCm.value : this.heightCm,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      dietaryPreferences: data.dietaryPreferences.present
          ? data.dietaryPreferences.value
          : this.dietaryPreferences,
      allergens: data.allergens.present ? data.allergens.value : this.allergens,
      otherIntolerances: data.otherIntolerances.present
          ? data.otherIntolerances.value
          : this.otherIntolerances,
      triggerTraits: data.triggerTraits.present
          ? data.triggerTraits.value
          : this.triggerTraits,
      triggerFoodIds: data.triggerFoodIds.present
          ? data.triggerFoodIds.value
          : this.triggerFoodIds,
      preferredFoodIds: data.preferredFoodIds.present
          ? data.preferredFoodIds.value
          : this.preferredFoodIds,
      goals: data.goals.present ? data.goals.value : this.goals,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfileRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('nickname: $nickname, ')
          ..write('age: $age, ')
          ..write('heightCm: $heightCm, ')
          ..write('weightKg: $weightKg, ')
          ..write('dietaryPreferences: $dietaryPreferences, ')
          ..write('allergens: $allergens, ')
          ..write('otherIntolerances: $otherIntolerances, ')
          ..write('triggerTraits: $triggerTraits, ')
          ..write('triggerFoodIds: $triggerFoodIds, ')
          ..write('preferredFoodIds: $preferredFoodIds, ')
          ..write('goals: $goals')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    nickname,
    age,
    heightCm,
    weightKg,
    dietaryPreferences,
    allergens,
    otherIntolerances,
    triggerTraits,
    triggerFoodIds,
    preferredFoodIds,
    goals,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfileRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.nickname == this.nickname &&
          other.age == this.age &&
          other.heightCm == this.heightCm &&
          other.weightKg == this.weightKg &&
          other.dietaryPreferences == this.dietaryPreferences &&
          other.allergens == this.allergens &&
          other.otherIntolerances == this.otherIntolerances &&
          other.triggerTraits == this.triggerTraits &&
          other.triggerFoodIds == this.triggerFoodIds &&
          other.preferredFoodIds == this.preferredFoodIds &&
          other.goals == this.goals);
}

class ProfilesCompanion extends UpdateCompanion<ProfileRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> nickname;
  final Value<int?> age;
  final Value<double?> heightCm;
  final Value<double?> weightKg;
  final Value<String> dietaryPreferences;
  final Value<String> allergens;
  final Value<String> otherIntolerances;
  final Value<String> triggerTraits;
  final Value<String> triggerFoodIds;
  final Value<String> preferredFoodIds;
  final Value<String> goals;
  final Value<int> rowid;
  const ProfilesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.nickname = const Value.absent(),
    this.age = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.dietaryPreferences = const Value.absent(),
    this.allergens = const Value.absent(),
    this.otherIntolerances = const Value.absent(),
    this.triggerTraits = const Value.absent(),
    this.triggerFoodIds = const Value.absent(),
    this.preferredFoodIds = const Value.absent(),
    this.goals = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.nickname = const Value.absent(),
    this.age = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.dietaryPreferences = const Value.absent(),
    this.allergens = const Value.absent(),
    this.otherIntolerances = const Value.absent(),
    this.triggerTraits = const Value.absent(),
    this.triggerFoodIds = const Value.absent(),
    this.preferredFoodIds = const Value.absent(),
    this.goals = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ProfileRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? nickname,
    Expression<int>? age,
    Expression<double>? heightCm,
    Expression<double>? weightKg,
    Expression<String>? dietaryPreferences,
    Expression<String>? allergens,
    Expression<String>? otherIntolerances,
    Expression<String>? triggerTraits,
    Expression<String>? triggerFoodIds,
    Expression<String>? preferredFoodIds,
    Expression<String>? goals,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (nickname != null) 'nickname': nickname,
      if (age != null) 'age': age,
      if (heightCm != null) 'height_cm': heightCm,
      if (weightKg != null) 'weight_kg': weightKg,
      if (dietaryPreferences != null) 'dietary_preferences': dietaryPreferences,
      if (allergens != null) 'allergens': allergens,
      if (otherIntolerances != null) 'other_intolerances': otherIntolerances,
      if (triggerTraits != null) 'trigger_traits': triggerTraits,
      if (triggerFoodIds != null) 'trigger_food_ids': triggerFoodIds,
      if (preferredFoodIds != null) 'preferred_food_ids': preferredFoodIds,
      if (goals != null) 'goals': goals,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? nickname,
    Value<int?>? age,
    Value<double?>? heightCm,
    Value<double?>? weightKg,
    Value<String>? dietaryPreferences,
    Value<String>? allergens,
    Value<String>? otherIntolerances,
    Value<String>? triggerTraits,
    Value<String>? triggerFoodIds,
    Value<String>? preferredFoodIds,
    Value<String>? goals,
    Value<int>? rowid,
  }) {
    return ProfilesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      nickname: nickname ?? this.nickname,
      age: age ?? this.age,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      dietaryPreferences: dietaryPreferences ?? this.dietaryPreferences,
      allergens: allergens ?? this.allergens,
      otherIntolerances: otherIntolerances ?? this.otherIntolerances,
      triggerTraits: triggerTraits ?? this.triggerTraits,
      triggerFoodIds: triggerFoodIds ?? this.triggerFoodIds,
      preferredFoodIds: preferredFoodIds ?? this.preferredFoodIds,
      goals: goals ?? this.goals,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (nickname.present) {
      map['nickname'] = Variable<String>(nickname.value);
    }
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (heightCm.present) {
      map['height_cm'] = Variable<double>(heightCm.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (dietaryPreferences.present) {
      map['dietary_preferences'] = Variable<String>(dietaryPreferences.value);
    }
    if (allergens.present) {
      map['allergens'] = Variable<String>(allergens.value);
    }
    if (otherIntolerances.present) {
      map['other_intolerances'] = Variable<String>(otherIntolerances.value);
    }
    if (triggerTraits.present) {
      map['trigger_traits'] = Variable<String>(triggerTraits.value);
    }
    if (triggerFoodIds.present) {
      map['trigger_food_ids'] = Variable<String>(triggerFoodIds.value);
    }
    if (preferredFoodIds.present) {
      map['preferred_food_ids'] = Variable<String>(preferredFoodIds.value);
    }
    if (goals.present) {
      map['goals'] = Variable<String>(goals.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('nickname: $nickname, ')
          ..write('age: $age, ')
          ..write('heightCm: $heightCm, ')
          ..write('weightKg: $weightKg, ')
          ..write('dietaryPreferences: $dietaryPreferences, ')
          ..write('allergens: $allergens, ')
          ..write('otherIntolerances: $otherIntolerances, ')
          ..write('triggerTraits: $triggerTraits, ')
          ..write('triggerFoodIds: $triggerFoodIds, ')
          ..write('preferredFoodIds: $preferredFoodIds, ')
          ..write('goals: $goals, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings
    with TableInfo<$SettingsTable, SettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class SettingRow extends DataClass implements Insertable<SettingRow> {
  final String key;
  final String value;
  const SettingRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(key: Value(key), value: Value(value));
  }

  factory SettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  SettingRow copyWith({String? key, String? value}) =>
      SettingRow(key: key ?? this.key, value: value ?? this.value);
  SettingRow copyWithCompanion(SettingsCompanion data) {
    return SettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingRow &&
          other.key == this.key &&
          other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<SettingRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<SettingRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DismissedRecommendationsTable extends DismissedRecommendations
    with TableInfo<$DismissedRecommendationsTable, DismissedRecommendationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DismissedRecommendationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dismissedAtMeta = const VerificationMeta(
    'dismissedAt',
  );
  @override
  late final GeneratedColumn<DateTime> dismissedAt = GeneratedColumn<DateTime>(
    'dismissed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, dismissedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dismissed_recommendations';
  @override
  VerificationContext validateIntegrity(
    Insertable<DismissedRecommendationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('dismissed_at')) {
      context.handle(
        _dismissedAtMeta,
        dismissedAt.isAcceptableOrUnknown(
          data['dismissed_at']!,
          _dismissedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dismissedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  DismissedRecommendationRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DismissedRecommendationRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      dismissedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}dismissed_at'],
      )!,
    );
  }

  @override
  $DismissedRecommendationsTable createAlias(String alias) {
    return $DismissedRecommendationsTable(attachedDatabase, alias);
  }
}

class DismissedRecommendationRow extends DataClass
    implements Insertable<DismissedRecommendationRow> {
  final String key;
  final DateTime dismissedAt;
  const DismissedRecommendationRow({
    required this.key,
    required this.dismissedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['dismissed_at'] = Variable<DateTime>(dismissedAt);
    return map;
  }

  DismissedRecommendationsCompanion toCompanion(bool nullToAbsent) {
    return DismissedRecommendationsCompanion(
      key: Value(key),
      dismissedAt: Value(dismissedAt),
    );
  }

  factory DismissedRecommendationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DismissedRecommendationRow(
      key: serializer.fromJson<String>(json['key']),
      dismissedAt: serializer.fromJson<DateTime>(json['dismissedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'dismissedAt': serializer.toJson<DateTime>(dismissedAt),
    };
  }

  DismissedRecommendationRow copyWith({String? key, DateTime? dismissedAt}) =>
      DismissedRecommendationRow(
        key: key ?? this.key,
        dismissedAt: dismissedAt ?? this.dismissedAt,
      );
  DismissedRecommendationRow copyWithCompanion(
    DismissedRecommendationsCompanion data,
  ) {
    return DismissedRecommendationRow(
      key: data.key.present ? data.key.value : this.key,
      dismissedAt: data.dismissedAt.present
          ? data.dismissedAt.value
          : this.dismissedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DismissedRecommendationRow(')
          ..write('key: $key, ')
          ..write('dismissedAt: $dismissedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, dismissedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DismissedRecommendationRow &&
          other.key == this.key &&
          other.dismissedAt == this.dismissedAt);
}

class DismissedRecommendationsCompanion
    extends UpdateCompanion<DismissedRecommendationRow> {
  final Value<String> key;
  final Value<DateTime> dismissedAt;
  final Value<int> rowid;
  const DismissedRecommendationsCompanion({
    this.key = const Value.absent(),
    this.dismissedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DismissedRecommendationsCompanion.insert({
    required String key,
    required DateTime dismissedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       dismissedAt = Value(dismissedAt);
  static Insertable<DismissedRecommendationRow> custom({
    Expression<String>? key,
    Expression<DateTime>? dismissedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (dismissedAt != null) 'dismissed_at': dismissedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DismissedRecommendationsCompanion copyWith({
    Value<String>? key,
    Value<DateTime>? dismissedAt,
    Value<int>? rowid,
  }) {
    return DismissedRecommendationsCompanion(
      key: key ?? this.key,
      dismissedAt: dismissedAt ?? this.dismissedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (dismissedAt.present) {
      map['dismissed_at'] = Variable<DateTime>(dismissedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DismissedRecommendationsCompanion(')
          ..write('key: $key, ')
          ..write('dismissedAt: $dismissedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FoodsTable foods = $FoodsTable(this);
  late final $MealsTable meals = $MealsTable(this);
  late final $MealIngredientsTable mealIngredients = $MealIngredientsTable(
    this,
  );
  late final $SymptomTypesTable symptomTypes = $SymptomTypesTable(this);
  late final $SymptomEntriesTable symptomEntries = $SymptomEntriesTable(this);
  late final $RecipesTable recipes = $RecipesTable(this);
  late final $RecipeIngredientsTable recipeIngredients =
      $RecipeIngredientsTable(this);
  late final $RecipeUserDataTableTable recipeUserDataTable =
      $RecipeUserDataTableTable(this);
  late final $PlannedMealsTable plannedMeals = $PlannedMealsTable(this);
  late final $PlannedMealIngredientsTable plannedMealIngredients =
      $PlannedMealIngredientsTable(this);
  late final $ShoppingStatesTable shoppingStates = $ShoppingStatesTable(this);
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final $DismissedRecommendationsTable dismissedRecommendations =
      $DismissedRecommendationsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    foods,
    meals,
    mealIngredients,
    symptomTypes,
    symptomEntries,
    recipes,
    recipeIngredients,
    recipeUserDataTable,
    plannedMeals,
    plannedMealIngredients,
    shoppingStates,
    profiles,
    settings,
    dismissedRecommendations,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'meals',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('meal_ingredients', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'recipes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recipe_ingredients', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'recipes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recipe_user_data', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'planned_meals',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('planned_meal_ingredients', kind: UpdateKind.delete),
      ],
    ),
  ]);
}

typedef $$FoodsTableCreateCompanionBuilder = FoodsCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<double?> kcal,
  Value<double?> protein,
  Value<double?> carbs,
  Value<double?> sugars,
  Value<double?> fat,
  Value<double?> saturatedFat,
  Value<double?> fiber,
  Value<double?> salt,
  Value<double?> caffeine,
  required String name,
  Value<String> altNames,
  required String category,
  required String basis,
  Value<String> traits,
  Value<bool> traitsKnown,
  Value<double?> ph,
  Value<String> allergens,
  Value<double?> pieceGrams,
  Value<double?> density,
  Value<String> source,
  required String confidence,
  required bool isCustom,
  Value<bool> isFavorite,
  Value<int> rowid,
});
typedef $$FoodsTableUpdateCompanionBuilder = FoodsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<double?> kcal,
  Value<double?> protein,
  Value<double?> carbs,
  Value<double?> sugars,
  Value<double?> fat,
  Value<double?> saturatedFat,
  Value<double?> fiber,
  Value<double?> salt,
  Value<double?> caffeine,
  Value<String> name,
  Value<String> altNames,
  Value<String> category,
  Value<String> basis,
  Value<String> traits,
  Value<bool> traitsKnown,
  Value<double?> ph,
  Value<String> allergens,
  Value<double?> pieceGrams,
  Value<double?> density,
  Value<String> source,
  Value<String> confidence,
  Value<bool> isCustom,
  Value<bool> isFavorite,
  Value<int> rowid,
});

class $$FoodsTableFilterComposer extends Composer<_$AppDatabase, $FoodsTable> {
  $$FoodsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get protein => $composableBuilder(
    column: $table.protein,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbs => $composableBuilder(
    column: $table.carbs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sugars => $composableBuilder(
    column: $table.sugars,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fiber => $composableBuilder(
    column: $table.fiber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get caffeine => $composableBuilder(
    column: $table.caffeine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get altNames => $composableBuilder(
    column: $table.altNames,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get basis => $composableBuilder(
    column: $table.basis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get traits => $composableBuilder(
    column: $table.traits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get traitsKnown => $composableBuilder(
    column: $table.traitsKnown,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ph => $composableBuilder(
    column: $table.ph,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergens => $composableBuilder(
    column: $table.allergens,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pieceGrams => $composableBuilder(
    column: $table.pieceGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get density => $composableBuilder(
    column: $table.density,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FoodsTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodsTable> {
  $$FoodsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get protein => $composableBuilder(
    column: $table.protein,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbs => $composableBuilder(
    column: $table.carbs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sugars => $composableBuilder(
    column: $table.sugars,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fiber => $composableBuilder(
    column: $table.fiber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get caffeine => $composableBuilder(
    column: $table.caffeine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get altNames => $composableBuilder(
    column: $table.altNames,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get basis => $composableBuilder(
    column: $table.basis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get traits => $composableBuilder(
    column: $table.traits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get traitsKnown => $composableBuilder(
    column: $table.traitsKnown,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ph => $composableBuilder(
    column: $table.ph,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergens => $composableBuilder(
    column: $table.allergens,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pieceGrams => $composableBuilder(
    column: $table.pieceGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get density => $composableBuilder(
    column: $table.density,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FoodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodsTable> {
  $$FoodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<double> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<double> get protein =>
      $composableBuilder(column: $table.protein, builder: (column) => column);

  GeneratedColumn<double> get carbs =>
      $composableBuilder(column: $table.carbs, builder: (column) => column);

  GeneratedColumn<double> get sugars =>
      $composableBuilder(column: $table.sugars, builder: (column) => column);

  GeneratedColumn<double> get fat =>
      $composableBuilder(column: $table.fat, builder: (column) => column);

  GeneratedColumn<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fiber =>
      $composableBuilder(column: $table.fiber, builder: (column) => column);

  GeneratedColumn<double> get salt =>
      $composableBuilder(column: $table.salt, builder: (column) => column);

  GeneratedColumn<double> get caffeine =>
      $composableBuilder(column: $table.caffeine, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get altNames =>
      $composableBuilder(column: $table.altNames, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get basis =>
      $composableBuilder(column: $table.basis, builder: (column) => column);

  GeneratedColumn<String> get traits =>
      $composableBuilder(column: $table.traits, builder: (column) => column);

  GeneratedColumn<bool> get traitsKnown => $composableBuilder(
    column: $table.traitsKnown,
    builder: (column) => column,
  );

  GeneratedColumn<double> get ph =>
      $composableBuilder(column: $table.ph, builder: (column) => column);

  GeneratedColumn<String> get allergens =>
      $composableBuilder(column: $table.allergens, builder: (column) => column);

  GeneratedColumn<double> get pieceGrams => $composableBuilder(
    column: $table.pieceGrams,
    builder: (column) => column,
  );

  GeneratedColumn<double> get density =>
      $composableBuilder(column: $table.density, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );
}

class $$FoodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodsTable,
          FoodRow,
          $$FoodsTableFilterComposer,
          $$FoodsTableOrderingComposer,
          $$FoodsTableAnnotationComposer,
          $$FoodsTableCreateCompanionBuilder,
          $$FoodsTableUpdateCompanionBuilder,
          (FoodRow, BaseReferences<_$AppDatabase, $FoodsTable, FoodRow>),
          FoodRow,
          PrefetchHooks Function()
        > {
  $$FoodsTableTableManager(_$AppDatabase db, $FoodsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<double?> kcal = const Value.absent(),
                Value<double?> protein = const Value.absent(),
                Value<double?> carbs = const Value.absent(),
                Value<double?> sugars = const Value.absent(),
                Value<double?> fat = const Value.absent(),
                Value<double?> saturatedFat = const Value.absent(),
                Value<double?> fiber = const Value.absent(),
                Value<double?> salt = const Value.absent(),
                Value<double?> caffeine = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> altNames = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> basis = const Value.absent(),
                Value<String> traits = const Value.absent(),
                Value<bool> traitsKnown = const Value.absent(),
                Value<double?> ph = const Value.absent(),
                Value<String> allergens = const Value.absent(),
                Value<double?> pieceGrams = const Value.absent(),
                Value<double?> density = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> confidence = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                kcal: kcal,
                protein: protein,
                carbs: carbs,
                sugars: sugars,
                fat: fat,
                saturatedFat: saturatedFat,
                fiber: fiber,
                salt: salt,
                caffeine: caffeine,
                name: name,
                altNames: altNames,
                category: category,
                basis: basis,
                traits: traits,
                traitsKnown: traitsKnown,
                ph: ph,
                allergens: allergens,
                pieceGrams: pieceGrams,
                density: density,
                source: source,
                confidence: confidence,
                isCustom: isCustom,
                isFavorite: isFavorite,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<double?> kcal = const Value.absent(),
                Value<double?> protein = const Value.absent(),
                Value<double?> carbs = const Value.absent(),
                Value<double?> sugars = const Value.absent(),
                Value<double?> fat = const Value.absent(),
                Value<double?> saturatedFat = const Value.absent(),
                Value<double?> fiber = const Value.absent(),
                Value<double?> salt = const Value.absent(),
                Value<double?> caffeine = const Value.absent(),
                required String name,
                Value<String> altNames = const Value.absent(),
                required String category,
                required String basis,
                Value<String> traits = const Value.absent(),
                Value<bool> traitsKnown = const Value.absent(),
                Value<double?> ph = const Value.absent(),
                Value<String> allergens = const Value.absent(),
                Value<double?> pieceGrams = const Value.absent(),
                Value<double?> density = const Value.absent(),
                Value<String> source = const Value.absent(),
                required String confidence,
                required bool isCustom,
                Value<bool> isFavorite = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                kcal: kcal,
                protein: protein,
                carbs: carbs,
                sugars: sugars,
                fat: fat,
                saturatedFat: saturatedFat,
                fiber: fiber,
                salt: salt,
                caffeine: caffeine,
                name: name,
                altNames: altNames,
                category: category,
                basis: basis,
                traits: traits,
                traitsKnown: traitsKnown,
                ph: ph,
                allergens: allergens,
                pieceGrams: pieceGrams,
                density: density,
                source: source,
                confidence: confidence,
                isCustom: isCustom,
                isFavorite: isFavorite,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FoodsTable, FoodRow>(table),
                  BaseReferences<_$AppDatabase, $FoodsTable, FoodRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FoodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodsTable,
      FoodRow,
      $$FoodsTableFilterComposer,
      $$FoodsTableOrderingComposer,
      $$FoodsTableAnnotationComposer,
      $$FoodsTableCreateCompanionBuilder,
      $$FoodsTableUpdateCompanionBuilder,
      (FoodRow, BaseReferences<_$AppDatabase, $FoodsTable, FoodRow>),
      FoodRow,
      PrefetchHooks Function()
    >;
typedef $$MealsTableCreateCompanionBuilder = MealsCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String name,
  required DateTime consumedAt,
  required String category,
  required String portionSize,
  Value<String?> preparationMethod,
  Value<String?> photoPath,
  Value<String> notes,
  Value<String?> recipeId,
  required String source,
  Value<String?> recognition,
  Value<bool> isDemo,
  Value<int> rowid,
});
typedef $$MealsTableUpdateCompanionBuilder = MealsCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> name,
  Value<DateTime> consumedAt,
  Value<String> category,
  Value<String> portionSize,
  Value<String?> preparationMethod,
  Value<String?> photoPath,
  Value<String> notes,
  Value<String?> recipeId,
  Value<String> source,
  Value<String?> recognition,
  Value<bool> isDemo,
  Value<int> rowid,
});

final class $$MealsTableReferences
    extends BaseReferences<_$AppDatabase, $MealsTable, MealRow> {
  $$MealsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MealIngredientsTable, List<MealIngredientRow>>
  _mealIngredientsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mealIngredients,
    aliasName: 'meals__id__meal_ingredients__meal_id',
  );

  $$MealIngredientsTableProcessedTableManager get mealIngredientsRefs {
    final manager = $$MealIngredientsTableTableManager(
      $_db,
      $_db.mealIngredients,
    ).filter((f) => f.mealId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _mealIngredientsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MealsTableFilterComposer extends Composer<_$AppDatabase, $MealsTable> {
  $$MealsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get consumedAt => $composableBuilder(
    column: $table.consumedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get portionSize => $composableBuilder(
    column: $table.portionSize,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preparationMethod => $composableBuilder(
    column: $table.preparationMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recipeId => $composableBuilder(
    column: $table.recipeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recognition => $composableBuilder(
    column: $table.recognition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDemo => $composableBuilder(
    column: $table.isDemo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> mealIngredientsRefs(
    Expression<bool> Function($$MealIngredientsTableFilterComposer f) f,
  ) {
    final $$MealIngredientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealIngredients,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealIngredientsTableFilterComposer(
            $db: $db,
            $table: $db.mealIngredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MealsTableOrderingComposer
    extends Composer<_$AppDatabase, $MealsTable> {
  $$MealsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get consumedAt => $composableBuilder(
    column: $table.consumedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get portionSize => $composableBuilder(
    column: $table.portionSize,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preparationMethod => $composableBuilder(
    column: $table.preparationMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recipeId => $composableBuilder(
    column: $table.recipeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recognition => $composableBuilder(
    column: $table.recognition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDemo => $composableBuilder(
    column: $table.isDemo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MealsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealsTable> {
  $$MealsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get consumedAt => $composableBuilder(
    column: $table.consumedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get portionSize => $composableBuilder(
    column: $table.portionSize,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preparationMethod => $composableBuilder(
    column: $table.preparationMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get recipeId =>
      $composableBuilder(column: $table.recipeId, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get recognition => $composableBuilder(
    column: $table.recognition,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDemo =>
      $composableBuilder(column: $table.isDemo, builder: (column) => column);

  Expression<T> mealIngredientsRefs<T extends Object>(
    Expression<T> Function($$MealIngredientsTableAnnotationComposer a) f,
  ) {
    final $$MealIngredientsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealIngredients,
      getReferencedColumn: (t) => t.mealId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealIngredientsTableAnnotationComposer(
            $db: $db,
            $table: $db.mealIngredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MealsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealsTable,
          MealRow,
          $$MealsTableFilterComposer,
          $$MealsTableOrderingComposer,
          $$MealsTableAnnotationComposer,
          $$MealsTableCreateCompanionBuilder,
          $$MealsTableUpdateCompanionBuilder,
          (MealRow, $$MealsTableReferences),
          MealRow,
          PrefetchHooks Function({bool mealIngredientsRefs})
        > {
  $$MealsTableTableManager(_$AppDatabase db, $MealsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> consumedAt = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> portionSize = const Value.absent(),
                Value<String?> preparationMethod = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String?> recipeId = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String?> recognition = const Value.absent(),
                Value<bool> isDemo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                name: name,
                consumedAt: consumedAt,
                category: category,
                portionSize: portionSize,
                preparationMethod: preparationMethod,
                photoPath: photoPath,
                notes: notes,
                recipeId: recipeId,
                source: source,
                recognition: recognition,
                isDemo: isDemo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String name,
                required DateTime consumedAt,
                required String category,
                required String portionSize,
                Value<String?> preparationMethod = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String?> recipeId = const Value.absent(),
                required String source,
                Value<String?> recognition = const Value.absent(),
                Value<bool> isDemo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                name: name,
                consumedAt: consumedAt,
                category: category,
                portionSize: portionSize,
                preparationMethod: preparationMethod,
                photoPath: photoPath,
                notes: notes,
                recipeId: recipeId,
                source: source,
                recognition: recognition,
                isDemo: isDemo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealsTable, MealRow>(table),
                  $$MealsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealIngredientsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (mealIngredientsRefs) db.mealIngredients,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (mealIngredientsRefs)
                    await $_getPrefetchedDataByColumns<
                      MealRow,
                      $MealsTable,
                      MealIngredientRow,
                      $MealIngredientsTable
                    >(
                      currentTable: table,
                      referencedTable: $$MealsTableReferences
                          ._mealIngredientsRefsTable(db),
                      managerFromTypedResult: (p0) => $$MealsTableReferences(
                        db,
                        table,
                        p0,
                      ).mealIngredientsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'meal_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MealsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealsTable,
      MealRow,
      $$MealsTableFilterComposer,
      $$MealsTableOrderingComposer,
      $$MealsTableAnnotationComposer,
      $$MealsTableCreateCompanionBuilder,
      $$MealsTableUpdateCompanionBuilder,
      (MealRow, $$MealsTableReferences),
      MealRow,
      PrefetchHooks Function({bool mealIngredientsRefs})
    >;
typedef $$MealIngredientsTableCreateCompanionBuilder =
    MealIngredientsCompanion Function({
      required String id,
      required int position,
      Value<String?> foodId,
      required String name,
      Value<double?> amount,
      required String unit,
      Value<double?> baseAmount,
      Value<String> traits,
      Value<bool> traitsKnown,
      Value<String> allergens,
      Value<bool> isUncertain,
      Value<double?> kcal,
      Value<double?> protein,
      Value<double?> carbs,
      Value<double?> sugars,
      Value<double?> fat,
      Value<double?> saturatedFat,
      Value<double?> fiber,
      Value<double?> salt,
      Value<double?> caffeine,
      required String mealId,
      Value<int> rowid,
    });
typedef $$MealIngredientsTableUpdateCompanionBuilder =
    MealIngredientsCompanion Function({
      Value<String> id,
      Value<int> position,
      Value<String?> foodId,
      Value<String> name,
      Value<double?> amount,
      Value<String> unit,
      Value<double?> baseAmount,
      Value<String> traits,
      Value<bool> traitsKnown,
      Value<String> allergens,
      Value<bool> isUncertain,
      Value<double?> kcal,
      Value<double?> protein,
      Value<double?> carbs,
      Value<double?> sugars,
      Value<double?> fat,
      Value<double?> saturatedFat,
      Value<double?> fiber,
      Value<double?> salt,
      Value<double?> caffeine,
      Value<String> mealId,
      Value<int> rowid,
    });

final class $$MealIngredientsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MealIngredientsTable,
          MealIngredientRow
        > {
  $$MealIngredientsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MealsTable _mealIdTable(_$AppDatabase db) =>
      db.meals.createAlias('meal_ingredients__meal_id__meals__id');

  $$MealsTableProcessedTableManager get mealId {
    final $_column = $_itemColumn<String>('meal_id')!;

    final manager = $$MealsTableTableManager(
      $_db,
      $_db.meals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mealIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MealIngredientsTableFilterComposer
    extends Composer<_$AppDatabase, $MealIngredientsTable> {
  $$MealIngredientsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get baseAmount => $composableBuilder(
    column: $table.baseAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get traits => $composableBuilder(
    column: $table.traits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get traitsKnown => $composableBuilder(
    column: $table.traitsKnown,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergens => $composableBuilder(
    column: $table.allergens,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUncertain => $composableBuilder(
    column: $table.isUncertain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get protein => $composableBuilder(
    column: $table.protein,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbs => $composableBuilder(
    column: $table.carbs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sugars => $composableBuilder(
    column: $table.sugars,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fiber => $composableBuilder(
    column: $table.fiber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get caffeine => $composableBuilder(
    column: $table.caffeine,
    builder: (column) => ColumnFilters(column),
  );

  $$MealsTableFilterComposer get mealId {
    final $$MealsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.meals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableFilterComposer(
            $db: $db,
            $table: $db.meals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealIngredientsTableOrderingComposer
    extends Composer<_$AppDatabase, $MealIngredientsTable> {
  $$MealIngredientsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get baseAmount => $composableBuilder(
    column: $table.baseAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get traits => $composableBuilder(
    column: $table.traits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get traitsKnown => $composableBuilder(
    column: $table.traitsKnown,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergens => $composableBuilder(
    column: $table.allergens,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUncertain => $composableBuilder(
    column: $table.isUncertain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get protein => $composableBuilder(
    column: $table.protein,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbs => $composableBuilder(
    column: $table.carbs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sugars => $composableBuilder(
    column: $table.sugars,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fiber => $composableBuilder(
    column: $table.fiber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get caffeine => $composableBuilder(
    column: $table.caffeine,
    builder: (column) => ColumnOrderings(column),
  );

  $$MealsTableOrderingComposer get mealId {
    final $$MealsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.meals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableOrderingComposer(
            $db: $db,
            $table: $db.meals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealIngredientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealIngredientsTable> {
  $$MealIngredientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get foodId =>
      $composableBuilder(column: $table.foodId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<double> get baseAmount => $composableBuilder(
    column: $table.baseAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get traits =>
      $composableBuilder(column: $table.traits, builder: (column) => column);

  GeneratedColumn<bool> get traitsKnown => $composableBuilder(
    column: $table.traitsKnown,
    builder: (column) => column,
  );

  GeneratedColumn<String> get allergens =>
      $composableBuilder(column: $table.allergens, builder: (column) => column);

  GeneratedColumn<bool> get isUncertain => $composableBuilder(
    column: $table.isUncertain,
    builder: (column) => column,
  );

  GeneratedColumn<double> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<double> get protein =>
      $composableBuilder(column: $table.protein, builder: (column) => column);

  GeneratedColumn<double> get carbs =>
      $composableBuilder(column: $table.carbs, builder: (column) => column);

  GeneratedColumn<double> get sugars =>
      $composableBuilder(column: $table.sugars, builder: (column) => column);

  GeneratedColumn<double> get fat =>
      $composableBuilder(column: $table.fat, builder: (column) => column);

  GeneratedColumn<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fiber =>
      $composableBuilder(column: $table.fiber, builder: (column) => column);

  GeneratedColumn<double> get salt =>
      $composableBuilder(column: $table.salt, builder: (column) => column);

  GeneratedColumn<double> get caffeine =>
      $composableBuilder(column: $table.caffeine, builder: (column) => column);

  $$MealsTableAnnotationComposer get mealId {
    final $$MealsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealId,
      referencedTable: $db.meals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealsTableAnnotationComposer(
            $db: $db,
            $table: $db.meals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealIngredientsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealIngredientsTable,
          MealIngredientRow,
          $$MealIngredientsTableFilterComposer,
          $$MealIngredientsTableOrderingComposer,
          $$MealIngredientsTableAnnotationComposer,
          $$MealIngredientsTableCreateCompanionBuilder,
          $$MealIngredientsTableUpdateCompanionBuilder,
          (MealIngredientRow, $$MealIngredientsTableReferences),
          MealIngredientRow,
          PrefetchHooks Function({bool mealId})
        > {
  $$MealIngredientsTableTableManager(
    _$AppDatabase db,
    $MealIngredientsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealIngredientsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealIngredientsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealIngredientsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String?> foodId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<double?> baseAmount = const Value.absent(),
                Value<String> traits = const Value.absent(),
                Value<bool> traitsKnown = const Value.absent(),
                Value<String> allergens = const Value.absent(),
                Value<bool> isUncertain = const Value.absent(),
                Value<double?> kcal = const Value.absent(),
                Value<double?> protein = const Value.absent(),
                Value<double?> carbs = const Value.absent(),
                Value<double?> sugars = const Value.absent(),
                Value<double?> fat = const Value.absent(),
                Value<double?> saturatedFat = const Value.absent(),
                Value<double?> fiber = const Value.absent(),
                Value<double?> salt = const Value.absent(),
                Value<double?> caffeine = const Value.absent(),
                Value<String> mealId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealIngredientsCompanion(
                id: id,
                position: position,
                foodId: foodId,
                name: name,
                amount: amount,
                unit: unit,
                baseAmount: baseAmount,
                traits: traits,
                traitsKnown: traitsKnown,
                allergens: allergens,
                isUncertain: isUncertain,
                kcal: kcal,
                protein: protein,
                carbs: carbs,
                sugars: sugars,
                fat: fat,
                saturatedFat: saturatedFat,
                fiber: fiber,
                salt: salt,
                caffeine: caffeine,
                mealId: mealId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int position,
                Value<String?> foodId = const Value.absent(),
                required String name,
                Value<double?> amount = const Value.absent(),
                required String unit,
                Value<double?> baseAmount = const Value.absent(),
                Value<String> traits = const Value.absent(),
                Value<bool> traitsKnown = const Value.absent(),
                Value<String> allergens = const Value.absent(),
                Value<bool> isUncertain = const Value.absent(),
                Value<double?> kcal = const Value.absent(),
                Value<double?> protein = const Value.absent(),
                Value<double?> carbs = const Value.absent(),
                Value<double?> sugars = const Value.absent(),
                Value<double?> fat = const Value.absent(),
                Value<double?> saturatedFat = const Value.absent(),
                Value<double?> fiber = const Value.absent(),
                Value<double?> salt = const Value.absent(),
                Value<double?> caffeine = const Value.absent(),
                required String mealId,
                Value<int> rowid = const Value.absent(),
              }) => MealIngredientsCompanion.insert(
                id: id,
                position: position,
                foodId: foodId,
                name: name,
                amount: amount,
                unit: unit,
                baseAmount: baseAmount,
                traits: traits,
                traitsKnown: traitsKnown,
                allergens: allergens,
                isUncertain: isUncertain,
                kcal: kcal,
                protein: protein,
                carbs: carbs,
                sugars: sugars,
                fat: fat,
                saturatedFat: saturatedFat,
                fiber: fiber,
                salt: salt,
                caffeine: caffeine,
                mealId: mealId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealIngredientsTable, MealIngredientRow>(table),
                  $$MealIngredientsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({mealId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (mealId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.mealId,
                        referencedTable: $$MealIngredientsTableReferences
                            ._mealIdTable(db),
                        referencedColumn: $$MealIngredientsTableReferences
                            ._mealIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MealIngredientsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealIngredientsTable,
      MealIngredientRow,
      $$MealIngredientsTableFilterComposer,
      $$MealIngredientsTableOrderingComposer,
      $$MealIngredientsTableAnnotationComposer,
      $$MealIngredientsTableCreateCompanionBuilder,
      $$MealIngredientsTableUpdateCompanionBuilder,
      (MealIngredientRow, $$MealIngredientsTableReferences),
      MealIngredientRow,
      PrefetchHooks Function({bool mealId})
    >;
typedef $$SymptomTypesTableCreateCompanionBuilder =
    SymptomTypesCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String name,
      required bool isCustom,
      Value<bool> isEnabled,
      required int sortOrder,
      Value<int> rowid,
    });
typedef $$SymptomTypesTableUpdateCompanionBuilder =
    SymptomTypesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> name,
      Value<bool> isCustom,
      Value<bool> isEnabled,
      Value<int> sortOrder,
      Value<int> rowid,
    });

class $$SymptomTypesTableFilterComposer
    extends Composer<_$AppDatabase, $SymptomTypesTable> {
  $$SymptomTypesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SymptomTypesTableOrderingComposer
    extends Composer<_$AppDatabase, $SymptomTypesTable> {
  $$SymptomTypesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SymptomTypesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SymptomTypesTable> {
  $$SymptomTypesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$SymptomTypesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SymptomTypesTable,
          SymptomTypeRow,
          $$SymptomTypesTableFilterComposer,
          $$SymptomTypesTableOrderingComposer,
          $$SymptomTypesTableAnnotationComposer,
          $$SymptomTypesTableCreateCompanionBuilder,
          $$SymptomTypesTableUpdateCompanionBuilder,
          (
            SymptomTypeRow,
            BaseReferences<_$AppDatabase, $SymptomTypesTable, SymptomTypeRow>,
          ),
          SymptomTypeRow,
          PrefetchHooks Function()
        > {
  $$SymptomTypesTableTableManager(_$AppDatabase db, $SymptomTypesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SymptomTypesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SymptomTypesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SymptomTypesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SymptomTypesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                name: name,
                isCustom: isCustom,
                isEnabled: isEnabled,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String name,
                required bool isCustom,
                Value<bool> isEnabled = const Value.absent(),
                required int sortOrder,
                Value<int> rowid = const Value.absent(),
              }) => SymptomTypesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                name: name,
                isCustom: isCustom,
                isEnabled: isEnabled,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SymptomTypesTable, SymptomTypeRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SymptomTypesTable,
                    SymptomTypeRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SymptomTypesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SymptomTypesTable,
      SymptomTypeRow,
      $$SymptomTypesTableFilterComposer,
      $$SymptomTypesTableOrderingComposer,
      $$SymptomTypesTableAnnotationComposer,
      $$SymptomTypesTableCreateCompanionBuilder,
      $$SymptomTypesTableUpdateCompanionBuilder,
      (
        SymptomTypeRow,
        BaseReferences<_$AppDatabase, $SymptomTypesTable, SymptomTypeRow>,
      ),
      SymptomTypeRow,
      PrefetchHooks Function()
    >;
typedef $$SymptomEntriesTableCreateCompanionBuilder =
    SymptomEntriesCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String typeId,
      required String typeName,
      required int intensity,
      required DateTime startedAt,
      Value<int?> durationMinutes,
      Value<String> notes,
      Value<String> medication,
      Value<String?> reliefAfterMedication,
      Value<int?> stress,
      Value<int?> sleepQuality,
      Value<String?> activity,
      Value<String?> position,
      Value<DateTime?> lastMealAt,
      Value<DateTime?> bedtimeAt,
      Value<double?> sleepHours,
      Value<bool> isDemo,
      Value<int> rowid,
    });
typedef $$SymptomEntriesTableUpdateCompanionBuilder =
    SymptomEntriesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> typeId,
      Value<String> typeName,
      Value<int> intensity,
      Value<DateTime> startedAt,
      Value<int?> durationMinutes,
      Value<String> notes,
      Value<String> medication,
      Value<String?> reliefAfterMedication,
      Value<int?> stress,
      Value<int?> sleepQuality,
      Value<String?> activity,
      Value<String?> position,
      Value<DateTime?> lastMealAt,
      Value<DateTime?> bedtimeAt,
      Value<double?> sleepHours,
      Value<bool> isDemo,
      Value<int> rowid,
    });

class $$SymptomEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $SymptomEntriesTable> {
  $$SymptomEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeId => $composableBuilder(
    column: $table.typeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get typeName => $composableBuilder(
    column: $table.typeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medication => $composableBuilder(
    column: $table.medication,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reliefAfterMedication => $composableBuilder(
    column: $table.reliefAfterMedication,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stress => $composableBuilder(
    column: $table.stress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sleepQuality => $composableBuilder(
    column: $table.sleepQuality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activity => $composableBuilder(
    column: $table.activity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastMealAt => $composableBuilder(
    column: $table.lastMealAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get bedtimeAt => $composableBuilder(
    column: $table.bedtimeAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDemo => $composableBuilder(
    column: $table.isDemo,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SymptomEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SymptomEntriesTable> {
  $$SymptomEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeId => $composableBuilder(
    column: $table.typeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get typeName => $composableBuilder(
    column: $table.typeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intensity => $composableBuilder(
    column: $table.intensity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medication => $composableBuilder(
    column: $table.medication,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reliefAfterMedication => $composableBuilder(
    column: $table.reliefAfterMedication,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stress => $composableBuilder(
    column: $table.stress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sleepQuality => $composableBuilder(
    column: $table.sleepQuality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activity => $composableBuilder(
    column: $table.activity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastMealAt => $composableBuilder(
    column: $table.lastMealAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get bedtimeAt => $composableBuilder(
    column: $table.bedtimeAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDemo => $composableBuilder(
    column: $table.isDemo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SymptomEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SymptomEntriesTable> {
  $$SymptomEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get typeId =>
      $composableBuilder(column: $table.typeId, builder: (column) => column);

  GeneratedColumn<String> get typeName =>
      $composableBuilder(column: $table.typeName, builder: (column) => column);

  GeneratedColumn<int> get intensity =>
      $composableBuilder(column: $table.intensity, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get durationMinutes => $composableBuilder(
    column: $table.durationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get medication => $composableBuilder(
    column: $table.medication,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reliefAfterMedication => $composableBuilder(
    column: $table.reliefAfterMedication,
    builder: (column) => column,
  );

  GeneratedColumn<int> get stress =>
      $composableBuilder(column: $table.stress, builder: (column) => column);

  GeneratedColumn<int> get sleepQuality => $composableBuilder(
    column: $table.sleepQuality,
    builder: (column) => column,
  );

  GeneratedColumn<String> get activity =>
      $composableBuilder(column: $table.activity, builder: (column) => column);

  GeneratedColumn<String> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<DateTime> get lastMealAt => $composableBuilder(
    column: $table.lastMealAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get bedtimeAt =>
      $composableBuilder(column: $table.bedtimeAt, builder: (column) => column);

  GeneratedColumn<double> get sleepHours => $composableBuilder(
    column: $table.sleepHours,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDemo =>
      $composableBuilder(column: $table.isDemo, builder: (column) => column);
}

class $$SymptomEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SymptomEntriesTable,
          SymptomEntryRow,
          $$SymptomEntriesTableFilterComposer,
          $$SymptomEntriesTableOrderingComposer,
          $$SymptomEntriesTableAnnotationComposer,
          $$SymptomEntriesTableCreateCompanionBuilder,
          $$SymptomEntriesTableUpdateCompanionBuilder,
          (
            SymptomEntryRow,
            BaseReferences<
              _$AppDatabase,
              $SymptomEntriesTable,
              SymptomEntryRow
            >,
          ),
          SymptomEntryRow,
          PrefetchHooks Function()
        > {
  $$SymptomEntriesTableTableManager(
    _$AppDatabase db,
    $SymptomEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SymptomEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SymptomEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SymptomEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> typeId = const Value.absent(),
                Value<String> typeName = const Value.absent(),
                Value<int> intensity = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<int?> durationMinutes = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> medication = const Value.absent(),
                Value<String?> reliefAfterMedication = const Value.absent(),
                Value<int?> stress = const Value.absent(),
                Value<int?> sleepQuality = const Value.absent(),
                Value<String?> activity = const Value.absent(),
                Value<String?> position = const Value.absent(),
                Value<DateTime?> lastMealAt = const Value.absent(),
                Value<DateTime?> bedtimeAt = const Value.absent(),
                Value<double?> sleepHours = const Value.absent(),
                Value<bool> isDemo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SymptomEntriesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                typeId: typeId,
                typeName: typeName,
                intensity: intensity,
                startedAt: startedAt,
                durationMinutes: durationMinutes,
                notes: notes,
                medication: medication,
                reliefAfterMedication: reliefAfterMedication,
                stress: stress,
                sleepQuality: sleepQuality,
                activity: activity,
                position: position,
                lastMealAt: lastMealAt,
                bedtimeAt: bedtimeAt,
                sleepHours: sleepHours,
                isDemo: isDemo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String typeId,
                required String typeName,
                required int intensity,
                required DateTime startedAt,
                Value<int?> durationMinutes = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> medication = const Value.absent(),
                Value<String?> reliefAfterMedication = const Value.absent(),
                Value<int?> stress = const Value.absent(),
                Value<int?> sleepQuality = const Value.absent(),
                Value<String?> activity = const Value.absent(),
                Value<String?> position = const Value.absent(),
                Value<DateTime?> lastMealAt = const Value.absent(),
                Value<DateTime?> bedtimeAt = const Value.absent(),
                Value<double?> sleepHours = const Value.absent(),
                Value<bool> isDemo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SymptomEntriesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                typeId: typeId,
                typeName: typeName,
                intensity: intensity,
                startedAt: startedAt,
                durationMinutes: durationMinutes,
                notes: notes,
                medication: medication,
                reliefAfterMedication: reliefAfterMedication,
                stress: stress,
                sleepQuality: sleepQuality,
                activity: activity,
                position: position,
                lastMealAt: lastMealAt,
                bedtimeAt: bedtimeAt,
                sleepHours: sleepHours,
                isDemo: isDemo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SymptomEntriesTable, SymptomEntryRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SymptomEntriesTable,
                    SymptomEntryRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SymptomEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SymptomEntriesTable,
      SymptomEntryRow,
      $$SymptomEntriesTableFilterComposer,
      $$SymptomEntriesTableOrderingComposer,
      $$SymptomEntriesTableAnnotationComposer,
      $$SymptomEntriesTableCreateCompanionBuilder,
      $$SymptomEntriesTableUpdateCompanionBuilder,
      (
        SymptomEntryRow,
        BaseReferences<_$AppDatabase, $SymptomEntriesTable, SymptomEntryRow>,
      ),
      SymptomEntryRow,
      PrefetchHooks Function()
    >;
typedef $$RecipesTableCreateCompanionBuilder = RecipesCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String title,
  Value<String> description,
  Value<String?> imagePath,
  Value<String> steps,
  Value<int?> preparationMinutes,
  Value<String?> preparationMethod,
  required int servings,
  required String category,
  Value<String> author,
  Value<double?> rating,
  Value<int> likesCount,
  required bool isCustom,
  Value<int> rowid,
});
typedef $$RecipesTableUpdateCompanionBuilder = RecipesCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> title,
  Value<String> description,
  Value<String?> imagePath,
  Value<String> steps,
  Value<int?> preparationMinutes,
  Value<String?> preparationMethod,
  Value<int> servings,
  Value<String> category,
  Value<String> author,
  Value<double?> rating,
  Value<int> likesCount,
  Value<bool> isCustom,
  Value<int> rowid,
});

final class $$RecipesTableReferences
    extends BaseReferences<_$AppDatabase, $RecipesTable, RecipeRow> {
  $$RecipesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RecipeIngredientsTable, List<RecipeIngredientRow>>
  _recipeIngredientsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recipeIngredients,
        aliasName: 'recipes__id__recipe_ingredients__recipe_id',
      );

  $$RecipeIngredientsTableProcessedTableManager get recipeIngredientsRefs {
    final manager = $$RecipeIngredientsTableTableManager(
      $_db,
      $_db.recipeIngredients,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recipeIngredientsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RecipeUserDataTableTable, List<RecipeUserDataRow>>
  _recipeUserDataTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.recipeUserDataTable,
        aliasName: 'recipes__id__recipe_user_data__recipe_id',
      );

  $$RecipeUserDataTableTableProcessedTableManager get recipeUserDataTableRefs {
    final manager = $$RecipeUserDataTableTableTableManager(
      $_db,
      $_db.recipeUserDataTable,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _recipeUserDataTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RecipesTableFilterComposer
    extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get preparationMinutes => $composableBuilder(
    column: $table.preparationMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preparationMethod => $composableBuilder(
    column: $table.preparationMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get likesCount => $composableBuilder(
    column: $table.likesCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> recipeIngredientsRefs(
    Expression<bool> Function($$RecipeIngredientsTableFilterComposer f) f,
  ) {
    final $$RecipeIngredientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeIngredients,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeIngredientsTableFilterComposer(
            $db: $db,
            $table: $db.recipeIngredients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recipeUserDataTableRefs(
    Expression<bool> Function($$RecipeUserDataTableTableFilterComposer f) f,
  ) {
    final $$RecipeUserDataTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeUserDataTable,
      getReferencedColumn: (t) => t.recipeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipeUserDataTableTableFilterComposer(
            $db: $db,
            $table: $db.recipeUserDataTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RecipesTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get preparationMinutes => $composableBuilder(
    column: $table.preparationMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preparationMethod => $composableBuilder(
    column: $table.preparationMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get author => $composableBuilder(
    column: $table.author,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get likesCount => $composableBuilder(
    column: $table.likesCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecipesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<String> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);

  GeneratedColumn<int> get preparationMinutes => $composableBuilder(
    column: $table.preparationMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preparationMethod => $composableBuilder(
    column: $table.preparationMethod,
    builder: (column) => column,
  );

  GeneratedColumn<int> get servings =>
      $composableBuilder(column: $table.servings, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get author =>
      $composableBuilder(column: $table.author, builder: (column) => column);

  GeneratedColumn<double> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<int> get likesCount => $composableBuilder(
    column: $table.likesCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  Expression<T> recipeIngredientsRefs<T extends Object>(
    Expression<T> Function($$RecipeIngredientsTableAnnotationComposer a) f,
  ) {
    final $$RecipeIngredientsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recipeIngredients,
          getReferencedColumn: (t) => t.recipeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecipeIngredientsTableAnnotationComposer(
                $db: $db,
                $table: $db.recipeIngredients,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> recipeUserDataTableRefs<T extends Object>(
    Expression<T> Function($$RecipeUserDataTableTableAnnotationComposer a) f,
  ) {
    final $$RecipeUserDataTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.recipeUserDataTable,
          getReferencedColumn: (t) => t.recipeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$RecipeUserDataTableTableAnnotationComposer(
                $db: $db,
                $table: $db.recipeUserDataTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$RecipesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipesTable,
          RecipeRow,
          $$RecipesTableFilterComposer,
          $$RecipesTableOrderingComposer,
          $$RecipesTableAnnotationComposer,
          $$RecipesTableCreateCompanionBuilder,
          $$RecipesTableUpdateCompanionBuilder,
          (RecipeRow, $$RecipesTableReferences),
          RecipeRow,
          PrefetchHooks Function({
            bool recipeIngredientsRefs,
            bool recipeUserDataTableRefs,
          })
        > {
  $$RecipesTableTableManager(_$AppDatabase db, $RecipesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<String> steps = const Value.absent(),
                Value<int?> preparationMinutes = const Value.absent(),
                Value<String?> preparationMethod = const Value.absent(),
                Value<int> servings = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> author = const Value.absent(),
                Value<double?> rating = const Value.absent(),
                Value<int> likesCount = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                title: title,
                description: description,
                imagePath: imagePath,
                steps: steps,
                preparationMinutes: preparationMinutes,
                preparationMethod: preparationMethod,
                servings: servings,
                category: category,
                author: author,
                rating: rating,
                likesCount: likesCount,
                isCustom: isCustom,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String title,
                Value<String> description = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<String> steps = const Value.absent(),
                Value<int?> preparationMinutes = const Value.absent(),
                Value<String?> preparationMethod = const Value.absent(),
                required int servings,
                required String category,
                Value<String> author = const Value.absent(),
                Value<double?> rating = const Value.absent(),
                Value<int> likesCount = const Value.absent(),
                required bool isCustom,
                Value<int> rowid = const Value.absent(),
              }) => RecipesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                title: title,
                description: description,
                imagePath: imagePath,
                steps: steps,
                preparationMinutes: preparationMinutes,
                preparationMethod: preparationMethod,
                servings: servings,
                category: category,
                author: author,
                rating: rating,
                likesCount: likesCount,
                isCustom: isCustom,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecipesTable, RecipeRow>(table),
                  $$RecipesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                recipeIngredientsRefs = false,
                recipeUserDataTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (recipeIngredientsRefs) db.recipeIngredients,
                    if (recipeUserDataTableRefs) db.recipeUserDataTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (recipeIngredientsRefs)
                        await $_getPrefetchedDataByColumns<
                          RecipeRow,
                          $RecipesTable,
                          RecipeIngredientRow,
                          $RecipeIngredientsTable
                        >(
                          currentTable: table,
                          referencedTable: $$RecipesTableReferences
                              ._recipeIngredientsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RecipesTableReferences(
                                db,
                                table,
                                p0,
                              ).recipeIngredientsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'recipe_id',
                          typedResults: items,
                        ),
                      if (recipeUserDataTableRefs)
                        await $_getPrefetchedDataByColumns<
                          RecipeRow,
                          $RecipesTable,
                          RecipeUserDataRow,
                          $RecipeUserDataTableTable
                        >(
                          currentTable: table,
                          referencedTable: $$RecipesTableReferences
                              ._recipeUserDataTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RecipesTableReferences(
                                db,
                                table,
                                p0,
                              ).recipeUserDataTableRefs,
                          currentColumn: 'id',
                          referencedColumn: 'recipe_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RecipesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipesTable,
      RecipeRow,
      $$RecipesTableFilterComposer,
      $$RecipesTableOrderingComposer,
      $$RecipesTableAnnotationComposer,
      $$RecipesTableCreateCompanionBuilder,
      $$RecipesTableUpdateCompanionBuilder,
      (RecipeRow, $$RecipesTableReferences),
      RecipeRow,
      PrefetchHooks Function({
        bool recipeIngredientsRefs,
        bool recipeUserDataTableRefs,
      })
    >;
typedef $$RecipeIngredientsTableCreateCompanionBuilder =
    RecipeIngredientsCompanion Function({
      required String id,
      required int position,
      Value<String?> foodId,
      required String name,
      Value<double?> amount,
      required String unit,
      Value<double?> baseAmount,
      Value<String> traits,
      Value<bool> traitsKnown,
      Value<String> allergens,
      Value<bool> isUncertain,
      Value<double?> kcal,
      Value<double?> protein,
      Value<double?> carbs,
      Value<double?> sugars,
      Value<double?> fat,
      Value<double?> saturatedFat,
      Value<double?> fiber,
      Value<double?> salt,
      Value<double?> caffeine,
      required String recipeId,
      Value<int> rowid,
    });
typedef $$RecipeIngredientsTableUpdateCompanionBuilder =
    RecipeIngredientsCompanion Function({
      Value<String> id,
      Value<int> position,
      Value<String?> foodId,
      Value<String> name,
      Value<double?> amount,
      Value<String> unit,
      Value<double?> baseAmount,
      Value<String> traits,
      Value<bool> traitsKnown,
      Value<String> allergens,
      Value<bool> isUncertain,
      Value<double?> kcal,
      Value<double?> protein,
      Value<double?> carbs,
      Value<double?> sugars,
      Value<double?> fat,
      Value<double?> saturatedFat,
      Value<double?> fiber,
      Value<double?> salt,
      Value<double?> caffeine,
      Value<String> recipeId,
      Value<int> rowid,
    });

final class $$RecipeIngredientsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $RecipeIngredientsTable,
          RecipeIngredientRow
        > {
  $$RecipeIngredientsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RecipesTable _recipeIdTable(_$AppDatabase db) =>
      db.recipes.createAlias('recipe_ingredients__recipe_id__recipes__id');

  $$RecipesTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<String>('recipe_id')!;

    final manager = $$RecipesTableTableManager(
      $_db,
      $_db.recipes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecipeIngredientsTableFilterComposer
    extends Composer<_$AppDatabase, $RecipeIngredientsTable> {
  $$RecipeIngredientsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get baseAmount => $composableBuilder(
    column: $table.baseAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get traits => $composableBuilder(
    column: $table.traits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get traitsKnown => $composableBuilder(
    column: $table.traitsKnown,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergens => $composableBuilder(
    column: $table.allergens,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUncertain => $composableBuilder(
    column: $table.isUncertain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get protein => $composableBuilder(
    column: $table.protein,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbs => $composableBuilder(
    column: $table.carbs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sugars => $composableBuilder(
    column: $table.sugars,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fiber => $composableBuilder(
    column: $table.fiber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get caffeine => $composableBuilder(
    column: $table.caffeine,
    builder: (column) => ColumnFilters(column),
  );

  $$RecipesTableFilterComposer get recipeId {
    final $$RecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableFilterComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeIngredientsTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipeIngredientsTable> {
  $$RecipeIngredientsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get baseAmount => $composableBuilder(
    column: $table.baseAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get traits => $composableBuilder(
    column: $table.traits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get traitsKnown => $composableBuilder(
    column: $table.traitsKnown,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergens => $composableBuilder(
    column: $table.allergens,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUncertain => $composableBuilder(
    column: $table.isUncertain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get protein => $composableBuilder(
    column: $table.protein,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbs => $composableBuilder(
    column: $table.carbs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sugars => $composableBuilder(
    column: $table.sugars,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fiber => $composableBuilder(
    column: $table.fiber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get caffeine => $composableBuilder(
    column: $table.caffeine,
    builder: (column) => ColumnOrderings(column),
  );

  $$RecipesTableOrderingComposer get recipeId {
    final $$RecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableOrderingComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeIngredientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipeIngredientsTable> {
  $$RecipeIngredientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get foodId =>
      $composableBuilder(column: $table.foodId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<double> get baseAmount => $composableBuilder(
    column: $table.baseAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get traits =>
      $composableBuilder(column: $table.traits, builder: (column) => column);

  GeneratedColumn<bool> get traitsKnown => $composableBuilder(
    column: $table.traitsKnown,
    builder: (column) => column,
  );

  GeneratedColumn<String> get allergens =>
      $composableBuilder(column: $table.allergens, builder: (column) => column);

  GeneratedColumn<bool> get isUncertain => $composableBuilder(
    column: $table.isUncertain,
    builder: (column) => column,
  );

  GeneratedColumn<double> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<double> get protein =>
      $composableBuilder(column: $table.protein, builder: (column) => column);

  GeneratedColumn<double> get carbs =>
      $composableBuilder(column: $table.carbs, builder: (column) => column);

  GeneratedColumn<double> get sugars =>
      $composableBuilder(column: $table.sugars, builder: (column) => column);

  GeneratedColumn<double> get fat =>
      $composableBuilder(column: $table.fat, builder: (column) => column);

  GeneratedColumn<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fiber =>
      $composableBuilder(column: $table.fiber, builder: (column) => column);

  GeneratedColumn<double> get salt =>
      $composableBuilder(column: $table.salt, builder: (column) => column);

  GeneratedColumn<double> get caffeine =>
      $composableBuilder(column: $table.caffeine, builder: (column) => column);

  $$RecipesTableAnnotationComposer get recipeId {
    final $$RecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeIngredientsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipeIngredientsTable,
          RecipeIngredientRow,
          $$RecipeIngredientsTableFilterComposer,
          $$RecipeIngredientsTableOrderingComposer,
          $$RecipeIngredientsTableAnnotationComposer,
          $$RecipeIngredientsTableCreateCompanionBuilder,
          $$RecipeIngredientsTableUpdateCompanionBuilder,
          (RecipeIngredientRow, $$RecipeIngredientsTableReferences),
          RecipeIngredientRow,
          PrefetchHooks Function({bool recipeId})
        > {
  $$RecipeIngredientsTableTableManager(
    _$AppDatabase db,
    $RecipeIngredientsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipeIngredientsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipeIngredientsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipeIngredientsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String?> foodId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<double?> baseAmount = const Value.absent(),
                Value<String> traits = const Value.absent(),
                Value<bool> traitsKnown = const Value.absent(),
                Value<String> allergens = const Value.absent(),
                Value<bool> isUncertain = const Value.absent(),
                Value<double?> kcal = const Value.absent(),
                Value<double?> protein = const Value.absent(),
                Value<double?> carbs = const Value.absent(),
                Value<double?> sugars = const Value.absent(),
                Value<double?> fat = const Value.absent(),
                Value<double?> saturatedFat = const Value.absent(),
                Value<double?> fiber = const Value.absent(),
                Value<double?> salt = const Value.absent(),
                Value<double?> caffeine = const Value.absent(),
                Value<String> recipeId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipeIngredientsCompanion(
                id: id,
                position: position,
                foodId: foodId,
                name: name,
                amount: amount,
                unit: unit,
                baseAmount: baseAmount,
                traits: traits,
                traitsKnown: traitsKnown,
                allergens: allergens,
                isUncertain: isUncertain,
                kcal: kcal,
                protein: protein,
                carbs: carbs,
                sugars: sugars,
                fat: fat,
                saturatedFat: saturatedFat,
                fiber: fiber,
                salt: salt,
                caffeine: caffeine,
                recipeId: recipeId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int position,
                Value<String?> foodId = const Value.absent(),
                required String name,
                Value<double?> amount = const Value.absent(),
                required String unit,
                Value<double?> baseAmount = const Value.absent(),
                Value<String> traits = const Value.absent(),
                Value<bool> traitsKnown = const Value.absent(),
                Value<String> allergens = const Value.absent(),
                Value<bool> isUncertain = const Value.absent(),
                Value<double?> kcal = const Value.absent(),
                Value<double?> protein = const Value.absent(),
                Value<double?> carbs = const Value.absent(),
                Value<double?> sugars = const Value.absent(),
                Value<double?> fat = const Value.absent(),
                Value<double?> saturatedFat = const Value.absent(),
                Value<double?> fiber = const Value.absent(),
                Value<double?> salt = const Value.absent(),
                Value<double?> caffeine = const Value.absent(),
                required String recipeId,
                Value<int> rowid = const Value.absent(),
              }) => RecipeIngredientsCompanion.insert(
                id: id,
                position: position,
                foodId: foodId,
                name: name,
                amount: amount,
                unit: unit,
                baseAmount: baseAmount,
                traits: traits,
                traitsKnown: traitsKnown,
                allergens: allergens,
                isUncertain: isUncertain,
                kcal: kcal,
                protein: protein,
                carbs: carbs,
                sugars: sugars,
                fat: fat,
                saturatedFat: saturatedFat,
                fiber: fiber,
                salt: salt,
                caffeine: caffeine,
                recipeId: recipeId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecipeIngredientsTable, RecipeIngredientRow>(
                    table,
                  ),
                  $$RecipeIngredientsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recipeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (recipeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.recipeId,
                        referencedTable: $$RecipeIngredientsTableReferences
                            ._recipeIdTable(db),
                        referencedColumn: $$RecipeIngredientsTableReferences
                            ._recipeIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RecipeIngredientsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipeIngredientsTable,
      RecipeIngredientRow,
      $$RecipeIngredientsTableFilterComposer,
      $$RecipeIngredientsTableOrderingComposer,
      $$RecipeIngredientsTableAnnotationComposer,
      $$RecipeIngredientsTableCreateCompanionBuilder,
      $$RecipeIngredientsTableUpdateCompanionBuilder,
      (RecipeIngredientRow, $$RecipeIngredientsTableReferences),
      RecipeIngredientRow,
      PrefetchHooks Function({bool recipeId})
    >;
typedef $$RecipeUserDataTableTableCreateCompanionBuilder =
    RecipeUserDataTableCompanion Function({
      required String recipeId,
      Value<bool> isFavorite,
      Value<bool> isLiked,
      Value<int?> rating,
      Value<String> note,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$RecipeUserDataTableTableUpdateCompanionBuilder =
    RecipeUserDataTableCompanion Function({
      Value<String> recipeId,
      Value<bool> isFavorite,
      Value<bool> isLiked,
      Value<int?> rating,
      Value<String> note,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$RecipeUserDataTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $RecipeUserDataTableTable,
          RecipeUserDataRow
        > {
  $$RecipeUserDataTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RecipesTable _recipeIdTable(_$AppDatabase db) =>
      db.recipes.createAlias('recipe_user_data__recipe_id__recipes__id');

  $$RecipesTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<String>('recipe_id')!;

    final manager = $$RecipesTableTableManager(
      $_db,
      $_db.recipes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RecipeUserDataTableTableFilterComposer
    extends Composer<_$AppDatabase, $RecipeUserDataTableTable> {
  $$RecipeUserDataTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLiked => $composableBuilder(
    column: $table.isLiked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$RecipesTableFilterComposer get recipeId {
    final $$RecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableFilterComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeUserDataTableTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipeUserDataTableTable> {
  $$RecipeUserDataTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLiked => $composableBuilder(
    column: $table.isLiked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$RecipesTableOrderingComposer get recipeId {
    final $$RecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableOrderingComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeUserDataTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipeUserDataTableTable> {
  $$RecipeUserDataTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get isFavorite => $composableBuilder(
    column: $table.isFavorite,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isLiked =>
      $composableBuilder(column: $table.isLiked, builder: (column) => column);

  GeneratedColumn<int> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$RecipesTableAnnotationComposer get recipeId {
    final $$RecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeUserDataTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipeUserDataTableTable,
          RecipeUserDataRow,
          $$RecipeUserDataTableTableFilterComposer,
          $$RecipeUserDataTableTableOrderingComposer,
          $$RecipeUserDataTableTableAnnotationComposer,
          $$RecipeUserDataTableTableCreateCompanionBuilder,
          $$RecipeUserDataTableTableUpdateCompanionBuilder,
          (RecipeUserDataRow, $$RecipeUserDataTableTableReferences),
          RecipeUserDataRow,
          PrefetchHooks Function({bool recipeId})
        > {
  $$RecipeUserDataTableTableTableManager(
    _$AppDatabase db,
    $RecipeUserDataTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipeUserDataTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipeUserDataTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$RecipeUserDataTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> recipeId = const Value.absent(),
                Value<bool> isFavorite = const Value.absent(),
                Value<bool> isLiked = const Value.absent(),
                Value<int?> rating = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipeUserDataTableCompanion(
                recipeId: recipeId,
                isFavorite: isFavorite,
                isLiked: isLiked,
                rating: rating,
                note: note,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String recipeId,
                Value<bool> isFavorite = const Value.absent(),
                Value<bool> isLiked = const Value.absent(),
                Value<int?> rating = const Value.absent(),
                Value<String> note = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => RecipeUserDataTableCompanion.insert(
                recipeId: recipeId,
                isFavorite: isFavorite,
                isLiked: isLiked,
                rating: rating,
                note: note,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecipeUserDataTableTable, RecipeUserDataRow>(
                    table,
                  ),
                  $$RecipeUserDataTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({recipeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (recipeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.recipeId,
                        referencedTable: $$RecipeUserDataTableTableReferences
                            ._recipeIdTable(db),
                        referencedColumn: $$RecipeUserDataTableTableReferences
                            ._recipeIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RecipeUserDataTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipeUserDataTableTable,
      RecipeUserDataRow,
      $$RecipeUserDataTableTableFilterComposer,
      $$RecipeUserDataTableTableOrderingComposer,
      $$RecipeUserDataTableTableAnnotationComposer,
      $$RecipeUserDataTableTableCreateCompanionBuilder,
      $$RecipeUserDataTableTableUpdateCompanionBuilder,
      (RecipeUserDataRow, $$RecipeUserDataTableTableReferences),
      RecipeUserDataRow,
      PrefetchHooks Function({bool recipeId})
    >;
typedef $$PlannedMealsTableCreateCompanionBuilder =
    PlannedMealsCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String day,
      required String category,
      required String name,
      Value<String?> recipeId,
      required double servings,
      Value<String> notes,
      Value<String?> consumedMealId,
      Value<bool> isDemo,
      Value<int> rowid,
    });
typedef $$PlannedMealsTableUpdateCompanionBuilder =
    PlannedMealsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> day,
      Value<String> category,
      Value<String> name,
      Value<String?> recipeId,
      Value<double> servings,
      Value<String> notes,
      Value<String?> consumedMealId,
      Value<bool> isDemo,
      Value<int> rowid,
    });

final class $$PlannedMealsTableReferences
    extends BaseReferences<_$AppDatabase, $PlannedMealsTable, PlannedMealRow> {
  $$PlannedMealsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<
    $PlannedMealIngredientsTable,
    List<PlannedMealIngredientRow>
  >
  _plannedMealIngredientsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.plannedMealIngredients,
        aliasName:
            'planned_meals__id__planned_meal_ingredients__planned_meal_id',
      );

  $$PlannedMealIngredientsTableProcessedTableManager
  get plannedMealIngredientsRefs {
    final manager = $$PlannedMealIngredientsTableTableManager(
      $_db,
      $_db.plannedMealIngredients,
    ).filter((f) => f.plannedMealId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _plannedMealIngredientsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PlannedMealsTableFilterComposer
    extends Composer<_$AppDatabase, $PlannedMealsTable> {
  $$PlannedMealsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recipeId => $composableBuilder(
    column: $table.recipeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get consumedMealId => $composableBuilder(
    column: $table.consumedMealId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDemo => $composableBuilder(
    column: $table.isDemo,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> plannedMealIngredientsRefs(
    Expression<bool> Function($$PlannedMealIngredientsTableFilterComposer f) f,
  ) {
    final $$PlannedMealIngredientsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.plannedMealIngredients,
          getReferencedColumn: (t) => t.plannedMealId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PlannedMealIngredientsTableFilterComposer(
                $db: $db,
                $table: $db.plannedMealIngredients,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PlannedMealsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlannedMealsTable> {
  $$PlannedMealsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recipeId => $composableBuilder(
    column: $table.recipeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get consumedMealId => $composableBuilder(
    column: $table.consumedMealId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDemo => $composableBuilder(
    column: $table.isDemo,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlannedMealsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlannedMealsTable> {
  $$PlannedMealsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get recipeId =>
      $composableBuilder(column: $table.recipeId, builder: (column) => column);

  GeneratedColumn<double> get servings =>
      $composableBuilder(column: $table.servings, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get consumedMealId => $composableBuilder(
    column: $table.consumedMealId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDemo =>
      $composableBuilder(column: $table.isDemo, builder: (column) => column);

  Expression<T> plannedMealIngredientsRefs<T extends Object>(
    Expression<T> Function($$PlannedMealIngredientsTableAnnotationComposer a) f,
  ) {
    final $$PlannedMealIngredientsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.plannedMealIngredients,
          getReferencedColumn: (t) => t.plannedMealId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PlannedMealIngredientsTableAnnotationComposer(
                $db: $db,
                $table: $db.plannedMealIngredients,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PlannedMealsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlannedMealsTable,
          PlannedMealRow,
          $$PlannedMealsTableFilterComposer,
          $$PlannedMealsTableOrderingComposer,
          $$PlannedMealsTableAnnotationComposer,
          $$PlannedMealsTableCreateCompanionBuilder,
          $$PlannedMealsTableUpdateCompanionBuilder,
          (PlannedMealRow, $$PlannedMealsTableReferences),
          PlannedMealRow,
          PrefetchHooks Function({bool plannedMealIngredientsRefs})
        > {
  $$PlannedMealsTableTableManager(_$AppDatabase db, $PlannedMealsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlannedMealsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlannedMealsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlannedMealsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> day = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> recipeId = const Value.absent(),
                Value<double> servings = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String?> consumedMealId = const Value.absent(),
                Value<bool> isDemo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlannedMealsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                day: day,
                category: category,
                name: name,
                recipeId: recipeId,
                servings: servings,
                notes: notes,
                consumedMealId: consumedMealId,
                isDemo: isDemo,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String day,
                required String category,
                required String name,
                Value<String?> recipeId = const Value.absent(),
                required double servings,
                Value<String> notes = const Value.absent(),
                Value<String?> consumedMealId = const Value.absent(),
                Value<bool> isDemo = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlannedMealsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                day: day,
                category: category,
                name: name,
                recipeId: recipeId,
                servings: servings,
                notes: notes,
                consumedMealId: consumedMealId,
                isDemo: isDemo,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlannedMealsTable, PlannedMealRow>(table),
                  $$PlannedMealsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({plannedMealIngredientsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (plannedMealIngredientsRefs) db.plannedMealIngredients,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (plannedMealIngredientsRefs)
                    await $_getPrefetchedDataByColumns<
                      PlannedMealRow,
                      $PlannedMealsTable,
                      PlannedMealIngredientRow,
                      $PlannedMealIngredientsTable
                    >(
                      currentTable: table,
                      referencedTable: $$PlannedMealsTableReferences
                          ._plannedMealIngredientsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PlannedMealsTableReferences(
                            db,
                            table,
                            p0,
                          ).plannedMealIngredientsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'planned_meal_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PlannedMealsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlannedMealsTable,
      PlannedMealRow,
      $$PlannedMealsTableFilterComposer,
      $$PlannedMealsTableOrderingComposer,
      $$PlannedMealsTableAnnotationComposer,
      $$PlannedMealsTableCreateCompanionBuilder,
      $$PlannedMealsTableUpdateCompanionBuilder,
      (PlannedMealRow, $$PlannedMealsTableReferences),
      PlannedMealRow,
      PrefetchHooks Function({bool plannedMealIngredientsRefs})
    >;
typedef $$PlannedMealIngredientsTableCreateCompanionBuilder =
    PlannedMealIngredientsCompanion Function({
      required String id,
      required int position,
      Value<String?> foodId,
      required String name,
      Value<double?> amount,
      required String unit,
      Value<double?> baseAmount,
      Value<String> traits,
      Value<bool> traitsKnown,
      Value<String> allergens,
      Value<bool> isUncertain,
      Value<double?> kcal,
      Value<double?> protein,
      Value<double?> carbs,
      Value<double?> sugars,
      Value<double?> fat,
      Value<double?> saturatedFat,
      Value<double?> fiber,
      Value<double?> salt,
      Value<double?> caffeine,
      required String plannedMealId,
      Value<int> rowid,
    });
typedef $$PlannedMealIngredientsTableUpdateCompanionBuilder =
    PlannedMealIngredientsCompanion Function({
      Value<String> id,
      Value<int> position,
      Value<String?> foodId,
      Value<String> name,
      Value<double?> amount,
      Value<String> unit,
      Value<double?> baseAmount,
      Value<String> traits,
      Value<bool> traitsKnown,
      Value<String> allergens,
      Value<bool> isUncertain,
      Value<double?> kcal,
      Value<double?> protein,
      Value<double?> carbs,
      Value<double?> sugars,
      Value<double?> fat,
      Value<double?> saturatedFat,
      Value<double?> fiber,
      Value<double?> salt,
      Value<double?> caffeine,
      Value<String> plannedMealId,
      Value<int> rowid,
    });

final class $$PlannedMealIngredientsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PlannedMealIngredientsTable,
          PlannedMealIngredientRow
        > {
  $$PlannedMealIngredientsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PlannedMealsTable _plannedMealIdTable(_$AppDatabase db) =>
      db.plannedMeals.createAlias(
        'planned_meal_ingredients__planned_meal_id__planned_meals__id',
      );

  $$PlannedMealsTableProcessedTableManager get plannedMealId {
    final $_column = $_itemColumn<String>('planned_meal_id')!;

    final manager = $$PlannedMealsTableTableManager(
      $_db,
      $_db.plannedMeals,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_plannedMealIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PlannedMealIngredientsTableFilterComposer
    extends Composer<_$AppDatabase, $PlannedMealIngredientsTable> {
  $$PlannedMealIngredientsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get baseAmount => $composableBuilder(
    column: $table.baseAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get traits => $composableBuilder(
    column: $table.traits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get traitsKnown => $composableBuilder(
    column: $table.traitsKnown,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergens => $composableBuilder(
    column: $table.allergens,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUncertain => $composableBuilder(
    column: $table.isUncertain,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get protein => $composableBuilder(
    column: $table.protein,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbs => $composableBuilder(
    column: $table.carbs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sugars => $composableBuilder(
    column: $table.sugars,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fiber => $composableBuilder(
    column: $table.fiber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get caffeine => $composableBuilder(
    column: $table.caffeine,
    builder: (column) => ColumnFilters(column),
  );

  $$PlannedMealsTableFilterComposer get plannedMealId {
    final $$PlannedMealsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plannedMealId,
      referencedTable: $db.plannedMeals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlannedMealsTableFilterComposer(
            $db: $db,
            $table: $db.plannedMeals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlannedMealIngredientsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlannedMealIngredientsTable> {
  $$PlannedMealIngredientsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foodId => $composableBuilder(
    column: $table.foodId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get baseAmount => $composableBuilder(
    column: $table.baseAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get traits => $composableBuilder(
    column: $table.traits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get traitsKnown => $composableBuilder(
    column: $table.traitsKnown,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergens => $composableBuilder(
    column: $table.allergens,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUncertain => $composableBuilder(
    column: $table.isUncertain,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get protein => $composableBuilder(
    column: $table.protein,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbs => $composableBuilder(
    column: $table.carbs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sugars => $composableBuilder(
    column: $table.sugars,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fat => $composableBuilder(
    column: $table.fat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fiber => $composableBuilder(
    column: $table.fiber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get caffeine => $composableBuilder(
    column: $table.caffeine,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlannedMealsTableOrderingComposer get plannedMealId {
    final $$PlannedMealsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plannedMealId,
      referencedTable: $db.plannedMeals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlannedMealsTableOrderingComposer(
            $db: $db,
            $table: $db.plannedMeals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlannedMealIngredientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlannedMealIngredientsTable> {
  $$PlannedMealIngredientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get foodId =>
      $composableBuilder(column: $table.foodId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<double> get baseAmount => $composableBuilder(
    column: $table.baseAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get traits =>
      $composableBuilder(column: $table.traits, builder: (column) => column);

  GeneratedColumn<bool> get traitsKnown => $composableBuilder(
    column: $table.traitsKnown,
    builder: (column) => column,
  );

  GeneratedColumn<String> get allergens =>
      $composableBuilder(column: $table.allergens, builder: (column) => column);

  GeneratedColumn<bool> get isUncertain => $composableBuilder(
    column: $table.isUncertain,
    builder: (column) => column,
  );

  GeneratedColumn<double> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<double> get protein =>
      $composableBuilder(column: $table.protein, builder: (column) => column);

  GeneratedColumn<double> get carbs =>
      $composableBuilder(column: $table.carbs, builder: (column) => column);

  GeneratedColumn<double> get sugars =>
      $composableBuilder(column: $table.sugars, builder: (column) => column);

  GeneratedColumn<double> get fat =>
      $composableBuilder(column: $table.fat, builder: (column) => column);

  GeneratedColumn<double> get saturatedFat => $composableBuilder(
    column: $table.saturatedFat,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fiber =>
      $composableBuilder(column: $table.fiber, builder: (column) => column);

  GeneratedColumn<double> get salt =>
      $composableBuilder(column: $table.salt, builder: (column) => column);

  GeneratedColumn<double> get caffeine =>
      $composableBuilder(column: $table.caffeine, builder: (column) => column);

  $$PlannedMealsTableAnnotationComposer get plannedMealId {
    final $$PlannedMealsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.plannedMealId,
      referencedTable: $db.plannedMeals,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlannedMealsTableAnnotationComposer(
            $db: $db,
            $table: $db.plannedMeals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlannedMealIngredientsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlannedMealIngredientsTable,
          PlannedMealIngredientRow,
          $$PlannedMealIngredientsTableFilterComposer,
          $$PlannedMealIngredientsTableOrderingComposer,
          $$PlannedMealIngredientsTableAnnotationComposer,
          $$PlannedMealIngredientsTableCreateCompanionBuilder,
          $$PlannedMealIngredientsTableUpdateCompanionBuilder,
          (PlannedMealIngredientRow, $$PlannedMealIngredientsTableReferences),
          PlannedMealIngredientRow,
          PrefetchHooks Function({bool plannedMealId})
        > {
  $$PlannedMealIngredientsTableTableManager(
    _$AppDatabase db,
    $PlannedMealIngredientsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlannedMealIngredientsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$PlannedMealIngredientsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PlannedMealIngredientsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String?> foodId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<double?> baseAmount = const Value.absent(),
                Value<String> traits = const Value.absent(),
                Value<bool> traitsKnown = const Value.absent(),
                Value<String> allergens = const Value.absent(),
                Value<bool> isUncertain = const Value.absent(),
                Value<double?> kcal = const Value.absent(),
                Value<double?> protein = const Value.absent(),
                Value<double?> carbs = const Value.absent(),
                Value<double?> sugars = const Value.absent(),
                Value<double?> fat = const Value.absent(),
                Value<double?> saturatedFat = const Value.absent(),
                Value<double?> fiber = const Value.absent(),
                Value<double?> salt = const Value.absent(),
                Value<double?> caffeine = const Value.absent(),
                Value<String> plannedMealId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlannedMealIngredientsCompanion(
                id: id,
                position: position,
                foodId: foodId,
                name: name,
                amount: amount,
                unit: unit,
                baseAmount: baseAmount,
                traits: traits,
                traitsKnown: traitsKnown,
                allergens: allergens,
                isUncertain: isUncertain,
                kcal: kcal,
                protein: protein,
                carbs: carbs,
                sugars: sugars,
                fat: fat,
                saturatedFat: saturatedFat,
                fiber: fiber,
                salt: salt,
                caffeine: caffeine,
                plannedMealId: plannedMealId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int position,
                Value<String?> foodId = const Value.absent(),
                required String name,
                Value<double?> amount = const Value.absent(),
                required String unit,
                Value<double?> baseAmount = const Value.absent(),
                Value<String> traits = const Value.absent(),
                Value<bool> traitsKnown = const Value.absent(),
                Value<String> allergens = const Value.absent(),
                Value<bool> isUncertain = const Value.absent(),
                Value<double?> kcal = const Value.absent(),
                Value<double?> protein = const Value.absent(),
                Value<double?> carbs = const Value.absent(),
                Value<double?> sugars = const Value.absent(),
                Value<double?> fat = const Value.absent(),
                Value<double?> saturatedFat = const Value.absent(),
                Value<double?> fiber = const Value.absent(),
                Value<double?> salt = const Value.absent(),
                Value<double?> caffeine = const Value.absent(),
                required String plannedMealId,
                Value<int> rowid = const Value.absent(),
              }) => PlannedMealIngredientsCompanion.insert(
                id: id,
                position: position,
                foodId: foodId,
                name: name,
                amount: amount,
                unit: unit,
                baseAmount: baseAmount,
                traits: traits,
                traitsKnown: traitsKnown,
                allergens: allergens,
                isUncertain: isUncertain,
                kcal: kcal,
                protein: protein,
                carbs: carbs,
                sugars: sugars,
                fat: fat,
                saturatedFat: saturatedFat,
                fiber: fiber,
                salt: salt,
                caffeine: caffeine,
                plannedMealId: plannedMealId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $PlannedMealIngredientsTable,
                    PlannedMealIngredientRow
                  >(table),
                  $$PlannedMealIngredientsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({plannedMealId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (plannedMealId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.plannedMealId,
                        referencedTable: $$PlannedMealIngredientsTableReferences
                            ._plannedMealIdTable(db),
                        referencedColumn:
                            $$PlannedMealIngredientsTableReferences
                                ._plannedMealIdTable(db)
                                .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PlannedMealIngredientsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlannedMealIngredientsTable,
      PlannedMealIngredientRow,
      $$PlannedMealIngredientsTableFilterComposer,
      $$PlannedMealIngredientsTableOrderingComposer,
      $$PlannedMealIngredientsTableAnnotationComposer,
      $$PlannedMealIngredientsTableCreateCompanionBuilder,
      $$PlannedMealIngredientsTableUpdateCompanionBuilder,
      (PlannedMealIngredientRow, $$PlannedMealIngredientsTableReferences),
      PlannedMealIngredientRow,
      PrefetchHooks Function({bool plannedMealId})
    >;
typedef $$ShoppingStatesTableCreateCompanionBuilder =
    ShoppingStatesCompanion Function({
      required String weekStart,
      required String itemKey,
      required String name,
      required bool isChecked,
      required bool isCustom,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$ShoppingStatesTableUpdateCompanionBuilder =
    ShoppingStatesCompanion Function({
      Value<String> weekStart,
      Value<String> itemKey,
      Value<String> name,
      Value<bool> isChecked,
      Value<bool> isCustom,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$ShoppingStatesTableFilterComposer
    extends Composer<_$AppDatabase, $ShoppingStatesTable> {
  $$ShoppingStatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get weekStart => $composableBuilder(
    column: $table.weekStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemKey => $composableBuilder(
    column: $table.itemKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isChecked => $composableBuilder(
    column: $table.isChecked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ShoppingStatesTableOrderingComposer
    extends Composer<_$AppDatabase, $ShoppingStatesTable> {
  $$ShoppingStatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get weekStart => $composableBuilder(
    column: $table.weekStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemKey => $composableBuilder(
    column: $table.itemKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isChecked => $composableBuilder(
    column: $table.isChecked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShoppingStatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShoppingStatesTable> {
  $$ShoppingStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get weekStart =>
      $composableBuilder(column: $table.weekStart, builder: (column) => column);

  GeneratedColumn<String> get itemKey =>
      $composableBuilder(column: $table.itemKey, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get isChecked =>
      $composableBuilder(column: $table.isChecked, builder: (column) => column);

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ShoppingStatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShoppingStatesTable,
          ShoppingStateRow,
          $$ShoppingStatesTableFilterComposer,
          $$ShoppingStatesTableOrderingComposer,
          $$ShoppingStatesTableAnnotationComposer,
          $$ShoppingStatesTableCreateCompanionBuilder,
          $$ShoppingStatesTableUpdateCompanionBuilder,
          (
            ShoppingStateRow,
            BaseReferences<
              _$AppDatabase,
              $ShoppingStatesTable,
              ShoppingStateRow
            >,
          ),
          ShoppingStateRow,
          PrefetchHooks Function()
        > {
  $$ShoppingStatesTableTableManager(
    _$AppDatabase db,
    $ShoppingStatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShoppingStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShoppingStatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShoppingStatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> weekStart = const Value.absent(),
                Value<String> itemKey = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isChecked = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShoppingStatesCompanion(
                weekStart: weekStart,
                itemKey: itemKey,
                name: name,
                isChecked: isChecked,
                isCustom: isCustom,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String weekStart,
                required String itemKey,
                required String name,
                required bool isChecked,
                required bool isCustom,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ShoppingStatesCompanion.insert(
                weekStart: weekStart,
                itemKey: itemKey,
                name: name,
                isChecked: isChecked,
                isCustom: isCustom,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ShoppingStatesTable, ShoppingStateRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ShoppingStatesTable,
                    ShoppingStateRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ShoppingStatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShoppingStatesTable,
      ShoppingStateRow,
      $$ShoppingStatesTableFilterComposer,
      $$ShoppingStatesTableOrderingComposer,
      $$ShoppingStatesTableAnnotationComposer,
      $$ShoppingStatesTableCreateCompanionBuilder,
      $$ShoppingStatesTableUpdateCompanionBuilder,
      (
        ShoppingStateRow,
        BaseReferences<_$AppDatabase, $ShoppingStatesTable, ShoppingStateRow>,
      ),
      ShoppingStateRow,
      PrefetchHooks Function()
    >;
typedef $$ProfilesTableCreateCompanionBuilder = ProfilesCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> nickname,
  Value<int?> age,
  Value<double?> heightCm,
  Value<double?> weightKg,
  Value<String> dietaryPreferences,
  Value<String> allergens,
  Value<String> otherIntolerances,
  Value<String> triggerTraits,
  Value<String> triggerFoodIds,
  Value<String> preferredFoodIds,
  Value<String> goals,
  Value<int> rowid,
});
typedef $$ProfilesTableUpdateCompanionBuilder = ProfilesCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> nickname,
  Value<int?> age,
  Value<double?> heightCm,
  Value<double?> weightKg,
  Value<String> dietaryPreferences,
  Value<String> allergens,
  Value<String> otherIntolerances,
  Value<String> triggerTraits,
  Value<String> triggerFoodIds,
  Value<String> preferredFoodIds,
  Value<String> goals,
  Value<int> rowid,
});

class $$ProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nickname => $composableBuilder(
    column: $table.nickname,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dietaryPreferences => $composableBuilder(
    column: $table.dietaryPreferences,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergens => $composableBuilder(
    column: $table.allergens,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get otherIntolerances => $composableBuilder(
    column: $table.otherIntolerances,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get triggerTraits => $composableBuilder(
    column: $table.triggerTraits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get triggerFoodIds => $composableBuilder(
    column: $table.triggerFoodIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredFoodIds => $composableBuilder(
    column: $table.preferredFoodIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get goals => $composableBuilder(
    column: $table.goals,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nickname => $composableBuilder(
    column: $table.nickname,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dietaryPreferences => $composableBuilder(
    column: $table.dietaryPreferences,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergens => $composableBuilder(
    column: $table.allergens,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get otherIntolerances => $composableBuilder(
    column: $table.otherIntolerances,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get triggerTraits => $composableBuilder(
    column: $table.triggerTraits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get triggerFoodIds => $composableBuilder(
    column: $table.triggerFoodIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredFoodIds => $composableBuilder(
    column: $table.preferredFoodIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get goals => $composableBuilder(
    column: $table.goals,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get nickname =>
      $composableBuilder(column: $table.nickname, builder: (column) => column);

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<double> get heightCm =>
      $composableBuilder(column: $table.heightCm, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<String> get dietaryPreferences => $composableBuilder(
    column: $table.dietaryPreferences,
    builder: (column) => column,
  );

  GeneratedColumn<String> get allergens =>
      $composableBuilder(column: $table.allergens, builder: (column) => column);

  GeneratedColumn<String> get otherIntolerances => $composableBuilder(
    column: $table.otherIntolerances,
    builder: (column) => column,
  );

  GeneratedColumn<String> get triggerTraits => $composableBuilder(
    column: $table.triggerTraits,
    builder: (column) => column,
  );

  GeneratedColumn<String> get triggerFoodIds => $composableBuilder(
    column: $table.triggerFoodIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferredFoodIds => $composableBuilder(
    column: $table.preferredFoodIds,
    builder: (column) => column,
  );

  GeneratedColumn<String> get goals =>
      $composableBuilder(column: $table.goals, builder: (column) => column);
}

class $$ProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfilesTable,
          ProfileRow,
          $$ProfilesTableFilterComposer,
          $$ProfilesTableOrderingComposer,
          $$ProfilesTableAnnotationComposer,
          $$ProfilesTableCreateCompanionBuilder,
          $$ProfilesTableUpdateCompanionBuilder,
          (
            ProfileRow,
            BaseReferences<_$AppDatabase, $ProfilesTable, ProfileRow>,
          ),
          ProfileRow,
          PrefetchHooks Function()
        > {
  $$ProfilesTableTableManager(_$AppDatabase db, $ProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> nickname = const Value.absent(),
                Value<int?> age = const Value.absent(),
                Value<double?> heightCm = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<String> dietaryPreferences = const Value.absent(),
                Value<String> allergens = const Value.absent(),
                Value<String> otherIntolerances = const Value.absent(),
                Value<String> triggerTraits = const Value.absent(),
                Value<String> triggerFoodIds = const Value.absent(),
                Value<String> preferredFoodIds = const Value.absent(),
                Value<String> goals = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                nickname: nickname,
                age: age,
                heightCm: heightCm,
                weightKg: weightKg,
                dietaryPreferences: dietaryPreferences,
                allergens: allergens,
                otherIntolerances: otherIntolerances,
                triggerTraits: triggerTraits,
                triggerFoodIds: triggerFoodIds,
                preferredFoodIds: preferredFoodIds,
                goals: goals,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> nickname = const Value.absent(),
                Value<int?> age = const Value.absent(),
                Value<double?> heightCm = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<String> dietaryPreferences = const Value.absent(),
                Value<String> allergens = const Value.absent(),
                Value<String> otherIntolerances = const Value.absent(),
                Value<String> triggerTraits = const Value.absent(),
                Value<String> triggerFoodIds = const Value.absent(),
                Value<String> preferredFoodIds = const Value.absent(),
                Value<String> goals = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                nickname: nickname,
                age: age,
                heightCm: heightCm,
                weightKg: weightKg,
                dietaryPreferences: dietaryPreferences,
                allergens: allergens,
                otherIntolerances: otherIntolerances,
                triggerTraits: triggerTraits,
                triggerFoodIds: triggerFoodIds,
                preferredFoodIds: preferredFoodIds,
                goals: goals,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfilesTable, ProfileRow>(table),
                  BaseReferences<_$AppDatabase, $ProfilesTable, ProfileRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfilesTable,
      ProfileRow,
      $$ProfilesTableFilterComposer,
      $$ProfilesTableOrderingComposer,
      $$ProfilesTableAnnotationComposer,
      $$ProfilesTableCreateCompanionBuilder,
      $$ProfilesTableUpdateCompanionBuilder,
      (ProfileRow, BaseReferences<_$AppDatabase, $ProfilesTable, ProfileRow>),
      ProfileRow,
      PrefetchHooks Function()
    >;
typedef $$SettingsTableCreateCompanionBuilder = SettingsCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$SettingsTableUpdateCompanionBuilder = SettingsCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          SettingRow,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (
            SettingRow,
            BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>,
          ),
          SettingRow,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => SettingsCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTable, SettingRow>(table),
                  BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      SettingRow,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (SettingRow, BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>),
      SettingRow,
      PrefetchHooks Function()
    >;
typedef $$DismissedRecommendationsTableCreateCompanionBuilder =
    DismissedRecommendationsCompanion Function({
      required String key,
      required DateTime dismissedAt,
      Value<int> rowid,
    });
typedef $$DismissedRecommendationsTableUpdateCompanionBuilder =
    DismissedRecommendationsCompanion Function({
      Value<String> key,
      Value<DateTime> dismissedAt,
      Value<int> rowid,
    });

class $$DismissedRecommendationsTableFilterComposer
    extends Composer<_$AppDatabase, $DismissedRecommendationsTable> {
  $$DismissedRecommendationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dismissedAt => $composableBuilder(
    column: $table.dismissedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DismissedRecommendationsTableOrderingComposer
    extends Composer<_$AppDatabase, $DismissedRecommendationsTable> {
  $$DismissedRecommendationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dismissedAt => $composableBuilder(
    column: $table.dismissedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DismissedRecommendationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DismissedRecommendationsTable> {
  $$DismissedRecommendationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<DateTime> get dismissedAt => $composableBuilder(
    column: $table.dismissedAt,
    builder: (column) => column,
  );
}

class $$DismissedRecommendationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DismissedRecommendationsTable,
          DismissedRecommendationRow,
          $$DismissedRecommendationsTableFilterComposer,
          $$DismissedRecommendationsTableOrderingComposer,
          $$DismissedRecommendationsTableAnnotationComposer,
          $$DismissedRecommendationsTableCreateCompanionBuilder,
          $$DismissedRecommendationsTableUpdateCompanionBuilder,
          (
            DismissedRecommendationRow,
            BaseReferences<
              _$AppDatabase,
              $DismissedRecommendationsTable,
              DismissedRecommendationRow
            >,
          ),
          DismissedRecommendationRow,
          PrefetchHooks Function()
        > {
  $$DismissedRecommendationsTableTableManager(
    _$AppDatabase db,
    $DismissedRecommendationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DismissedRecommendationsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$DismissedRecommendationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DismissedRecommendationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<DateTime> dismissedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DismissedRecommendationsCompanion(
                key: key,
                dismissedAt: dismissedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required DateTime dismissedAt,
                Value<int> rowid = const Value.absent(),
              }) => DismissedRecommendationsCompanion.insert(
                key: key,
                dismissedAt: dismissedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $DismissedRecommendationsTable,
                    DismissedRecommendationRow
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $DismissedRecommendationsTable,
                    DismissedRecommendationRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DismissedRecommendationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DismissedRecommendationsTable,
      DismissedRecommendationRow,
      $$DismissedRecommendationsTableFilterComposer,
      $$DismissedRecommendationsTableOrderingComposer,
      $$DismissedRecommendationsTableAnnotationComposer,
      $$DismissedRecommendationsTableCreateCompanionBuilder,
      $$DismissedRecommendationsTableUpdateCompanionBuilder,
      (
        DismissedRecommendationRow,
        BaseReferences<
          _$AppDatabase,
          $DismissedRecommendationsTable,
          DismissedRecommendationRow
        >,
      ),
      DismissedRecommendationRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FoodsTableTableManager get foods =>
      $$FoodsTableTableManager(_db, _db.foods);
  $$MealsTableTableManager get meals =>
      $$MealsTableTableManager(_db, _db.meals);
  $$MealIngredientsTableTableManager get mealIngredients =>
      $$MealIngredientsTableTableManager(_db, _db.mealIngredients);
  $$SymptomTypesTableTableManager get symptomTypes =>
      $$SymptomTypesTableTableManager(_db, _db.symptomTypes);
  $$SymptomEntriesTableTableManager get symptomEntries =>
      $$SymptomEntriesTableTableManager(_db, _db.symptomEntries);
  $$RecipesTableTableManager get recipes =>
      $$RecipesTableTableManager(_db, _db.recipes);
  $$RecipeIngredientsTableTableManager get recipeIngredients =>
      $$RecipeIngredientsTableTableManager(_db, _db.recipeIngredients);
  $$RecipeUserDataTableTableTableManager get recipeUserDataTable =>
      $$RecipeUserDataTableTableTableManager(_db, _db.recipeUserDataTable);
  $$PlannedMealsTableTableManager get plannedMeals =>
      $$PlannedMealsTableTableManager(_db, _db.plannedMeals);
  $$PlannedMealIngredientsTableTableManager get plannedMealIngredients =>
      $$PlannedMealIngredientsTableTableManager(
        _db,
        _db.plannedMealIngredients,
      );
  $$ShoppingStatesTableTableManager get shoppingStates =>
      $$ShoppingStatesTableTableManager(_db, _db.shoppingStates);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
  $$DismissedRecommendationsTableTableManager get dismissedRecommendations =>
      $$DismissedRecommendationsTableTableManager(
        _db,
        _db.dismissedRecommendations,
      );
}
