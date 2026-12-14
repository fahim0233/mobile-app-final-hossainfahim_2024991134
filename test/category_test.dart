
import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/category.dart';

void main() {
  test('Category should be created from JSON', () {
    final json = {
      'idCategory': '1',
      'strCategory': 'Beef',
      'strCategoryThumb': 'https://example.com/beef.jpg',
      'strCategoryDescription': 'Beef recipes',
    };

    final category = Category.fromJson(json);

    expect(category.id, '1');
    expect(category.name, 'Beef');
    expect(category.image, 'https://example.com/beef.jpg');
    expect(category.description, 'Beef recipes');
  });
  test('Category should handle missing fields', () {
  final json = <String, dynamic>{};

  final category = Category.fromJson(json);

  expect(category.id, '');
  expect(category.name, '');
  expect(category.image, '');
  expect(category.description, '');
});
test('Category should convert numeric values to strings', () {
  final json = <String, dynamic>{
    'idCategory': 1,
    'strCategory': 'Beef',
  };

  final category = Category.fromJson(json);

  expect(category.id, '1');
  expect(category.name, 'Beef');
});
}
