import 'package:api_catalog/bloc/search_bloc.dart';
import 'package:api_catalog/bloc/search_event.dart';
import 'package:api_catalog/bloc/search_state.dart';
import 'package:api_catalog/data/product_api.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';

import 'helpers.dart';

void main() {
  blocTest<SearchBloc, SearchState>(
    'phone gives loading then results',
    build: () => SearchBloc(
      ProductApi(client: MockClient((_) async => jsonResponse(pageJson()))),
    ),
    act: (bloc) => bloc.add(const SearchSubmitted('phone')),
    expect: () => [isA<SearchLoading>(), isA<SearchResults>()],
  );

  blocTest<SearchBloc, SearchState>(
    'blank query gives only SearchIdle',
    build: () => SearchBloc(
      ProductApi(client: MockClient((_) async => jsonResponse(pageJson()))),
    ),
    act: (bloc) => bloc.add(const SearchSubmitted(' ')),
    expect: () => [isA<SearchIdle>()],
  );
}