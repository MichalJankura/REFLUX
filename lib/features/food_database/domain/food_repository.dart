import 'food.dart';

abstract class FoodRepository {
  Stream<List<Food>> watchAllFoods();
  Future<List<Food>> getAllFoods();
  Future<Food?> getFoodById(String id);
  Future<void> saveFood(Food food);
  Future<void> saveFoods(List<Food> foods);
  Future<void> setFavorite(String id, {required bool isFavorite});
  Future<void> deleteFood(String id);
}
