---
name: flutter-ui
description: Usar al tocar la interfaz de la web (colores, márgenes, alineado, fuentes, mover/crear widgets) sin romper el responsive.
---

# Interfaz del CV (Flutter web)

## Estructura
- `lib/main.dart`: MaterialApp con `myTheme`, delegates de l10n y `HomePage`.
- `lib/pages/home_page.dart`: `Scaffold` con `SideLayout` (iconos linkedin/github a la izquierda) + `LayoutBuilder`.
  **Breakpoint principal: `isDesktopWidth(constraints.maxWidth)` (`lib/utils/breakpoints.dart`, `kDesktopBreakpoint` = 1500) -> `DesktopView`, si no `MobileView`.** `?tab=N` en la URL abre la pestaña N.
  Aquí se crean las 4 pestañas (`ContentView(tab: CustomTab, content: ...)`) y el `TabController`.
- `lib/views/base_view.dart`: `BaseView` (abstracta), `ContentViewWidget` (título arriba, `TabBarView`, copyright), `EmailViewWidget`, `ContentView`.
- `lib/views/desktop_view.dart` / `mobile_view.dart`: solo cambian la barra de pestañas (desktop: `CustomTabBar`; mobile: botón que abre `CustomDrawer` vía `scaffoldKey`).
- `lib/widgets/tabs/`: `home_tab`, `about_me_tab`, `projects_tab`, `contact_tab`. Cada una decide su layout con `MediaQuery`/`LayoutBuilder`.
- Proyectos: datos en `lib/data/projects.dart`, pintados por `lib/widgets/tabs/projects_tab_widgets/project_widgets.dart` (ver skill `add-project`).
- `lib/widgets/header/`: `custom_tab`, `custom_tab_bar`, `custom_drawer`.
- `lib/widgets/custom/`: `animated_list`, `close_button_animated`, `custom_full_screen_widget` (imagen a pantalla completa).
- `lib/utils/helpers.dart`: `launchURL(Uri)`, `mailTo`, `linkedin`, `github`, `telegram`, `twitter`. Los enlaces externos se añaden aquí.

## Breakpoints
- Desktop = ancho >= `kDesktopBreakpoint` (1500). Usa siempre `isDesktop(context)` / `isDesktopWidth(w)` de `lib/utils/breakpoints.dart`, nunca el número a mano.
- `500` px en `about_me_tab` para una subsección concreta.
- Patrón: `final bool isScreenWide = isDesktop(context);` y valores condicionales (`isScreenWide ? a : b`).

## Tema y fuentes
- `lib/theme/my_theme.dart`: `ThemeData.dark()`, `primaryColor = 0xFF9E62B9` (morado), fondo del `colorScheme`, snackbar `0xFF161616`.
  Usa `Theme.of(context).primaryColor` (y `.withAlpha(50)` para fondos suaves); no copies el hex.
- Fuentes declaradas en `pubspec.yaml` (`assets/fonts/`), se usan por `fontFamily: '...'` literal:
  - **Dangrek**: título/nombre, `EmailViewWidget`, títulos de contacto y de sección (grandes).
  - **Boogaloo**: pestañas (`CustomTab`), drawer, el punto morado del título, subtítulos de home/about.
  - **Questrial**: texto de cuerpo, párrafos, copyright.
- Texto principal `Colors.white`; secundario `Colors.grey`.

## Convenciones
- Carpetas y ficheros en minúscula con snake_case (`widgets/tabs`, `widgets/custom`). Imports `package:curriculum_web/...`.
- Clases privadas de apoyo con `_` en el mismo fichero (p. ej. `_ButtonLeftPanel`).
- Los textos visibles salen de `AppLocalizations` (skill `i18n-texts`); usa el import de AppLocalizations que ya haya en `main.dart`.
- Nota: la clase de proyectos se llama `ProyectsTab` (con "y"), no la renombres sin pedirlo.

## Retoques sin romper responsive
1. Localiza el widget con grep del texto o de la clase; lee el fichero entero antes de editar.
2. Cambia solo el valor (color, `EdgeInsets`, `alignment`); no pases tamaños fijos en px si había `MediaQuery`/proporciones.
3. Si el valor es distinto en desktop y móvil, edita ambas ramas de `isScreenWide`.
4. Colores: prefiere el del tema. Márgenes: respeta los existentes (`Padding(right: 50)` en proyectos).
5. Verifica con `flutter analyze` y, si puedes, pasa la skill `ui-review` (capturas en 4 anchos).
