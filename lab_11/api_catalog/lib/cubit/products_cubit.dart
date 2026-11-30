import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/product_api.dart';
import '../models/product.dart';

sealed class ProductsState {
  const ProductsState();
}

final class ProductsLoading extends ProductsState {
  const ProductsLoading();
}

final class ProductsError extends ProductsState {
  const ProductsError(this.message);
  final String message;
}

final class ProductsLoaded extends ProductsState {
  const ProductsLoaded(
    this.products, {
    required this.total,
    this.loadingMore = false,
  });

  final List<Product> products;
  final int total;
  final bool loadingMore;

  bool get hasMore => products.length < total;

  ProductsLoaded copyWith({bool? loadingMore}) => ProductsLoaded(
        products,
        total: total,
        loadingMore: loadingMore ?? this.loadingMore,
      );
}

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this._api) : super(const ProductsLoading());

  final ProductApi _api;

  Future<void> load() async {
    emit(const ProductsLoading());
    await _fetchFirstPage();
  }

  /// Pull-to-refresh: keeps the old list on screen until new data arrives.
  Future<void> refresh() => _fetchFirstPage();

  Future<void> _fetchFirstPage() async {
    try {
      final page = await _api.getProducts();
      if (isClosed) return;
      emit(ProductsLoaded(page.products, total: page.total));
    } on ApiException catch (e) {
      if (!isClosed) emit(ProductsError(e.message));
    }
  }

  Future<void> loadMore() async {
    final current = state;
    if (current is! ProductsLoaded || !current.hasMore || current.loadingMore) {
      return; // guard: a second tap sends no second request
    }
    emit(current.copyWith(loadingMore: true));
    try {
      final page = await _api.getProducts(skip: current.products.length);
      if (isClosed) return;
      emit(ProductsLoaded(
        [...current.products, ...page.products],
        total: page.total,
      ));
    } on ApiException {
      if (!isClosed) emit(current); // keep the list we already have
    }
  }
}