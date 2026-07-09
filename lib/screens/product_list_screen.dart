import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../l10n/app_localizations.dart';
import '../models/product.dart';
import '../router/app_router.dart';
import '../theme/neumorphic_container.dart';
import '../widgets/language_button.dart';
import '../models/cart.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  int _selectedCategory = 0;
  final List<String> _categories = [
    'New',
    'Furniture',
    'Electronic',
    'Fashion',
  ];

  List<Product> get _filteredProducts {
    if (_selectedCategory == 0) return Product.all;
    return Product.all
        .where((p) => p.category == _categories[_selectedCategory])
        .toList();
  }

  String _categoryLabel(AppLocalizations l10n, String category) {
    switch (category) {
      case 'New':
        return l10n.categoryNew;
      case 'Furniture':
        return l10n.furniture;
      case 'Electronic':
        return l10n.electronic;
      case 'Fashion':
        return l10n.fashion;
      default:
        return category;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      l10n.productList,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.displayMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const LanguageButton(),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.search,
                          color: theme.colorScheme.onSurface.withValues(alpha:
                            0.85,
                          ),
                          size: 28,
                        ),
                      ),
                      AnimatedBuilder(
                        animation: CartManager.instance,
                        builder: (context, _) {
                          final cartCount = CartManager.instance.totalCount;
                          return Stack(
                            children: [
                              IconButton(
                                onPressed: () {
                                  context.push(AppRoutes.cart);
                                },
                                icon: Icon(
                                  Icons.shopping_bag_outlined,
                                  color: theme.colorScheme.onSurface
                                      .withValues(alpha: 0.85),
                                  size: 28,
                                ),
                              ),
                              if (cartCount > 0)
                                Positioned(
                                  right: 4,
                                  top: 4,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.primary,
                                      shape: BoxShape.circle,
                                    ),
                                    constraints: const BoxConstraints(
                                      minWidth: 16,
                                      minHeight: 16,
                                    ),
                                    child: Text(
                                      '$cartCount',
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 9,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final isSelected = _selectedCategory == index;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedCategory = index),
                    child: Container(
                      margin: const EdgeInsets.only(right: 28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _categoryLabel(l10n, _categories[index]),
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                              color: isSelected
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.onSurface.withValues(alpha: 
                                      0.4,
                                    ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          if (isSelected)
                            Container(
                              height: 3,
                              width: 24,
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primary,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 24, top: 8),
              child: Align(
                alignment: Alignment.centerRight,
                child: Icon(
                  Icons.grid_view_rounded,
                  color: Colors.grey[400],
                  size: 22,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.72,
                ),
                itemCount: _filteredProducts.length,
                itemBuilder: (context, index) {
                  final product = _filteredProducts[index];
                  return _ProductCard(product: product);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Product product;
  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Product model obyekti extra orqali uzatiladi.
        context.push(AppRoutes.productDetail, extra: product);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: NeumorphicContainer(
              margin: const EdgeInsets.symmetric(vertical: 4),
              padding: const EdgeInsets.all(16),
              borderRadius: BorderRadius.circular(24),
              color: product.bgColor,
              child: Center(
                child: Image.asset(product.image, fit: BoxFit.contain),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Builder(
            builder: (context) {
              final theme = Theme.of(context);
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  Icon(
                    Icons.more_horiz,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.45),
                    size: 22,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

