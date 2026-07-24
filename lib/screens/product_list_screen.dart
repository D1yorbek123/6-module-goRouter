import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../l10n/app_localizations.dart';
import '../models/product.dart';
import '../providers/catalog_provider.dart';
import '../providers/home_provider.dart';
import '../router/app_router.dart';
import '../theme/neumorphic_container.dart';
import '../widgets/language_button.dart';
import '../widgets/product_search_delegate.dart';
import '../models/cart.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Infinite scrolling: skroll oxiriga yaqinlashganda keyingi qismni yuklaymiz.
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final provider = context.read<HomeProvider>();
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      provider.loadMore();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  /// API kategoriya nomlarini ("men's clothing") chiroyli ko'rinishga keltiradi.
  String _prettyCategory(String category) {
    return category
        .split(' ')
        .map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');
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
                        onPressed: () {
                          // showSearch orqali SearchDelegate ochiladi.
                          showSearch(
                            context: context,
                            delegate: ProductSearchDelegate(
                              context.read<HomeProvider>(),
                            ),
                          );
                        },
                        icon: Icon(
                          Icons.search,
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.85,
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
            // --- Kategoriyalar (category api) ---
            _CategoryBar(prettyCategory: _prettyCategory),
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
            // --- Mahsulotlar (product api) + pagination + pull to refresh ---
            Expanded(
              child: Consumer<HomeProvider>(
                builder: (context, provider, _) {
                  if (provider.isLoading && provider.products.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (provider.error != null && provider.products.isEmpty) {
                    return _ErrorView(
                      message: provider.error!,
                      onRetry: provider.fetchProduct,
                    );
                  }
                  if (provider.products.isEmpty) {
                    return const Center(child: Text('Mahsulot topilmadi'));
                  }
                  return RefreshIndicator(
                    onRefresh: provider.onRefresh,
                    child: GridView.builder(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.72,
                      ),
                      itemCount: provider.products.length,
                      itemBuilder: (context, index) {
                        return _ProductCard(product: provider.products[index]);
                      },
                    ),
                  );
                },
              ),
            ),
            // Pagination yuklanish indikatori.
            Consumer<HomeProvider>(
              builder: (context, provider, _) {
                if (!provider.isLoadingMore) return const SizedBox.shrink();
                return const Padding(
                  padding: EdgeInsets.only(bottom: 12),
                  child: Center(
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Kategoriya tab'lari: "All" + fakestoreapi kategoriyalari.
class _CategoryBar extends StatelessWidget {
  final String Function(String) prettyCategory;
  const _CategoryBar({required this.prettyCategory});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SizedBox(
      height: 40,
      child: Consumer2<CatalogProvider, HomeProvider>(
        builder: (context, catalog, home, _) {
          if (catalog.isLoading && catalog.categories.isEmpty) {
            return const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Align(
                alignment: Alignment.centerLeft,
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            );
          }
          // null => "All" tab.
          final tabs = <String?>[null, ...catalog.categories];
          return ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: tabs.length,
            itemBuilder: (context, index) {
              final category = tabs[index];
              final isSelected = home.selectedCategory == category;
              final label =
                  category == null ? 'All' : prettyCategory(category);
              return GestureDetector(
                onTap: () => home.selectCategory(category),
                child: Container(
                  margin: const EdgeInsets.only(right: 28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        label,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w400,
                          color: isSelected
                              ? theme.colorScheme.primary
                              : theme.colorScheme.onSurface
                                  .withValues(alpha: 0.4),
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
          );
        },
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.wifi_off_rounded, size: 56, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: onRetry,
              child: const Text('Qayta urinish'),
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
                child: _NetworkProductImage(url: product.image),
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

/// Network rasmni yuklash/xatolik holatlari bilan ko'rsatuvchi widget.
class _NetworkProductImage extends StatelessWidget {
  final String url;
  const _NetworkProductImage({required this.url});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.contain,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return const Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) => Icon(
        Icons.image_not_supported_outlined,
        color: Colors.grey[400],
        size: 32,
      ),
    );
  }
}
