import 'dart:convert';
import 'dart:io';

import 'package:api_catalog/models/product.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Product.fromJson parses the saved fixture', () {
    final raw = File('test/fixtures/product.json').readAsStringSync();
    final json = jsonDecode(raw) as Map<String, dynamic>;

    final product = Product.fromJson(json);

    expect(product.title, 'Essence Mascara Lash Princess');
    expect(product.price, isA<double>());
    expect(product.price, 9.99);
    expect(product.tags.length, 2);
    expect(product.reviews.length, 3);
  });

  test('Product.fromJson handles missing brand and tags', () {
    final json = <String, dynamic>{
      'id': 1,
      'title': 'No Brand Item',
      'price': 10,
      'rating': 4,
      'thumbnail': 'https://example.com/a.png',
      'dimensions': {'width': 1, 'height': 2, 'depth': 3},
      'reviews': <dynamic>[],
    };

    final product = Product.fromJson(json);

    expect(product.brand, isNull);
    expect(product.tags, isEmpty);
    expect(product.price, 10.0);
  });
}