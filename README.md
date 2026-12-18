# Catalog App

**Name:** RON AUDEMAR ROBLES
**Lab:** MOBPROG Lab 02, Responsive Catalog UI

A two-screen Flutter product catalog. It shows a list on phones and a grid on wider screens, opens a detail page when you tap a product, and has light and dark Material 3 themes with a toggle.

## Layout notes

I used LayoutBuilder so the catalog page checks how much width it has and picks a layout from that. The breakpoints are 600 and 840 pixels, which follow the Material 3 window sizes. Below 600 px, like on a phone, it shows a list because one column is easier to scroll and tap. From 600 to 839 px it shows a grid with two columns, and from 840 px up it shows three columns, so bigger screens can show more products with bigger pictures. The images keep the same shape so they don't stretch, and the cards are tall enough for their text so nothing overflows, even with a bigger font size.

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
