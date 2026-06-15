import 'package:flutter/material.dart';
import 'package:recipe_tabs_demo/database/database_service.dart';
import 'package:recipe_tabs_demo/models/recipe_draft.dart';
import 'package:recipe_tabs_demo/pages/tabs/recipe_tabs.dart';
import 'package:recipe_tabs_demo/services/recipe_service.dart';

import 'package:recipe_tabs_demo/services/ingredient_service.dart';
import 'package:recipe_tabs_demo/services/recipe_ingredient_service.dart';

class RecipeEditorPage extends StatefulWidget {
  final int? recipeId;

  const RecipeEditorPage({
    super.key,
    this.recipeId,
  });

  @override
  State<RecipeEditorPage> createState() => _RecipeEditorPageState();
}

class _RecipeEditorPageState extends State<RecipeEditorPage> {
  final RecipeDraft draft = RecipeDraft();

  bool isLoading = false;

  @override
void initState() {
  super.initState();

  if (widget.recipeId != null) {
    setState(() {
      isLoading = true;
    });

    loadRecipe(widget.recipeId!);
  }
}

  Future<void> loadRecipe(int id) async {
  final db = await DatabaseService.database;

  final result = await db.query(
    "recipe",
    where: "id = ?",
    whereArgs: [id],
  );

  if (result.isNotEmpty) {
    draft.fromMap(result.first);
  }

  final ingredientResult = await db.rawQuery('''
  SELECT
    i.name,
    ri.amount,
    ri.unit
      FROM recipe_ingredient ri
      JOIN ingredient i ON i.id = ri.ingredient_id
      WHERE ri.recipe_id = ?
    ''', [id]);

for (final row in ingredientResult) {
  print(row);
}

draft.ingredients.clear();

for (final row in ingredientResult) {
  draft.ingredients.add(
    IngredientDraft(
      name: row['name'].toString(),
      amount: (row['amount'] as num).toDouble(),
      unit: row['unit'].toString(),
    ),
  );
}

  setState(() {
    isLoading = false;
  });
}

  // =========================
  //SAVE (INSERT / UPDATE)
  // =========================
  Future<void> saveAll() async {
    final recipeService = RecipeService();
    final ingredientService = IngredientService();
    final recipeIngredientService = RecipeIngredientService();

    if (draft.name.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Bitte einen Rezeptnamen eingeben"),
        ),
      );
      return;
    }

    int recipeId;

    //INSERT
    if (draft.id == null) {
      recipeId = await recipeService.insert(
        name: draft.name,
        source: draft.source,
        link: draft.link,
        cookTime: draft.cookTime,
        description: "",
        preparation: draft.preparation,
        photoPath: draft.photoPath,
        calories: draft.calories,
        protein: draft.protein,
        carbs: draft.carbs,
        fat: draft.fat,
      );

      draft.id = recipeId;
    }

    //UPDATE
    else {
      recipeId = draft.id!;

      await recipeService.update(
        id: recipeId,
        name: draft.name,
        source: draft.source,
        link: draft.link,
        cookTime: draft.cookTime,
        preparation: draft.preparation,
        photoPath: draft.photoPath,
        calories: draft.calories,
        protein: draft.protein,
        carbs: draft.carbs,
        fat: draft.fat,
      );
    }

//INGREDIENTS (JOIN TABLE)

await recipeIngredientService.deleteByRecipe(recipeId);

for (final ingredient in draft.ingredients) {
  final ingredientId =
      await ingredientService.getOrCreate(ingredient.name);

  await recipeIngredientService.add(
    recipeId,
    ingredientId,
    ingredient.amount,
    ingredient.unit,
  );
}

    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Rezept Editor"),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: saveAll,
          ),
        ],
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : RecipeTabs(draft: draft),
    );
  }
}