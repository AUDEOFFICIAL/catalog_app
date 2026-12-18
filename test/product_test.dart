import 'dart:io';

import 'package:catalog_app/data/sample_products.dart';
import 'package:catalog_app/models/product.dart';
import 'package:flutter_test/flutter_test.dart';

Product productWithPrice(double price) => Product(
  id: 'x',
  name: 'Test',
  price: price,
  category: 'Test',
  imagePath: 'assets/images/mug.png',
  description: 'Test',
);

void main() {
  group('priceLabel', () {
    test('adds the peso sign and two decimals', () {
      expect(productWithPrice(89).priceLabel, '₱89.00');
      expect(productWithPrice(349.5).priceLabel, '₱349.50');
    });

    test('adds commas to large prices', () {
      expect(productWithPrice(1234.5).priceLabel, '₱1,234.50');
      expect(productWithPrice(1234567).priceLabel, '₱1,234,567.00');
    });
  });

  group('sampleProducts', () {
    test('has at least eight products with unique ids', () {
      expect(sampleProducts.length, greaterThanOrEqualTo(8));
      final ids = sampleProducts.map((p) => p.id).toSet();
      expect(ids.length, sampleProducts.length);
    });

    test('every image file exists in assets/images', () {
      for (final product in sampleProducts) {
        expect(product.imagePath, startsWith('assets/images/'));
        expect(
          File(product.imagePath).existsSync(),
          isTrue,
          reason: product.imagePath,
        );
      }
    });
  });
}
