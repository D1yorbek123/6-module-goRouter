import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/product.dart';
import '../providers/home_provider.dart';
import '../router/app_router.dart';

/// Mahsulotlar bo'yicha qidiruv delegatasi.
///
/// Platzi Store darsidagidek `SearchDelegate`dan meros olib, o'zimizga mos
/// qidiruv sahifasini hosil qilamiz. Ma'lumot [HomeProvider] orqali
/// fakestoreapi'dan olinadi va nom bo'yicha filtrlanadi.
class ProductSearchDelegate extends SearchDelegate<Product?> {
  ProductSearchDelegate(this._provider);

  final HomeProvider _provider;

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () => query = '',
        ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) => _buildProductList(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildProductList(context);

  Widget _buildProductList(BuildContext context) {
    return FutureBuilder<List<Product>>(
      future: _provider.searchProducts(query),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Xatolik: ${snapshot.error}'));
        }
        final products = snapshot.data ?? [];
        if (products.isEmpty) {
          return const Center(child: Text('Mahsulot topilmadi'));
        }
        return ListView.separated(
          itemCount: products.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final product = products[index];
            return ListTile(
              leading: Container(
                width: 48,
                height: 48,
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: product.bgColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Image.network(
                  product.image,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stack) => const Icon(
                    Icons.image_not_supported_outlined,
                    size: 20,
                  ),
                ),
              ),
              title: Text(
                product.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
              onTap: () {
                // buildResults'dagi element tanlansa mos ProductScreen ochiladi.
                close(context, product);
                context.push(AppRoutes.productDetail, extra: product);
              },
            );
          },
        );
      },
    );
  }
}
