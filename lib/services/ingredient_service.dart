import '../database/database_service.dart';

// Dann kann saveAll() später so arbeiten:
// recipe speichern
// → recipeId

// jede Zutat durchlaufen
// → ingredientId = getOrCreate(...)
// → recipe_ingredient.add(...)



class IngredientService {
  Future<int> getOrCreate(String name) async {
    final db = await DatabaseService.database;

    final existing = await db.query(
      "ingredient",
      where: "name = ?",
      whereArgs: [name],
      limit: 1,
    );

    if (existing.isNotEmpty) {
      return existing.first["id"] as int;
    }

    return await db.insert(
      "ingredient",
      {
        "name": name,
      },
    );
  }
}