import 'package:uuid/uuid.dart';

const _uuid = Uuid();

/// Fixed namespace so built-in records get the same UUID on every device,
/// which keeps them mergeable once cloud sync exists.
const _seedNamespace = '6f1b7c52-0c5e-4c0e-9d59-1b7a7e2f4a10';

/// Random identifier for user-created records.
String newId() => _uuid.v4();

/// Deterministic identifier for a built-in record.
String seedId(String kind, String key) => _uuid.v5(_seedNamespace, '$kind:$key');

String seedFoodId(String key) => seedId('food', key);
String seedRecipeId(String key) => seedId('recipe', key);
String seedSymptomTypeId(String key) => seedId('symptom', key);
