import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_finder/app.dart';

void main() {
  testWidgets('App builds and shows title', (tester) async {
    await tester.pumpWidget(const RecipeFinderApp());
    expect(find.text('Recipe Finder'), findsOneWidget);
  });
}
