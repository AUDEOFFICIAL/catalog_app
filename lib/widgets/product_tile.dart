import 'package:catalog_app/models/product.dart';
import 'package:material_ui/material_ui.dart';

class ProductTile extends StatelessWidget {
  const ProductTile({super.key, required this.product, required this.onTap});

  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          product.imagePath,
          width: 56,
          height: 56,
          fit: BoxFit.cover,
          semanticLabel: product.name,
        ),
      ),
      title: Text(product.name),
      subtitle: Text(product.priceLabel),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
