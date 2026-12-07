# Traducción de referencia de CLAUDE.md (Claude carga la versión inglesa; mantener en sync)

# curriculum_web

CV personal de Silvia (Flutter web, dark, es/en). Se publica en https://silviacebrian.github.io/curriculum/.

## Comandos
- `flutter pub get` / `flutter gen-l10n` (tras tocar `lib/l10n/*.arb`)
- `flutter analyze`
- `flutter test -r failures-only 2>/dev/null`
- `flutter run -d chrome --dart-define-from-file=emailjs.json` / `flutter build web --dart-define-from-file=emailjs.json --base-href /curriculum/`
- `emailjs.json` (raíz, ignorado en git; copia de `emailjs.example.json`) lleva solo las claves públicas de EmailJS. Nunca la clave privada. No lo leas ni lo subas.

## Estructura
- `lib/main.dart`, `lib/pages/home_page.dart` (pestañas; breakpoint en `lib/utils/breakpoints.dart`)
- `lib/views/` (base, desktop, mobile), `lib/theme/my_theme.dart`, `lib/utils/helpers.dart` (enlaces)
- `lib/widgets/{tabs,header,custom}`; proyectos en `widgets/tabs/projects_tab_widgets/`
- `lib/l10n/app_es.arb` (plantilla) y `app_en.arb`
- `assets/photos/<flutter|unity|solidity>/<proyecto>/`, fuentes en `assets/fonts/`

## Convenciones
- Carpetas en minúscula; textos siempre por AppLocalizations; tema vía `Theme.of(context)`.

## Skills (`.claude/skills/`)
- `flutter-senior`: capas, SOLID, ciclo de vida, rendimiento, documentación y tests al escribir o refactorizar Dart. `SKILL.es.md` es traducción de referencia (no se carga): al editarla, actualizar ambas.
- `flutter-ui`: interfaz, tema, fuentes, breakpoints y retoques sin romper responsive.
- `add-project`: añadir un proyecto (fotos, pubspec, ARB, Entry) al portfolio.
- `i18n-texts`: añadir/cambiar textos es/en y regenerar l10n.
- `build-deploy-web`: claves EmailJS (dart-define), build web, base-href y verificación.
- `ui-review`: capturas (4 anchos × 4 pestañas, `tool/ui_screenshots.sh`) y revisión visual.

## Agentes (`.claude/agents/`)
- `ui-reviewer` (Sonnet): compila, captura y devuelve problemas visuales priorizados; no edita.
