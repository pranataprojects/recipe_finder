import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/recipe_provider.dart';
import '../widgets/recipe_card.dart';
import '../widgets/search_input.dart';
import 'detail_screen.dart';

const tags = [
  {"label":"All","value":null},
  {"label":"Vegetarian","value":"vegetarian"},
  {"label":"Vegan","value":"vegan"},
  {"label":"Gluten Free","value":"gluten free"},
  {"label":"Ketogenic","value":"ketogenic"},
  {"label":"Paleo","value":"paleo"},
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _controller = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      final p = context.read<RecipeProvider>();
      if (_controller.position.pixels > _controller.position.maxScrollExtent - 600) {
        if (!p.isLoading && p.hasMore) {
          p.fetch();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<RecipeProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Recipe Finder"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: SearchInput(
              initial: p.query,
              onChanged: (v) => context.read<RecipeProvider>().setQuery(v),
            ),
          ),
          SizedBox(
            height: 48,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, i) {
                final t = tags[i];
                final selected = (t["value"] as String?) == p.tag || (t["value"] == null && p.tag == null);
                return ChoiceChip(
                  label: Text(t["label"] as String),
                  selected: selected,
                  onSelected: (_) => context.read<RecipeProvider>().setTag(t["value"] as String?),
                );
              },
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemCount: tags.length,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => context.read<RecipeProvider>().fetch(reset: true),
              child: GridView.builder(
                controller: _controller,
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.7,
                ),
                itemCount: p.recipes.length + (p.hasMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index >= p.recipes.length) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  final r = p.recipes[index];
                  return OpenContainer(
                    closedElevation: 0,
                    closedShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    transitionType: ContainerTransitionType.fadeThrough,
                    openBuilder: (_, __) => DetailScreen(recipe: r),
                    closedBuilder: (_, open) => RecipeCard(recipe: r, onTap: open),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
