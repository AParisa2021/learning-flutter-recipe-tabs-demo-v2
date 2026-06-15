import 'dart:io';
import 'package:flutter/material.dart';
import 'package:recipe_tabs_demo/database/database_service.dart';

class RecipeResultPage extends StatefulWidget {
  final int recipeId;

  const RecipeResultPage({
    super.key,
    required this.recipeId,
  });

  @override
  State<RecipeResultPage> createState() => _RecipeResultPageState();
}

class _RecipeResultPageState extends State<RecipeResultPage> {
  bool isLoading = true;

  Map<String, dynamic>? recipeInfo;
  List<Map<String, dynamic>> ingredients = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final db = await DatabaseService.database;

    final recipeResult = await db.query(
      "recipe",
      where: "id = ?",
      whereArgs: [widget.recipeId],
      limit: 1,
    );

    final ingredientResult = await db.rawQuery('''
      SELECT 
        i.name AS ingredient_name,
        ri.amount,
        ri.unit
          FROM recipe_ingredient ri
          JOIN ingredient i ON i.id = ri.ingredient_id
          WHERE ri.recipe_id = ?
        ''', [widget.recipeId]);

    setState(() {
      if (recipeResult.isNotEmpty) {
        recipeInfo = recipeResult.first;
      }

      ingredients = ingredientResult;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final recipeName =
        (recipeInfo?['name'] ?? "Unknown Recipe").toString();
    final preparation =
        (recipeInfo?['preparation'] ?? "").toString();
    final source =
        (recipeInfo?['source'] ?? "").toString();
    final link =
        (recipeInfo?['link'] ?? "").toString();

    final cookTime = recipeInfo?['cook_time'] ?? 0;
    final calories = recipeInfo?['calories'] ?? 0;
    final protein = recipeInfo?['protein'] ?? 0;
    final carbs = recipeInfo?['carbs'] ?? 0;
    final fat = recipeInfo?['fat'] ?? 0;

    final photoPath = (recipeInfo?['photo_path'] ?? "").toString();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0066FF),
        title: Text(recipeName),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          // =========================
          // FOTO
          // =========================
          if (photoPath.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                File(photoPath),
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            )
          else
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Icon(Icons.image, size: 60),
              ),
            ),

          const SizedBox(height: 12),

          // =========================
          // INFO
          // =========================
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Info",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                  "⏱ Kochzeit: ${cookTime.toString().replaceAll('.', ',')} min",
                  ),
                  Text("📌 Quelle: $source"),
                  Text("🔗 Link: $link"),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // =========================
          // PREPARATION
          // =========================
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Zubereitung",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    preparation.isNotEmpty
                        ? preparation
                        : "No preparation available.",
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // =========================
          // NUTRITION
          // =========================
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Nährwertangaben",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _nutritionItem(
                      "Kalorien",
                      calories.toString().replaceAll('.', ','),
                      ),
                      _nutritionItem(
                      "Protein",
                      "${protein.toString().replaceAll('.', ',')} g",
                      ),
                                          _nutritionItem(
                      "Kohlenhydrate",
                      "${carbs.toString().replaceAll('.', ',')} g",
                      ),
                                          _nutritionItem(
                      "Fett",
                      "${fat.toString().replaceAll('.', ',')} g",
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // =========================
          // INGREDIENTS
          // =========================
          Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Zutaten",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            for (final item in ingredients)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        item['ingredient_name'].toString(),
                      ),
                    ),
                    Text(
                    "${item['amount'].toString().replaceAll('.', ',')} ${item['unit']}",
                      style: const TextStyle(
                      fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _nutritionItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
