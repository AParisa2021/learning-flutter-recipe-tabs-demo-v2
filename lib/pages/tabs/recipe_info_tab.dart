import 'package:flutter/material.dart';
import 'package:recipe_tabs_demo/models/recipe_draft.dart';
import 'package:recipe_tabs_demo/utils/number_parser.dart';
import 'package:flutter/services.dart';

class RecipeInfoTab extends StatefulWidget {
  final RecipeDraft draft;

  const RecipeInfoTab({
    super.key,
    required this.draft,
  });

  @override
  State<RecipeInfoTab> createState() => _RecipeInfoTabState();
}

class _RecipeInfoTabState extends State<RecipeInfoTab> {
  late final TextEditingController nameController;
  late final TextEditingController sourceController;
  late final TextEditingController linkController;
  late final TextEditingController cookingTimeController;

  @override
void initState() {
  super.initState();

  nameController = TextEditingController(text: widget.draft.name);
  sourceController = TextEditingController(text: widget.draft.source);
  linkController = TextEditingController(text: widget.draft.link);
  cookingTimeController = TextEditingController(
  text: widget.draft.cookTime
      .toStringAsFixed(1)
      .replaceAll('.', ','),
  );
}

  @override
  void dispose() {
    nameController.dispose();
    sourceController.dispose();
    linkController.dispose();
    cookingTimeController.dispose();
    super.dispose();
  }

  void _syncToDraft() {
    widget.draft.name = nameController.text;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
          controller: nameController,
          decoration: const InputDecoration(labelText: "Rezeptname"),
          onChanged: (v) => widget.draft.name = v,
        ),

        TextField(
          controller: sourceController,
          decoration: const InputDecoration(labelText: "Quelle"),
          onChanged: (v) => widget.draft.source = v,
        ),

        TextField(
          controller: linkController,
          decoration: const InputDecoration(labelText: "Link"),
          onChanged: (v) => widget.draft.link = v,
        ),

        TextField(
          controller: cookingTimeController,
          decoration: const InputDecoration(labelText: "Kochzeit (Minuten)"),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (v) {
            widget.draft.cookTime = parseNumber(v);
          },
        ),
        ],
      ),
    );
  }
}