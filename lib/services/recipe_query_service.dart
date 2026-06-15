import '../database/database_service.dart';

class RecipeQueryService {
  Future<List<Map<String, dynamic>>> getAllRecipes() async {
    final db = await DatabaseService.database;

    return await db.query("recipe");
  }

  Future<List<Map<String, dynamic>>> getRecipeDetail(int id) async {
  final db = await DatabaseService.database;

  return await db.rawQuery('''
    SELECT
  r.name AS recipe_name,
  i.name AS ingredient_name,
  ri.amount,
  ri.unit
    FROM recipe r
    JOIN recipe_ingredient ri ON r.id = ri.recipe_id
    JOIN ingredient i ON i.id = ri.ingredient_id
      WHERE r.id = ?
      ''', [id]);
  }
}