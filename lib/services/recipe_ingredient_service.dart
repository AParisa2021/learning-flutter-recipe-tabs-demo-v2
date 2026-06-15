import '../database/database_service.dart';

class RecipeIngredientService {
  Future<void> add(
    int recipeId,
    int ingredientId,
    double amount,
    String unit,
  ) async {
    final db = await DatabaseService.database;

    await db.insert(
      "recipe_ingredient",
      {
        "recipe_id": recipeId,
        "ingredient_id": ingredientId,
        "amount": amount,
        "unit": unit,
      },
    );
  }
  
  Future<void> deleteByRecipe(int recipeId) async {
  final db = await DatabaseService.database;

  await db.delete(
    'recipe_ingredient',
    where: 'recipe_id = ?',
    whereArgs: [recipeId],
  );
}
}