# Noorva Flutter Assignment

Flutter implementation of the Noorva screens based on the shared design reference.

## What is included

- Home experience with greeting bubble, priority conversation card, guide artwork, and prompt panel
- Noorva Guide experience with a dedicated guidance state and animated transition from home
- Reusable widgets for top bar, message bubble, input panel, icon buttons, and priority card
- Responsive centered layout for mobile widths with adaptive sizing
- Asset-driven UI using the provided files inside `assets/images`

## Project structure

```text
lib/
  app/
  core/
    constants/
    theme/
    widgets/
  features/
    home/presentation/
    guide/presentation/
```

## Run locally

```bash
flutter pub get
flutter run
```

## Validation

```bash
dart analyze lib test
flutter test
flutter build apk --release
```

## Notes

- The current build uses the provided asset pack already present in `assets/images/`
- UI spacing, copy, and interactions are set up so we can continue refining them against the Figma details in the next pass
