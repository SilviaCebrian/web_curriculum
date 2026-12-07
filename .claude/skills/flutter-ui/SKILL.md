---
name: flutter-ui
description: Use when touching the web UI (colors, margins, alignment, fonts, moving/creating widgets) without breaking responsiveness.
---

# CV UI (Flutter web)

## Structure
- `lib/main.dart`: MaterialApp with `myTheme`, l10n delegates and `HomePage`.
- `lib/pages/home_page.dart`: `Scaffold` with `SideLayout` (linkedin/github icons on the left) + `LayoutBuilder`.
  **Main breakpoint: `isDesktopWidth(constraints.maxWidth)` (`lib/utils/breakpoints.dart`, `kDesktopBreakpoint` = 1500) -> `DesktopView`, else `MobileView`.** `?tab=N` in the URL opens tab N.
  The 4 tabs (`ContentView(tab: CustomTab, content: ...)`) and the `TabController` are created here.
- `lib/views/base_view.dart`: `BaseView` (abstract), `ContentViewWidget` (title on top, `TabBarView`, copyright), `EmailViewWidget`, `ContentView`.
- `lib/views/desktop_view.dart` / `mobile_view.dart`: only differ in the tab bar (desktop: `CustomTabBar`; mobile: button opening `CustomDrawer` via `scaffoldKey`).
- `lib/widgets/tabs/`: `home_tab`, `about_me_tab`, `projects_tab`, `contact_tab`. Each decides its layout with `MediaQuery`/`LayoutBuilder`.
- Projects: data in `lib/data/projects.dart`, rendered by `lib/widgets/tabs/projects_tab_widgets/project_widgets.dart` (see skill `add-project`).
- `lib/widgets/header/`: `custom_tab`, `custom_tab_bar`, `custom_drawer`.
- `lib/widgets/custom/`: `animated_list`, `close_button_animated`, `custom_full_screen_widget` (fullscreen image).
- `lib/utils/helpers.dart`: `launchURL(Uri)`, `mailTo`, `linkedin`, `github`, `telegram`, `twitter`. Add external links here.

## Breakpoints
- Desktop = width >= `kDesktopBreakpoint` (1500). Always use `isDesktop(context)` / `isDesktopWidth(w)` from `lib/utils/breakpoints.dart`, never the number by hand.
- `500` px in `about_me_tab` for one specific subsection.
- Pattern: `final bool isScreenWide = isDesktop(context);` and conditional values (`isScreenWide ? a : b`).

## Theme and fonts
- `lib/theme/my_theme.dart`: `ThemeData.dark()`, `primaryColor = 0xFF9E62B9` (purple), `colorScheme` background, snackbar `0xFF161616`.
  Use `Theme.of(context).primaryColor` (and `.withAlpha(50)` for soft backgrounds); don't copy the hex.
- Fonts declared in `pubspec.yaml` (`assets/fonts/`), used via literal `fontFamily: '...'`:
  - **Dangrek**: title/name, `EmailViewWidget`, contact and section titles (large).
  - **Boogaloo**: tabs (`CustomTab`), drawer, the purple dot in the title, home/about subtitles.
  - **Questrial**: body text, paragraphs, copyright.
- Primary text `Colors.white`; secondary `Colors.grey`.

## Conventions
- Lowercase snake_case folders and files (`widgets/tabs`, `widgets/custom`). Imports `package:curriculum_web/...`.
- Private helper classes with `_` in the same file (e.g. `_ButtonLeftPanel`).
- Visible texts come from `AppLocalizations` (skill `i18n-texts`); use the AppLocalizations import already in `main.dart`.
- Note: the projects class is named `ProyectsTab` (with "y"); don't rename it unless asked.

## Tweaks without breaking responsiveness
1. Locate the widget by grepping the text or class; read the whole file before editing.
2. Change only the value (color, `EdgeInsets`, `alignment`); don't pass fixed px sizes if there was `MediaQuery`/proportions.
3. If the value differs between desktop and mobile, edit both `isScreenWide` branches.
4. Colors: prefer the theme's. Margins: respect existing ones (`Padding(right: 50)` in projects).
5. Verify with `flutter analyze` and, if possible, run skill `ui-review` (screenshots at 4 widths).
