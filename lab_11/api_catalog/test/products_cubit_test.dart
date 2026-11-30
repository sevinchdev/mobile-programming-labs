import 'package:api_catalog/cubit/products_cubit.dart';
import 'package:api_catalog/data/product_api.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';

import 'helpers.dart';

void main() {
  blocTest<ProductsCubit, ProductsState>(
    'success: loading then loaded',
    build: () => ProductsCubit(
      ProductApi(client: MockClient((_) async => jsonResponse(pageJson()))),
    ),
    act: (cubit) => cubit.load(),
    expect: () => [isA<ProductsLoading>(), isA<ProductsLoaded>()],
  );

  blocTest<ProductsCubit, ProductsState>(
    'failure: loading then error',
    build: () => ProductsCubit(
      ProductApi(client: MockClient((_) async => jsonResponse({}, 500))),
    ),
    act: (cubit) => cubit.load(),
    expect: () => [isA<ProductsLoading>(), isA<ProductsError>()],
  );
}