import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recetario/models/meal.dart';
import 'package:recetario/services/favorites_provider.dart';
import 'package:recetario/widgets/search_form.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _json = {
  'idMeal': '1',
  'strMeal': 'Arrabiata',
  'strCategory': 'Pasta',
  'strArea': 'Italian',
  'strMealThumb': 'x.jpg',
  'strIngredient1': 'Penne',
  'strMeasure1': '1 pound',
  'strIngredient2': '',
};

void main() {
  test('Meal.fromJson arma la lista de ingredientes', () {
    final meal = Meal.fromJson(_json);
    expect(meal.name, 'Arrabiata');
    expect(meal.ingredients, ['Penne 1 pound']);
  });

  test('Meal.fromJson tolera campos nulos', () {
    final meal = Meal.fromJson({'idMeal': '2'});
    expect(meal.name, 'Sin nombre');
    expect(meal.ingredients, isEmpty);
  });

  test('toJson y fromJson conservan los datos', () {
    final meal = Meal.fromJson(_json);
    expect(Meal.fromJson(meal.toJson()).ingredients, meal.ingredients);
  });

  test('FavoritesProvider guarda y quita favoritos', () async {
    SharedPreferences.setMockInitialValues({});
    final favs = FavoritesProvider();
    final meal = Meal.fromJson(_json);
    await favs.toggle(meal);
    expect(favs.isFavorite('1'), isTrue);
    await favs.toggle(meal);
    expect(favs.isFavorite('1'), isFalse);
  });

  testWidgets('SearchForm muestra error si el texto es corto', (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: SearchForm(onSearch: (_) {})),
    ));
    await tester.enterText(find.byType(TextFormField), 'ab');
    await tester.tap(find.byIcon(Icons.search));
    await tester.pump();
    expect(find.text('Usa al menos 3 letras'), findsOneWidget);
  });
}
