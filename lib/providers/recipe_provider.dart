import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/recipe.dart';
import '../services/spoonacular_api.dart';

class RecipeProvider extends ChangeNotifier {
  final List<Recipe> _recipes = [];
  final Set<int> _favorites = {};
  String _query = "";
  String? _tag;
  bool _isLoading = false;
  bool _hasMore = true;
  int _offset = 0;

  List<Recipe> get recipes => List.unmodifiable(_recipes);
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;
  String get query => _query;
  String? get tag => _tag;
  Set<int> get favorites => _favorites;

  RecipeProvider() {
    _loadFavorites();
    fetch(reset: true);
  }

  Future<void> _loadFavorites() async {
    final sp = await SharedPreferences.getInstance();
    final ids = sp.getStringList("favorites") ?? [];
    _favorites
      ..clear()
      ..addAll(ids.map(int.parse));
    notifyListeners();
  }

  Future<void> _saveFavorites() async {
    final sp = await SharedPreferences.getInstance();
    await sp.setStringList("favorites", _favorites.map((e) => e.toString()).toList());
  }

  void toggleFavorite(int id) {
    if (_favorites.contains(id)) {
      _favorites.remove(id);
    } else {
      _favorites.add(id);
    }
    _saveFavorites();
    notifyListeners();
  }

  void setQuery(String q) {
    _query = q;
    fetch(reset: true);
  }

  void setTag(String? t) {
    _tag = t;
    fetch(reset: true);
  }

  Future<void> fetch({bool reset = false}) async {
    if (_isLoading) return;
    if (reset) {
      _recipes.clear();
      _offset = 0;
      _hasMore = true;
      notifyListeners();
    }
    _isLoading = true;
    notifyListeners();
    try {
      final items = await SpoonacularApi.searchRecipes(
        query: _query,
        dietOrTag: _tag,
        offset: _offset,
        number: 20,
      );
      if (items.isEmpty) {
        _hasMore = false;
      } else {
        _recipes.addAll(items);
        _offset += items.length;
        _hasMore = items.length >= 20;
      }
    } catch (e) {
      _hasMore = false;
      debugPrint("Fetch error: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
