class Recipe {
  final int id;
  final String title;
  final String image;
  final int? readyInMinutes;
  final int? servings;
  final String? summary; // HTML from API
  final List<String> cuisines;
  final List<String> dishTypes;
  final List<String> diets;
  final List<String> ingredients;
  final List<String> instructions;

  Recipe({
    required this.id,
    required this.title,
    required this.image,
    this.readyInMinutes,
    this.servings,
    this.summary,
    this.cuisines = const [],
    this.dishTypes = const [],
    this.diets = const [],
    this.ingredients = const [],
    this.instructions = const [],
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    List<String> ingredients = [];
    if (json["extendedIngredients"] is List) {
      ingredients = (json["extendedIngredients"] as List)
          .map((e) => e["original"]?.toString() ?? "")
          .where((e) => e.isNotEmpty)
          .toList();
    }

    List<String> instructions = [];
    if (json["analyzedInstructions"] is List && json["analyzedInstructions"].isNotEmpty) {
      final steps = json["analyzedInstructions"][0]["steps"] as List?;
      if (steps != null) {
        instructions = steps.map((s) => s["step"]?.toString() ?? "").where((s) => s.isNotEmpty).toList();
      }
    }

    return Recipe(
      id: json["id"],
      title: json["title"] ?? "Untitled",
      image: json["image"] ?? "",
      readyInMinutes: json["readyInMinutes"],
      servings: json["servings"],
      summary: json["summary"],
      cuisines: (json["cuisines"] as List?)?.map((e) => e.toString()).toList() ?? [],
      dishTypes: (json["dishTypes"] as List?)?.map((e) => e.toString()).toList() ?? [],
      diets: (json["diets"] as List?)?.map((e) => e.toString()).toList() ?? [],
      ingredients: ingredients,
      instructions: instructions,
    );
  }
}
