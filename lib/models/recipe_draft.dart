class RecipeDraft {
  int? id;
  String name = "";

  // InfoTab
  String source = "";
  String link = "";
  double cookTime = 0;

  // Preparation
  String preparation = "";

  // Ingredients
  List<IngredientDraft> ingredients = [];

  // Photo
  String photoPath = "";

  // Nutrition
  double calories = 0;
  double protein = 0;
  double carbs = 0;
  double fat = 0;
}

class IngredientDraft {
  String name;
  double amount;
  String unit;

  IngredientDraft({
    required this.name,
    required this.amount,
    required this.unit,
  });
}

extension RecipeDraftMapper on RecipeDraft {
  void fromMap(Map<String, dynamic> data) {
    id = data['id'] as int;

    name = data['name']?.toString() ?? '';
    source = data['source']?.toString() ?? '';
    link = data['link']?.toString() ?? '';
    preparation = data['preparation']?.toString() ?? '';
    photoPath = data['photo_path']?.toString() ?? '';

    cookTime = (data['cook_time'] ?? 0).toDouble();
    calories = (data['calories'] ?? 0).toDouble();
    protein = (data['protein'] ?? 0).toDouble();
    carbs = (data['carbs'] ?? 0).toDouble();
    fat = (data['fat'] ?? 0).toDouble();
  }
}