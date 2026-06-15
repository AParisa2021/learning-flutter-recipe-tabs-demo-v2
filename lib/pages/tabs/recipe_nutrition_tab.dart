import 'package:flutter/material.dart';
import 'package:recipe_tabs_demo/models/recipe_draft.dart';
import 'package:recipe_tabs_demo/utils/number_parser.dart';

class RecipeNutritionTab extends StatefulWidget {
  final RecipeDraft draft;

  const RecipeNutritionTab({
    super.key,
    required this.draft,
  });

  @override
  State<RecipeNutritionTab> createState() => _RecipeNutritionTabState();
}

class _RecipeNutritionTabState extends State<RecipeNutritionTab> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [

          _buildField(
            label: "Kalorien",
            icon: Icons.local_fire_department,
            value: widget.draft.calories,
            onChanged: (v) => widget.draft.calories = parseNumber(v),
          ),

          const SizedBox(height: 16),

          _buildField(
            label: "Protein (g)",
            icon: Icons.fitness_center,
            value: widget.draft.protein,
            onChanged: (v) => widget.draft.protein = parseNumber(v),
          ),

          const SizedBox(height: 16),

          _buildField(
            label: "Kohlenhydrate (g)",
            icon: Icons.grain,
            value: widget.draft.carbs,
            onChanged: (v) => widget.draft.carbs = parseNumber(v),
          ),

          const SizedBox(height: 16),

          _buildField(
            label: "Fett (g)",
            icon: Icons.opacity,
            value: widget.draft.fat,
            onChanged: (v) => widget.draft.fat = parseNumber(v),
          ),
        ],
      ),
    );
  }

  Widget _buildField({
    required String label,
    required IconData icon,
    required num value,
    required Function(String) onChanged,
  }) {
    return TextFormField(
      initialValue: value.toString(),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
      onChanged: onChanged,
    );
  }
}