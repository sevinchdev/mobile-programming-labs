import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/details_cubit.dart';
import '../data/product_api.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen(this.id, {super.key});

  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (c) => DetailsCubit(c.read<ProductApi>())..load(id),
      child: Scaffold(
        appBar: AppBar(title: const Text('Details')),
        body: BlocBuilder<DetailsCubit, DetailsState>(
          builder: (context, state) => switch (state) {
            DetailsLoading() => const Center(child: CircularProgressIndicator()),
            DetailsError(:final message) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(message, textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => context.read<DetailsCubit>().load(id),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            DetailsLoaded(:final product) => ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  if (product.images.isNotEmpty)
                    SizedBox(
                      height: 220,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          for (final url in product.images)
                            Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: Image.network(
                                url,
                                width: 220,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const SizedBox(
                                  width: 220,
                                  child: Icon(Icons.broken_image),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 16),
                  Text(product.title,
                      style: Theme.of(context).textTheme.headlineSmall),
                  Text(
                    '\$${product.price.toStringAsFixed(2)} · ★ ${product.rating.toStringAsFixed(1)}',
                  ),
                  const SizedBox(height: 8),
                  Text(product.description),
                  const SizedBox(height: 8),
                  Text(
                    'Dimensions: ${product.dimensions.width} × '
                    '${product.dimensions.height} × ${product.dimensions.depth}',
                  ),
                  const Divider(height: 32),
                  Text('Reviews (${product.reviews.length})',
                      style: Theme.of(context).textTheme.titleMedium),
                  for (final r in product.reviews)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      isThreeLine: true,
                      title: Text('${'★' * r.rating}${'☆' * (5 - r.rating)}'),
                      subtitle: Text(
                        '${r.reviewerName} · ${r.date.toIso8601String().substring(0, 10)}\n${r.comment}',
                      ),
                    ),
                ],
              ),
          },
        ),
      ),
    );
  }
}