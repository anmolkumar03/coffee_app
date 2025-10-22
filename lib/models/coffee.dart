import 'dart:convert';

class Coffee {
  final int id;
  final String title;
  final String description;
  final List<String> ingredients;
  final String image;

  Coffee({
    required this.id,
    required this.title,
    required this.description,
    required this.ingredients,
    required this.image,
  });

  factory Coffee.fromJson(Map<String, dynamic> json) {
    // --- Robust ID parsing ---
    final dynamic idValue = json['id'];
    final int parsedId = idValue is int
        ? idValue
        : int.tryParse(idValue.toString()) ?? 0;

    // --- Robust ingredients parsing ---
    // The API sometimes returns ingredients as a JSON string instead of a list.
    List<String> ingredientsList = [];
    final dynamic ingredientsValue = json['ingredients'];

    if (ingredientsValue is List) {
      ingredientsList = List<String>.from(ingredientsValue);
    } else if (ingredientsValue is String) {
      try {
        // Attempt to decode the string as a JSON list.
        ingredientsList = List<String>.from(jsonDecode(ingredientsValue));
      } catch (e) {
        // If decoding fails, default to an empty list.
        ingredientsList = [];
      }
    }

    return Coffee(
      id: parsedId,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      ingredients: ingredientsList,
      image: json['image'] ?? '',
    );
  }
}
