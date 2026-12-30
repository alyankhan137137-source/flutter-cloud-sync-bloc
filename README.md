# Cloud Feed

A professional Flutter application demonstrating Clean Architecture, State Management, and advanced UI features.

## Overview

Cloud Feed is a mock social/news feed application that retrieves real data from a public REST API (JSONPlaceholder). It displays the data in a beautiful, adaptive UI using modern Flutter capabilities.

### Key Features
* **Offline Caching:** Uses `shared_preferences` to persist data locally, ensuring you can view your feed even when you don't have internet access.
* **Search / Filtering:** Type in the Search bar to instantly filter the loaded posts.
* **Post Sharing:** Share your favorite posts directly to other apps using `share_plus` and the native OS share sheet.
* **Like / Bookmark:** Toggle the like button on posts (updates the local BLoC state without re-rendering the whole tree).
* **Pull-to-Refresh & Pagination:** Smoothly refresh the feed and scroll down to seamlessly load more posts via the API.
* **Dark / Light Mode:** Automatically adapts to the user's system preferences using a primary blue theme.
* **Hero Animations:** Seamlessly transition between the list and detail pages with an animated profile avatar.

## Architecture

This application strictly adheres to Clean Architecture and uses `flutter_bloc` for state management, coupled with `get_it` for dependency injection.

### Layers

1.  **Core:** Contains shared utilities like NetworkInfo (for online/offline detection), error definitions (Failures), and the AppTheme.
2.  **Domain:** The business logic layer. Contains the `Post` entity and abstract definitions for Repositories.
3.  **Data:** Implementations of Repositories and DataSources. Includes remote API calls (`dio`) and local caching (`shared_preferences`).
4.  **Presentation (UI & State):** 
    *   **State (`BLoC`):** Manages pagination, sorting, search queries, and local "like" interactions.
    *   **UI (`Widgets`):** The visible components of the app. Includes modern `CustomScrollView` and `SliverAppBar` headers.

## Getting Started

### Requirements
* Flutter SDK (`>=3.12.2`)

### Installation & Running
1. Clone this repository.
2. Run `flutter pub get` to download the dependencies.
3. Connect a physical device or start an emulator.
4. Run `flutter run` to launch the application.

## Testing
Run the widget test suite using the standard flutter test command:
```bash
flutter test
```
*(Note: To test shared preferences, `SharedPreferences.setMockInitialValues({})` is initialized during setup).*
