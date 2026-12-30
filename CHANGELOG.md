# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-12-30

### Added
- Initial release of Cloud Feed App.
- Clean Architecture implementation (Core, Data, Domain, Presentation).
- Fetch mock posts from JSONPlaceholder API using `dio`.
- Offline caching and persistence using `shared_preferences`.
- State management implemented with `flutter_bloc`.
- Dependency injection setup using `get_it`.
- Pagination and pull-to-refresh on the post list.
- Search functionality to filter posts.
- Native sharing capabilities via `share_plus`.
- Like/Bookmark toggle functionality for posts.
- Glassmorphism UI elements and Hero animations.
- Light and Dark mode theme support.
- Comprehensive widget test suite.
