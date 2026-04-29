# Screens Guide (Beginner Friendly)

This folder contains UI screens (pages) for your Flutter app.

## Start Here

- Open `lib/main.dart` first: this is the app entry point.
- Then see which screen is loaded first (usually with `home:` or routes).
- In your project, `lib/screens/home_screen.dart` is the main working screen.

## How `home_screen.dart` works

`HomeScreen` is a `StatefulWidget` because its UI changes when:
- the user picks an image,
- a request is loading,
- predictions are returned,
- or an error happens.

### State variables

- `_image`: selected image file from camera/gallery.
- `_isLoading`: true while waiting for API response.
- `_error`: error message shown to user.
- `_predictions`: list of prediction results from backend.

### Main methods

- `_pickImage(...)`: opens gallery/camera and stores selected image.
- `_analyze()`: sends selected image to `ApiService.predict(...)`.

### UI flow

1. User selects image from **Gallery** or **Camera**.
2. Image preview appears.
3. User taps **Analyze Image**.
4. Loading spinner appears.
5. Results list (label + confidence) or error message appears.

## Recommended learning path (for first Flutter app)

1. Learn widget basics:
   - `Scaffold`, `AppBar`, `Column`, `Row`, `Expanded`, `ListView`.
2. Understand state updates:
   - Read every `setState(...)` in `home_screen.dart`.
3. Follow async flow:
   - `Future`, `async/await`, `try/catch/finally`.
4. Inspect service layer:
   - Open `lib/services/api_service.dart` next.
5. Practice:
   - Change button text/colors and run app.
   - Add one extra field to each prediction tile.

## Run the project

From project root:

```bash
flutter pub get
flutter run
```

If Flutter is not installed yet, start here:
- [Flutter install guide](https://docs.flutter.dev/get-started/install)
