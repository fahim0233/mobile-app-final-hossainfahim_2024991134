# Recipe Explorer App

**Mobile App Design – Final Project (2026-2)**

## Developer Information

- **Name:** Hossain Fahim
- **Student ID:** 2024991134
- **App Name:** Recipe Explorer
- **Framework:** Flutter 3.50.1
- **Dart Version:** 3.14.0

## Project Description

Recipe Explorer is a Flutter mobile application that allows users to discover recipes from different food categories, search for meals, view detailed cooking instructions, and save their favorite recipes.

The application retrieves recipe information from TheMealDB API and uses local storage to save favorite recipes.

## Features

1. **Home Screen:** Browse meal categories with images and names.
2. **Meal List:** View meals belonging to a selected category.
3. **Recipe Details:** View recipe images, names, categories, countries, ingredients, measurements, and cooking instructions.
4. **Search:** Search for recipes by meal name.
5. **Favorites:** Add and remove favorite recipes.
6. **Bottom Navigation:** Navigate between Home, Search, and Favorites.
7. **Loading and Error Handling:** Display loading indicators, error messages, and Retry buttons.
8. **About Screen:** Display application and developer information.

## Technologies Used

- Flutter
- Dart
- TheMealDB API
- HTTP package
- Shared Preferences
- Material UI

## Installation and Setup

### 1. Clone the repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### 2. Open the project folder

```bash
cd YOUR_PROJECT_FOLDER
```

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Run the application

```bash
flutter run
```

## Screenshots

Add at least three screenshots of your running application.

Save them inside a folder named `screenshots/`.

- Home Screen
- Recipe Details Screen
- Favorites Screen

## Project Structure

```text
lib/
├── main.dart
├── models/
│   ├── category.dart
│   └── meal.dart
├── services/
│   ├── meal_api.dart
│   └── favorites_storage.dart
└── screens/
    ├── main_navigation.dart
    ├── home_screen.dart
    ├── search_screen.dart
    ├── favorites_screen.dart
    ├── about_screen.dart
    ├── category_meals_screen.dart
    └── recipe_details_screen.dart
```

## API

Recipe information is provided by:

[TheMealDB](https://www.themealdb.com/api.php)

## Optional Extensions

To be updated if additional features beyond the required project specifications are implemented.

## License

This project was developed for academic purposes as part of the Mobile App Design course.
