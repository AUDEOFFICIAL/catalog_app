import 'package:catalog_app/models/product.dart';
import 'package:material_ui/material_ui.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: AspectRatio(
                    aspectRatio: 4 / 3,
                    child: Image.asset(
                      product.imagePath,
                      fit: BoxFit.cover,
                      semanticLabel: product.name,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(product.name, style: textTheme.headlineSmall),
                const SizedBox(height: 8),
                Chip(
                  avatar: const Icon(Icons.sell_outlined),
                  label: Text(product.category),
                ),
                const SizedBox(height: 8),
                Text(
                  product.priceLabel,
                  style: textTheme.titleLarge?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Text(product.description, style: textTheme.bodyLarge),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
