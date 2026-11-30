import 'package:api_catalog/data/product_api.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';

import 'helpers.dart';

void main() {
  test('getProducts returns one product from a mocked page', () async {
    final api = ProductApi(
      client: MockClient((_) async => jsonResponse(pageJson())),
    );

    final page = await api.getProducts();

    expect(page.products.length, 1);
    expect(page.products.first.title, 'Essence Mascara Lash Princess');
  });

  test('getProduct throws ApiException on 404', () async {
    final api = ProductApi(
      client: MockClient((_) async => jsonResponse({'message': 'not found'}, 404)),
    );

    await expectLater(api.getProduct(0), throwsA(isA<ApiException>()));
  });
}