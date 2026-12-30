# Contributing to Cloud Feed

First off, thank you for considering contributing to Cloud Feed! It's people like you that make Cloud Feed such a great tool.

## Where do I go from here?

If you've noticed a bug or have a feature request, make sure to check if there's already an issue open for it. If not, open a new issue!

## Fork & create a branch

If this is something you think you can fix, then fork Cloud Feed and create a branch with a descriptive name.

A good branch name would be (where issue #325 is the ticket you're working on):

```sh
git checkout -b 325-add-image-support
```

## Get the test suite running

Make sure you're using the required version of the Flutter SDK (currently `^3.12.2`).

```sh
flutter pub get
flutter test
```

## Implement your fix or feature

At this point, you're ready to make your changes! Feel free to ask for help; everyone is a beginner at first 😸

## View your changes

```sh
flutter run
```

## Code Quality Requirements

- **Clean Architecture:** Ensure your changes respect the separation of concerns (Core, Domain, Data, Presentation).
- **Linting:** We use strict linting rules. Ensure your code passes all analyzer checks (`flutter analyze`).
- **State Management:** All business logic and UI state should be handled via `flutter_bloc`.
- **Formatting:** Format your code using `dart format .` before committing.

## Make a Pull Request

At this point, you should switch back to your master branch and make sure it's up to date with Cloud Feed's master branch:

```sh
git remote add upstream git@github.com:yourusername/cloud_feed_app.git
git checkout main
git pull upstream main
```

Then update your feature branch from your local copy of main, and push it!

```sh
git checkout 325-add-image-support
git rebase main
git push --set-upstream origin 325-add-image-support
```

Finally, go to GitHub and make a Pull Request.

## Keeping your Pull Request updated

If a maintainer asks you to "rebase" your PR, they're saying that a lot of code has changed, and that you need to update your branch so it's easier to merge.
