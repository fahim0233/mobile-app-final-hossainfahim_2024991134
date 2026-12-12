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
4. **Search:** Search for recipes by meal name, with a message when no results are found.
5. **Favorites:** Add and remove favorite recipes. Favorites remain saved after restarting the application.
6. **Bottom Navigation:** Navigate between Home, Search, and Favorites.
7. **Loading and Error Handling:** Display loading indicators, error messages, and Retry buttons.
8. **About Screen:** Display the developer's photo, name, student ID, course, and application information.

## Technologies Used

- Flutter
- Dart
- TheMealDB API
- HTTP package
- Shared Preferences
- Material UI package

## Installation and Setup

### 1. Clone the repository

```bash
git clone https://github.com/fahim0233/mobile-app-final-hossainfahim_2024991134.git
```

### 2. Open the project folder

```bash
cd mobile-app-final-hossainfahim_2024991134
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

### Home Screen

![Home Screen](screenshots/home_screen.png)

### Recipe Details Screen

![Recipe Details Screen](screenshots/recipe_details.png)

### Favorites Screen

![Favorites Screen](screenshots/favorites_screen.png)

## Project Structure

```text
recipe_explorer/
├── assets/
│   └── fahim_photo.jpeg
├── screenshots/
│   ├── home_screen.png
│   ├── recipe_details.png
│   └── favorites_screen.png
├── lib/
│   ├── main.dart
│   ├── models/
│   │   ├── category.dart
│   │   └── meal.dart
│   ├── services/
│   │   ├── meal_api.dart
│   │   └── favorites_storage.dart
│   └── screens/
│       ├── main_navigation.dart
│       ├── home_screen.dart
│       ├── search_screen.dart
│       ├── favorites_screen.dart
│       ├── about_screen.dart
│       ├── category_meals_screen.dart
│       └── recipe_details_screen.dart
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## API

Recipe information is provided by:

[TheMealDB](https://www.themealdb.com/api.php)

## Additional Improvements

- Refresh button on the Home screen.
- Refresh button on the Favorites screen.
- Improved search results and empty-result message.
- Developer profile photo and student information in the About screen.

## License

This project was developed for academic purposes as part of the Mobile App Design course.