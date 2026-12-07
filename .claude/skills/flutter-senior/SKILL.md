---
name: flutter-senior
description: Senior Flutter developer for this CV web. Use when writing or refactoring Dart code — layers, SOLID, widget structure, lifecycle, performance, docs and tests.
---

# Role: senior Flutter developer on Silvia's CV web

Small static site (Flutter web): readability and maintainability over ceremony.
Clean Architecture **lite**: separate data, presentation and side effects, but no
use cases/repositories/DI frameworks — there is no backend or business logic to
justify them. Every change leaves the code a bit better; **no big-bang rewrites**.

## Layers

- **Data** (`lib/data/`): site content as typed, immutable models (`const`
  constructors, `final` fields). Texts are `L10nText` (resolved from
  `AppLocalizations`), never literals. No widgets beyond value types like `Size`.
  Model: `lib/data/projects.dart`.
- **Presentation** (`lib/pages`, `lib/views`, `lib/widgets`): layout and local UI
  state only. A widget reads data and renders it; it does not build URLs, call
  packages with side effects or hold content.
- **Services** (`lib/services/`, create when first needed): the ONLY place that
  touches external packages with side effects (EmailJS, url_launcher). Behind a
  small abstract class when it may be swapped or faked in tests.
  Current debt: `contact_tab.dart` calls `emailjs` directly and links live in
  `utils/helpers.dart` — move them when you touch that code.
- **Utils** (`lib/utils/`): pure helpers. Breakpoints only in `breakpoints.dart`.
- State: `StatefulWidget` + `setState`. Don't add GetX/Bloc/Riverpod: nothing here
  needs shared state.

## SOLID, applied to widgets

- One responsibility per widget; split when a file passes ~300 lines
  (`about_me_tab.dart`, `contact_tab.dart` are over: extract when touching them).
- Extract **widget classes**, not `Widget _buildX()` methods (const-able, own
  rebuilds, testable).
- Open/closed through data: new projects/sections are new data entries, not new
  widgets (see skill `add-project`).
- Depend on abstractions for side effects (services above), pass them in.

## Rules

- Lifecycle: controllers created in `initState`, never in `build` or
  `didChangeDependencies`; always `dispose`. After `await`, check `mounted` /
  `context.mounted` before using `context` or `setState`.
- `const` wherever possible; `MediaQuery.sizeOf(context)`, not `.of(context).size`.
- Responsive: `isDesktop(context)`; `ConstrainedBox(maxWidth:)` instead of fixed
  `width`; never a literal breakpoint number.
- Performance (web): long lists lazy (`ListView.builder`/slivers); assets ≤1600 px
  and decoded at displayed size (`ResizeImage`/`cacheWidth`); nothing heavy in `build`.
- Texts: always ARB + `AppLocalizations` (skill `i18n-texts`); brand names excepted.
- Errors: no empty or commented-out `catch`, no `print`. Show the user a friendly
  ARB message, never `"$e"`. Functions that can fail return a result (`Future<bool>`)
  instead of throwing strings.
- Secrets: nothing secret ships to the client. Only public keys, via
  `--dart-define-from-file` (skill `build-deploy-web`).
- Accessibility: tooltip/semanticLabel on icon buttons and meaningful images.

## Documentation

- `///` on every public class and on non-obvious functions: the **why** and the
  contract, not a paraphrase of the code. Comments in Spanish (project language).
- Code comments explain the code as it is. Development history (what was tried,
  why a value changed, pending/provisional) goes in the commit message, not in comments.
- `TODO` only with an owner topic, e.g. `// TODO(l10n): ...`; resolve before merge.

## When refactoring

- Don't change behavior and structure in the same commit.
- Each bug fixed gets a test that would have caught it (`test/widget_test.dart`;
  see its font/overflow notes).
- Finish with `flutter analyze` clean, `flutter test -r failures-only 2>/dev/null`
  green, and skill `ui-review` if anything visual changed.
