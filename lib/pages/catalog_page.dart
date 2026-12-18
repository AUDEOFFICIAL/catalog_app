import 'package:catalog_app/models/product.dart';
import 'package:catalog_app/pages/product_detail_page.dart';
import 'package:catalog_app/widgets/product_card.dart';
import 'package:catalog_app/widgets/product_tile.dart';
import 'package:material_ui/material_ui.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({
    super.key,
    required this.items,
    required this.isDark,
    required this.onToggleTheme,
  });

  final List<Product> items;
  final bool isDark;
  final VoidCallback onToggleTheme;

  void _openDetail(BuildContext context, Product product) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => ProductDetailPage(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Product Catalog',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            onPressed: onToggleTheme,
            tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          if (width < 600) {
            return ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final product = items[index];
                return ProductTile(
                  product: product,
                  onTap: () => _openDetail(context, product),
                );
              },
            );
          }

          final columns = width < 840 ? 2 : 3;
          final cardWidth = (width - 24 - 12 * (columns - 1)) / columns;
          final lineHeight = MediaQuery.textScalerOf(context).scale(16) * 1.5;

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: cardWidth * 3 / 4 + lineHeight * 2 + 40,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final product = items[index];
              return ProductCard(
                product: product,
                onTap: () => _openDetail(context, product),
              );
            },
          );
        },
      ),
    );
  }
}
