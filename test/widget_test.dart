import 'package:catalog_app/data/sample_products.dart';
import 'package:catalog_app/main.dart';
import 'package:catalog_app/pages/product_detail_page.dart';
import 'package:catalog_app/widgets/product_card.dart';
import 'package:catalog_app/widgets/product_tile.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Future<void> pumpApp(
  WidgetTester tester, {
  required double width,
  double height = 900,
  double textScale = 1,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(const MyApp());
  await tester.pumpAndSettle();
}

int gridColumns(WidgetTester tester) {
  final grid = tester.widget<GridView>(find.byType(GridView));
  final delegate =
      grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
  return delegate.crossAxisCount;
}

Brightness brightnessOf(WidgetTester tester) {
  return Theme.of(tester.element(find.byType(Scaffold).first)).brightness;
}

void main() {
  group('breakpoints', () {
    for (final width in [320.0, 599.0]) {
      testWidgets('$width px shows a list', (tester) async {
        await pumpApp(tester, width: width);
        expect(find.byType(ListView), findsOneWidget);
        expect(find.byType(GridView), findsNothing);
        expect(find.byType(ProductTile), findsWidgets);
      });
    }

    for (final width in [600.0, 839.0]) {
      testWidgets('$width px shows a two-column grid', (tester) async {
        await pumpApp(tester, width: width);
        expect(gridColumns(tester), 2);
        expect(find.byType(ProductCard), findsWidgets);
      });
    }

    for (final width in [840.0, 1400.0]) {
      testWidgets('$width px shows a three-column grid', (tester) async {
        await pumpApp(tester, width: width);
        expect(gridColumns(tester), 3);
        expect(find.byType(ProductCard), findsWidgets);
      });
    }
  });

  group('no overflow from 320 to 1400 px', () {
    for (final scale in [1.0, 1.5, 2.0]) {
      testWidgets('catalog at text scale $scale', (tester) async {
        for (var width = 320.0; width <= 1400; width += 20) {
          await pumpApp(tester, width: width, textScale: scale);
          expect(tester.takeException(), isNull, reason: 'width $width');
        }
      });

      testWidgets('detail page at text scale $scale', (tester) async {
        for (final width in [320.0, 599.0, 600.0, 840.0, 1400.0]) {
          await pumpApp(tester, width: width, textScale: scale);
          final card = find.byType(ProductCard);
          await tester.tap(
            card.evaluate().isEmpty
                ? find.byType(ProductTile).first
                : card.first,
          );
          await tester.pumpAndSettle();
          expect(find.byType(ProductDetailPage), findsOneWidget);
          expect(tester.takeException(), isNull, reason: 'width $width');
          await tester.pageBack();
          await tester.pumpAndSettle();
        }
      });
    }
  });

  group('detail navigation', () {
    testWidgets('tapping a list tile opens its detail page', (tester) async {
      await pumpApp(tester, width: 400);
      final product = sampleProducts[2];
      await tester.tap(find.text(product.name));
      await tester.pumpAndSettle();

      final detail = find.byType(ProductDetailPage);
      expect(detail, findsOneWidget);
      expect(find.byType(SingleChildScrollView), findsOneWidget);
      expect(find.text(product.description), findsOneWidget);
      expect(find.text(product.category), findsOneWidget);
      expect(find.text(product.priceLabel), findsOneWidget);
    });

    testWidgets('tapping a grid card opens its detail page', (tester) async {
      await pumpApp(tester, width: 1000);
      await tester.tap(find.byType(ProductCard).first);
      await tester.pumpAndSettle();

      expect(find.byType(ProductDetailPage), findsOneWidget);
      expect(find.text(sampleProducts.first.description), findsOneWidget);
    });
  });

  group('theme', () {
    testWidgets('the toggle switches between light and dark', (tester) async {
      await pumpApp(tester, width: 400);
      expect(brightnessOf(tester), Brightness.light);

      await tester.tap(find.byTooltip('Switch to dark mode'));
      await tester.pumpAndSettle();
      expect(brightnessOf(tester), Brightness.dark);

      await tester.tap(find.byTooltip('Switch to light mode'));
      await tester.pumpAndSettle();
      expect(brightnessOf(tester), Brightness.light);
    });
  });

  group('accessibility', () {
    for (final width in [400.0, 700.0, 1000.0]) {
      testWidgets('every image has a semantic label at $width px', (
        tester,
      ) async {
        await pumpApp(tester, width: width);
        final images = tester.widgetList<Image>(find.byType(Image));
        expect(images, isNotEmpty);
        for (final image in images) {
          expect(image.semanticLabel, isNotEmpty);
        }
      });
    }

    for (final dark in [false, true]) {
      testWidgets('meets tap target and contrast guidelines, dark: $dark', (
        tester,
      ) async {
        final handle = tester.ensureSemantics();
        await pumpApp(tester, width: 400);
        if (dark) {
          await tester.tap(find.byTooltip('Switch to dark mode'));
          await tester.pumpAndSettle();
        }
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        handle.dispose();
      });
    }
  });
}
