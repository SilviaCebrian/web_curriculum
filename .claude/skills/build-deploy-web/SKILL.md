---
name: build-deploy-web
description: Use to build the web, set up EmailJS keys (emailjs.json), publish it (GitHub Pages) or verify with analyze/tests.
---

# Build and verification

## First: `emailjs.json`
- The contact form (emailjs) reads its keys with `String.fromEnvironment`, passed at build with `--dart-define-from-file=emailjs.json`.
- Create: `cp emailjs.example.json emailjs.json` and fill `EMAILJS_SERVICE_KEY`, `EMAILJS_TEMPLATE_KEY`, `EMAILJS_PUBLIC_KEY`. It is in `.gitignore`. Don't paste the values in chat, commits or skills; don't read or show `emailjs.json`.
- **Never** put the EmailJS private key: everything in the web build is public. `flutter_dotenv` and the `dotenv` asset are no longer used (the old local `dotenv` file is ignored and not bundled).
- Without `--dart-define-from-file` the app builds and starts, but submitting the form shows an error SnackBar.

## Commands
```
flutter pub get
flutter gen-l10n                      # if ARB touched
flutter analyze
flutter test -r failures-only 2>/dev/null
flutter run -d chrome --dart-define-from-file=emailjs.json   # development
flutter build web --dart-define-from-file=emailjs.json --base-href /curriculum/   # output in build/web
```
- `web/index.html` uses `$FLUTTER_BASE_HREF`: always pass `--base-href`. The web is served under `/curriculum/` (GitHub Pages: https://silviacebrian.github.io/curriculum/). For another path: `flutter build web --base-href /other/` (with `/` if at the domain root).
- In Git Bash, prefix `MSYS_NO_PATHCONV=1` or `/curriculum/` becomes a Windows path and the build fails.
- After building, check nothing private leaks: `grep -rl PRIVATE build/web` must be empty.

## Publish
- Copy the contents of `build/web` to the GitHub Pages repo/branch of the `curriculum` site. `build/` is git-ignored.

## Verification and warnings
- `test/widget_test.dart` is the template counter test (doesn't belong to the app) and will fail; don't "fix" it unless asked, or replace it with a real smoke test.
- `flutter analyze` is the main check; UI changes are tested with skill `ui-review`. Smoke test: `flutter test -r failures-only 2>/dev/null`.
- Updating packages or migrating l10n: see `i18n-texts`; run analyze afterwards.
