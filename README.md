# Meal Recipes – Flutter

Flutter апликација за прегледување категории и рецепти преку TheMealDB API.

## Функционалности

- Приказ на категории со слика и краток опис.
- Пребарување категории.
- Приказ на јадења во GridView според избраната категорија.
- Пребарување јадења преку TheMealDB `search.php` endpoint, ограничено на избраната категорија.
- Детали за рецепт: слика, состојки, инструкции и YouTube линк кога е достапен.
- Рандом рецепт преку `random.php`.

## Користени API endpoints

- `categories.php`
- `filter.php?c={category}`
- `search.php?s={query}`
- `lookup.php?i={id}`
- `random.php`

## Структура

```text
lib/
  models/
  screens/
  services/
  widgets/
  main.dart
```

## Стартување

Потребно е да имате инсталирано Flutter SDK.

```bash
flutter pub get
flutter run
```

Апликацијата користи јавен API од [TheMealDB](https://www.themealdb.com/api.php).
