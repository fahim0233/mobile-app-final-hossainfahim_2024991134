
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
}
