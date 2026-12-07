# curriculum_web

Silvia's personal CV (Flutter web, dark, es/en). Published at https://silviacebrian.github.io/curriculum/.
Replies to Silvia in Spanish. Skills have a `SKILL.es.md` reference translation that is never loaded — when editing a skill, update both.

## Commands
- `flutter pub get` / `flutter gen-l10n` (after touching `lib/l10n/*.arb`)
- `flutter analyze`
- `flutter test -r failures-only 2>/dev/null`
- `flutter run -d chrome --dart-define-from-file=emailjs.json` / `flutter build web --dart-define-from-file=emailjs.json --base-href /curriculum/`
- `emailjs.json` (root, git-ignored; copy of `emailjs.example.json`) holds only EmailJS public keys. Never the private key. Don't read or commit it.

## Structure
- `lib/main.dart`, `lib/pages/home_page.dart` (tabs; breakpoint in `lib/utils/breakpoints.dart`)
- `lib/views/` (base, desktop, mobile), `lib/theme/my_theme.dart`, `lib/utils/helpers.dart` (links)
- `lib/widgets/{tabs,header,custom}`; projects in `widgets/tabs/projects_tab_widgets/`
- `lib/l10n/app_es.arb` (template) and `app_en.arb`
- `assets/photos/<flutter|unity|solidity>/<project>/`, fonts in `assets/fonts/`

## Conventions
- Lowercase folders; texts always via AppLocalizations; theme via `Theme.of(context)`.

## Skills (`.claude/skills/`)
- `flutter-senior`: layers, SOLID, lifecycle, performance, docs and tests when writing or refactoring Dart.
- `flutter-ui`: UI, theme, fonts, breakpoints and tweaks without breaking responsiveness.
- `add-project`: add a project (photos, pubspec, ARB, Entry) to the portfolio.
- `i18n-texts`: add/change es/en texts and regenerate l10n.
- `build-deploy-web`: EmailJS keys (dart-define), web build, base-href and verification.
- `ui-review`: screenshots (4 widths × 4 tabs, `tool/ui_screenshots.sh`) and visual review.

## Agents (`.claude/agents/`)
- `ui-reviewer` (Sonnet): builds, captures and returns prioritized visual problems; doesn't edit.
