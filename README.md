# SI — Superior Intelligence

A calm, slightly mystical Flutter app for **dream interpretation** and **fortune / future readings**.

This first milestone is the **project scaffold**: cosmic Material 3 theming, reusable glow cards, and a `go_router` navigation shell with placeholder screens for Home, Dreams, Readings, and Profile.

## Run

```bash
flutter pub get
flutter run
```

Web:

```bash
flutter run -d chrome
```

## Stack choices

- **State management:** Riverpod (`flutter_riverpod`)
- **Navigation:** `go_router` with `StatefulShellRoute` (bottom nav)
- **Theming:** Material 3, default **dark cosmic** (deep indigo / purple + gold), with a working light mode
- **Type:** Cinzel (display) + Outfit (UI), bundled under `assets/fonts/` (SIL Open Font License)

Feature logic (AI backend, Firebase, onboarding, journal persistence) is intentionally not wired yet.

## Layout

```
lib/
  main.dart
  app/            # SiApp, theme, router, shell
  core/           # copy, spacing, fonts
  features/
    home/
    dreams/
    readings/
    profile/
  shared/widgets/ # cosmic background, glow card, SI mark, ambient orb
```

## Quality

```bash
flutter analyze
flutter test
```

Readings are for reflection and entertainment — not medical, legal, or financial advice.
