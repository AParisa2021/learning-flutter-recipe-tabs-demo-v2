import 'package:flutter/material.dart';
import 'package:recipe_tabs_demo/utils/number_parser.dart';
import '../../models/recipe_draft.dart';
import 'package:flutter/services.dart';

class RecipeIngredientTab extends StatefulWidget {
  final RecipeDraft draft;

  const RecipeIngredientTab({
    super.key,
    required this.draft,
  });

  @override
  State<RecipeIngredientTab> createState() => _RecipeIngredientTabState();
}

class _RecipeIngredientTabState extends State<RecipeIngredientTab> {
  final nameController = TextEditingController();
  final amountController = TextEditingController();
  final unitController = TextEditingController();

  void addIngredient() {
    final name = nameController.text.trim();
    final amount = parseNumber(amountController.text);
    final unit = unitController.text.trim();

    if (name.isEmpty) return;

    setState(() {
      widget.draft.ingredients.add(
        IngredientDraft(
          name: name,
          amount: amount,
          unit: unit,
        ),
      );

      nameController.clear();
      amountController.clear();
      unitController.clear();
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    amountController.dispose();
    unitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: nameController,
            decoration: const InputDecoration(labelText: "Zutatenname"),
          ),
          TextField(
            controller: amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(labelText: "Menge"),
          ),
          TextField(
            controller: unitController,
            decoration: const InputDecoration(labelText: "Einheit (g, Kg, Stk...)"),
          ),
          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: addIngredient,
            child: const Text("Zutat hinzufügen"),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: widget.draft.ingredients.length,
              itemBuilder: (context, index) {
                final i = widget.draft.ingredients[index];
                // return ListTile(
                //   title: Text(i.name),
                //   subtitle: Text("${i.amount} ${i.unit}"),
                // );
                return ListTile(
                title: Text(i.name),
                subtitle: Text(
                "${i.amount.toString().replaceAll('.', ',')} ${i.unit}",
                ),

                onTap: () {
                  setState(() {
                    nameController.text = i.name;
                    amountController.text =
                      i.amount.toString().replaceAll('.', ',');
                    unitController.text = i.unit;

                    widget.draft.ingredients.removeAt(index);
                  });
                },

                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    setState(() {
                      widget.draft.ingredients.removeAt(index);
                    });
                  },
                ),
              );
              },
            ),
          ),
        ],
      ),
    );
  }
}