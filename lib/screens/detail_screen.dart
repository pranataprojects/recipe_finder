import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/recipe.dart';
import '../providers/recipe_provider.dart';

class DetailScreen extends StatelessWidget {
  final Recipe recipe;
  const DetailScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<RecipeProvider>();
    final isFav = p.favorites.contains(recipe.id);
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.title, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
            onPressed: () => context.read<RecipeProvider>().toggleFavorite(recipe.id),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(
              recipe.image,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder: (c, w, p) => p == null ? w : const SizedBox(height: 220, child: Center(child: CircularProgressIndicator())),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: -8,
            children: [
              if (recipe.readyInMinutes != null) Chip(label: Text("${recipe.readyInMinutes} min")),
              if (recipe.servings != null) Chip(label: Text("${recipe.servings} servings")),
              ...recipe.dishTypes.take(3).map((e) => Chip(label: Text(e))).toList(),
              ...recipe.diets.take(3).map((e) => Chip(label: Text(e))).toList(),
            ],
          ),
          const SizedBox(height: 16),
          Text("Ingredients", style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          ...recipe.ingredients.map((e) => ListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            leading: const Icon(Icons.check_circle_outline),
            title: Text(e),
          )),
          const SizedBox(height: 16),
          Text("Instructions", style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          if (recipe.instructions.isEmpty)
            const Text("No instructions available.")
          else
            ...recipe.instructions.asMap().entries.map((e) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(radius: 14, child: Text("${e.key + 1}")),
              title: Text(e.value),
            )),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
