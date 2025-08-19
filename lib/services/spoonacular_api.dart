import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/recipe.dart';

class SpoonacularApi {
  static final String _base = "https://api.spoonacular.com";
  static String get _key {
    final k = dotenv.env["SPOONACULAR_API_KEY"];
    if (k == null || k.isEmpty) {
      throw Exception("Missing SPOONACULAR_API_KEY in assets/.env");
    }
    return k;
  }

  static Future<List<Recipe>> searchRecipes({
    String query = "",
    String? dietOrTag,
    int offset = 0,
    int number = 20,
  }) async {
    final uri = Uri.parse("$_base/recipes/complexSearch").replace(queryParameters: {
      "apiKey": _key,
      "query": query,
      "number": "$number",
      "offset": "$offset",
      "addRecipeInformation": "true",
      "instructionsRequired": "true",
      if (dietOrTag != null && dietOrTag.isNotEmpty) "diet": dietOrTag,
    });

    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception("API error ${res.statusCode}: ${res.body}");
    }
    final data = json.decode(res.body);
    final results = (data["results"] as List?) ?? [];
    return results.map((j) => Recipe.fromJson(j)).toList();
  }
}
