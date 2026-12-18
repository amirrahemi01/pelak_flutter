# Contributing

Thanks for helping! The most useful contributions are **data fixes**.

## Fixing or adding plate data

1. Edit `assets/data/plates.json` (format in the README).
2. Use the official spelling of city names.
3. Mention your source (official list, Wikipedia page, etc.) in the pull
   request description. Unsourced changes can't be merged.
4. Run `flutter test` before opening the PR.

## Code changes

- `flutter analyze` and `flutter test` must pass (CI checks both).
- Keep the UI text in friendly, conversational Persian.
- Keep the app offline: no network calls, no analytics.

## Reporting a wrong mapping

Open an issue with the plate code, the letter, what the app shows, what it
should show and a source.
