# Catalog App

**Name:** RON AUDEMAR ROBLES
**Lab:** MOBPROG Lab 02, Responsive Catalog UI

A two-screen Flutter product catalog. It shows a list on phones and a grid on wider screens, opens a detail page when you tap a product, and has light and dark Material 3 themes with a toggle.

## Layout notes

The catalog page uses `LayoutBuilder`, so it picks a layout from the width it actually gets, and the breakpoints follow the Material 3 window size classes. Below 600 px (compact) it shows a `ListView.builder` of `ProductTile`s, because a single column with a small thumbnail is the easiest to scan and tap on a phone. From 600 to 839 px (medium) it switches to a two-column `GridView.builder` of `ProductCard`s, and from 840 px up (expanded) it uses three columns, so wider screens show bigger pictures instead of long empty rows. Each card keeps its image at 4:3 with `AspectRatio` so pictures never stretch, and the grid row height is the image height plus room for two lines of text that grows with the system font size, so nothing overflows from 320 to 1400 px, even at 2x text. The detail page limits its content to 720 px wide so the image and description stay easy to read on large screens.

## Screenshots

### List (below 600 px)

![List layout on a narrow screen](screenshots/list.png)

### Two-column grid (600 to 839 px)

![Two-column grid](screenshots/grid_2_columns.png)

### Three-column grid (840 px and up)

![Three-column grid](screenshots/grid_3_columns.png)

### Detail screen

![Detail screen for the Ceramic Mug](screenshots/detail.png)

### Dark mode

![Three-column grid in dark mode](screenshots/dark_mode.png)

## Project structure

```
lib/
  main.dart                    MyApp, holds the ThemeMode and the toggle
  models/product.dart          Product class
  data/sample_products.dart    eight sample products
  widgets/product_tile.dart    list item
  widgets/product_card.dart    grid card
  pages/catalog_page.dart      responsive catalog screen
  pages/product_detail_page.dart
assets/images/                 product pictures
```

## Run it

```
flutter pub get
flutter run -d chrome
```

## Check it

```
flutter analyze
flutter test
```

## Image credits

The product pictures use Microsoft Fluent Emoji artwork (MIT License) on gradient backgrounds.
