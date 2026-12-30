# Cloud Feed

[![Flutter](https://img.shields.io/badge/Flutter-%E2%89%A53.12.2-02569B?logo=flutter)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-%E2%89%A53.0.0-0175C2?logo=dart)](https://dart.dev/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

A professional Flutter application demonstrating Clean Architecture, State Management (BLoC), Dependency Injection (GetIt), and advanced UI features.

## Overview

Cloud Feed is a production-ready mock social/news feed application that retrieves real data from a public REST API ([JSONPlaceholder](https://jsonplaceholder.typicode.com/)). It displays the data in a beautiful, adaptive UI using modern Flutter capabilities, highlighting best practices for scalable app development.

## Screenshots

*(Placeholder for Screenshots. Add your images to an `assets/screenshots` folder and link them here.)*

| Light Mode | Dark Mode | Detail View |
| :---: | :---: | :---: |
| <img src="https://via.placeholder.com/250x500.png?text=List+Light" alt="Light Mode" width="200"/> | <img src="https://via.placeholder.com/250x500.png?text=List+Dark" alt="Dark Mode" width="200"/> | <img src="https://via.placeholder.com/250x500.png?text=Detail+View" alt="Detail View" width="200"/> |

## 🌟 Key Features

*   **Offline Support:** Uses `shared_preferences` to persist data locally, ensuring content is available even without internet access.
*   **State Management:** Robust state handling using `flutter_bloc` for predictable state transitions and separation of concerns.
*   **Search & Filtering:** Real-time search capabilities to instantly filter loaded posts.
*   **Native Sharing:** Share your favorite posts directly to other apps using `share_plus` and the native OS share sheet.
*   **Interactive UI:** Toggle the like button on posts (updates the local BLoC state without re-rendering the entire widget tree).
*   **Pagination:** Seamlessly load more posts via the API as the user scrolls down (infinite scrolling).
*   **Pull-to-Refresh:** Smoothly refresh the feed to fetch the latest data.
*   **Adaptive Theming:** Automatically adapts to the user's system preferences (Dark/Light mode).
*   **Fluid Animations:** Hero animations for seamless transitions between list and detail pages.

## 🏗️ Architecture

This application strictly adheres to **Clean Architecture** principles to separate concerns, making the codebase testable, maintainable, and scalable.

```text
lib/
├── core/                   # Shared utilities, network info, errors, theme
├── data/                   # Data layer implementations
│   ├── datasources/        # Remote (Dio) and Local (SharedPrefs) data sources
│   ├── models/             # Data transfer objects (DTOs)
│   └── repositories/       # Repository implementations
├── domain/                 # Business logic layer (Framework independent)
│   ├── entities/           # Core business objects
│   └── repositories/       # Abstract repository interfaces
├── presentation/           # UI and State layer
│   ├── bloc/               # BLoC state management
│   ├── pages/              # App screens
│   └── widgets/            # Reusable UI components
├── injection_container.dart# Dependency injection setup (GetIt)
└── main.dart               # App entry point
```

## 🚀 Getting Started

### Requirements
*   Flutter SDK (`>=3.12.2`)
*   Dart SDK (`>=3.0.0`)

### Installation & Running

1.  **Clone this repository**
    ```bash
    git clone https://github.com/yourusername/cloud_feed_app.git
    cd cloud_feed_app
    ```

2.  **Install dependencies**
    ```bash
    flutter pub get
    ```

3.  **Run the app**
    *   Connect a physical device or start an emulator/simulator.
    *   Execute the run command:
    ```bash
    flutter run
    ```

## 🧪 Testing

The project includes a suite of widget and unit tests to ensure reliability. 

Run the test suite using the standard flutter test command:
```bash
flutter test
```
*(Note: To test shared preferences, `SharedPreferences.setMockInitialValues({})` is initialized during setup).*

## 🤝 Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for details on our code of conduct and the process for submitting pull requests.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
