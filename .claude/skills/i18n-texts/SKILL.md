---
name: i18n-texts
description: Use to add, change or delete any visible text of the web (Spanish/English) and regenerate localization.
---

# Texts (l10n)

## Files
- `lib/l10n/app_es.arb`: template (base language). `lib/l10n/app_en.arb`: translation.
- Generation config: `l10n.yaml` in the root (may be migrating from `l20n.yaml`; check which exists). Uses `template-arb-file: app_es.arb`.
- `pubspec.yaml` has `flutter: generate: true`.

## Flow
1. Add the key in **both** ARB files, in the right block (`@_GENERAL_CONTENT`, `@_HOME_TAB`, `@_ABOUT_TAB`, `@_PROYECT_TAB_FLUTTER|UNITY|SOLIDITY`, `@_CONTACT_TAB_`). Same name, roughly same order.
2. camelCase keys: `flutterContent5Title`, `unityContent8Image2Description`...
3. Regenerate: `flutter gen-l10n`.
4. Use it: `AppLocalizations.of(context)!.myKey`. The AppLocalizations import is the one already in `lib/main.dart` (change it the same way in new files; don't assume the path).
5. `flutter analyze`.

## Rules
- No hardcoded strings in widgets (except proper link names like "Play Store"/"App Store", which already are literal in `CustomHref`).
- Special characters in JSON: `\u00B7` for the middle dot in project titles; escaped double quotes `\"`.
- If the text has markup/variables use ARB placeholders (`{name}` + `@key` block); check an existing one first.
- To change just a sentence: edit both languages, don't touch Dart code.
- Delete a key: remove from both ARB and confirm with grep it's unused (`grep -rn myKey lib`).
- Languages supported in `main.dart`: `en` and `es`. A new language = new `app_xx.arb` + add it to `supportedLocales`.
- The Projects tab text is long; keep es/en with the same key structure.
