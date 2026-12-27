# Cooking, Up!

A small Flutter recipe app for browsing meals by category, viewing ingredients and preparation steps, saving favourites, and filtering meals by dietary preferences.

## Features

- Browse recipes by category.
- Open a recipe to see its ingredients, steps, duration, difficulty, and cost level.
- Save or remove favourite recipes.
- Filter recipes by gluten-free, lactose-free, vegetarian, and vegan options.

## Run the app

Install Flutter, then run these commands from the project directory:

```sh
flutter pub get
flutter run
```

The repository includes Android, iOS, and web platform folders. Use a configured emulator, device, or browser target when running the app.

## Project structure

- `lib/data` contains the meal model and sample recipe data.
- `lib/provider` contains Riverpod providers for meals, filters, and favourites.
- `lib/screens` contains the app screens.
- `lib/widgets` contains reusable UI widgets.
- `test` contains the widget smoke test.

## Data

Recipes are currently provided by local sample data; the project does not configure a backend or persist favourites and filters across restarts. Recipe images are loaded from remote URLs and need an internet connection.
