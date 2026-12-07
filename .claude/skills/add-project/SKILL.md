---
name: add-project
description: Use to add a new project to the portfolio (Projects tab: Flutter, Unity or Solidity) with photos and es/en texts.
---

# Add a project

Reference: commit `c6d8e75` added *inmertech* (`git show c6d8e75 --stat`). Projects are now data in `lib/data/projects.dart`.

## Steps
1. **Photos**: `assets/photos/<technology>/<project>/` with `<technology>` = `flutter` | `unity` | `solidity`; folder name in snake_case.
   Numbered, descriptive files (`0_login.png`, `1_portal_page.png`...) to fix the order.
2. **pubspec.yaml**: under `flutter: assets:` add the folder with trailing slash (`- assets/photos/flutter/<project>/`). Subfolders are NOT included automatically.
3. **Texts** (skill `i18n-texts`): in `lib/l10n/app_es.arb` and `app_en.arb`, inside the block for its technology (`@_PROYECT_TAB_FLUTTER` / `_UNITY` / `_SOLIDITY`), with the next free number N (`flutterContent6...`):
   - `<tec>ContentNTitle` (starts with `\u00B7 `, with dates), `<tec>ContentNSubtitle`, `<tec>ContentNTecnologies`
   - `<tec>ContentNImageKTitle` and `<tec>ContentNImageKDescription` for each photo K (1..n)
   - optional `<tec>ContentNUrlText1` if there is a link.
4. **Data** (no widget changes needed): in `lib/data/projects.dart`, add a `Project(...)` at the start of `projects` in its `ProjectSection` (newest first):
   ```dart
   Project(
     title: (l) => l.flutterContentNTitle,
     subtitle: (l) => l.flutterContentNSubtitle,
     technologies: (l) => l.flutterContentNTecnologies, // or null
     links: [ProjectLink(url: 'https://...', text: (l) => l.flutterContentNUrlText1)], // or const []
     images: [
       ProjectImage('assets/photos/flutter/<project>/0_x.png',
           (l) => l.flutterContentNImage1Title, (l) => l.flutterContentNImage1Description),
     ],
     shape: ProjectImageShape.landscape, // or .portrait (mobile screenshots)
   ),
   ```
   `landscape` = 450x250 (web/desktop), `portrait` = 250x350 (mobile apps). Literal link text (e.g. "Play Store"): `text: (_) => 'Play Store'`; `url: null` = text without link.
   Rendered by `projects_tab.dart` + `projects_tab_widgets/project_widgets.dart` (rows of 3 images; leftovers go in a last row).
5. **Regenerate**: `flutter gen-l10n` (or `flutter pub get`/`flutter run`, which do it with `generate: true`).
6. **Verify**: `flutter analyze`; open the Projects tab and check images load (if not, step 2 is missing) and both languages show text.

## Common errors
- Key in es but not in en: the generator warns about untranslated messages.
- Image path typo or undeclared folder -> broken image at runtime, not in analyze.
- A new technology = another `ProjectSection` in `projectSections` (icon in `assets/icons/`, key `<tec>Name`); the side jump button is created automatically. Check before doing it.
- Photos: max 1600 px on the long side and optimized PNG (Pillow: `quantize(256)` + `optimize=True` if not noticeable). The tab loads lazily, but total size counts for the download.
