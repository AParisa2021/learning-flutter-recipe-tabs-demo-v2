import 'package:flutter/material.dart';
import 'package:recipe_tabs_demo/models/recipe_draft.dart';
import 'package:recipe_tabs_demo/pages/tabs/recipe_info_tab.dart';
import 'package:recipe_tabs_demo/pages/tabs/recipe_ingredient_tab.dart';
import 'package:recipe_tabs_demo/pages/tabs/recipe_nutrition_tab.dart';
import 'package:recipe_tabs_demo/pages/tabs/recipe_photo_tab.dart';
import 'package:recipe_tabs_demo/pages/tabs/recipe_preparation_tab.dart';

class RecipeTabs extends StatelessWidget {
  final RecipeDraft draft;

  const RecipeTabs({
    super.key,
    required this.draft,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Column(
        children: [
          const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: "Info"),
              Tab(text: "Zutaten"),
              Tab(text: "Zubereitung"),
              Tab(text: "Nährwerte"),
              Tab(text: "Foto"),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                RecipeInfoTab(draft: draft),
                RecipeIngredientTab(draft: draft),
                RecipePreparationTab(draft: draft),
                RecipeNutritionTab(draft: draft),
                RecipePhotoTab(draft: draft),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

