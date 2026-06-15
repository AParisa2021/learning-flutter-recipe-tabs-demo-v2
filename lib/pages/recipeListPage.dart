import 'package:flutter/material.dart';
import 'package:recipe_tabs_demo/database/database_service.dart';
import 'package:recipe_tabs_demo/pages/recipe_editor_page.dart';
import 'package:recipe_tabs_demo/services/recipe_service.dart';
import '../services/recipe_query_service.dart';
import 'recipe_result_page.dart';

class RecipeListPage extends StatefulWidget {
  const RecipeListPage({super.key});

  @override
  State<RecipeListPage> createState() => _RecipeListPageState();
}

class _RecipeListPageState extends State<RecipeListPage> {
  final service = RecipeQueryService();

  List<Map<String, dynamic>> recipes = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<List<Map<String, dynamic>>> getAllRecipes() async {
  final db = await DatabaseService.database;

  return await db.query("recipe");
}

  Future<void> load() async {
    final result = await service.getAllRecipes();

    setState(() {
      recipes = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      appBar: AppBar(
        title: const Text("Rezepte"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const RecipeEditorPage(),
                ),
              );

              if (result == true) {
                load(); // Liste neu laden
              }
            },
          ),
        ],
      ),
        body: ListView.builder(
          itemCount: recipes.length,
          itemBuilder: (context, index) {
        final recipe = recipes[index];

          return ListTile(
          title: Text(recipe['name'] ?? ''),

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RecipeResultPage(
                  recipeId: recipe['id'],
                ),
              ),
            );
          },

          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RecipeEditorPage(
                        recipeId: recipe['id'] as int,
                      ),
                    ),
                  );
                },
              ),
              IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text("Rezept löschen?"),
                    content: const Text(
                      "Möchtest du dieses Rezept wirklich löschen?",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context, false); 
                        },
                        child: const Text("Nein"),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context, true); 
                        },
                        child: const Text("Ja"),
                      ),
                    ],
                  );
                },
              );

              if (confirm != true) return;

              final service = RecipeService();
              await service.delete(recipe['id'] as int);

              load(); 
                },
              ),
            ],
            ),      
          );
        }
      ),
    );
  }
}