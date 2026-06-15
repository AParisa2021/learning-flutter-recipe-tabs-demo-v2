import 'package:recipe_tabs_demo/database/database_service.dart';

class RecipeService {
  Future<int> insert({
    required String name,
    String? source,
    String? link,
    double? cookTime,
    String? description,
    String? preparation,
    String? photoPath,
    double? calories,
    double? protein,
    double? carbs,
    double? fat,
  }) async {
    final db = await DatabaseService.database;

    return await db.insert(
      "recipe",
      {
        "name": name,
        "source": source,
        "link": link,
        "cook_time": cookTime,
        "description": description,
        "preparation": preparation,
        "photo_path": photoPath,
        "calories": calories,
        "protein": protein,
        "carbs": carbs,
        "fat": fat,
      },
    );
  }

    Future<int> update({
    required int id,
    required String name,
    required String source,
    required String link,
    required double cookTime,
    required String preparation,
    required String photoPath,
    required double calories,
    required double protein,
    required double carbs,
    required double fat,
  }) async {
    final db = await DatabaseService.database;

    return await db.update(
      "recipe",
      {
        "name": name,
        "source": source,
        "link": link,
        "cook_time": cookTime,
        "preparation": preparation,
        "photo_path": photoPath,
        "calories": calories,
        "protein": protein,
        "carbs": carbs,
        "fat": fat,
      },
      where: "id = ?",
      whereArgs: [id],
    );
  }

  Future<int> delete(int id) async {
    final db = await DatabaseService.database;

    return await db.delete(
      "recipe",
      where: "id = ?",
      whereArgs: [id],
    );
  }
}