import 'package:flutter/material.dart';
import 'package:recipe_tabs_demo/models/recipe_draft.dart';

class RecipePreparationTab extends StatefulWidget {
  final RecipeDraft draft;

  const RecipePreparationTab({
    super.key,
    required this.draft,
  });

  @override
  State<RecipePreparationTab> createState() => _RecipePreparationTabState();
}

class _RecipePreparationTabState extends State<RecipePreparationTab> {
  late final TextEditingController preparationController;

  @override
  void initState() {
    super.initState();

    preparationController = TextEditingController(
      text: widget.draft.preparation,
    );
  }

  @override
  void dispose() {
    preparationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.menu_book,
                color: Color(0xFF0066FF),
              ),
              SizedBox(width: 8),
              Text(
                "Preparation",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Expanded(
            child: TextField(
              controller: preparationController,
              maxLines: null,
              expands: true,
              textAlignVertical: TextAlignVertical.top,
              decoration: const InputDecoration(
                hintText:
                    "1. Gemüse schneiden...\n2. Topf erhitzen...\n3. Für 10 Minuten kochen...",
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
              onChanged: (value) {
                widget.draft.preparation = value;
              },
            ),
          ),
        ],
      ),
    );
  }
}