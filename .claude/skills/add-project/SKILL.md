---
name: add-project
description: Usar para añadir un proyecto nuevo al portfolio (pestaña Proyectos: Flutter, Unity o Solidity) con fotos y textos es/en.
---

# Añadir un proyecto

Referencia: el commit `c6d8e75` añadió *inmertech* (`git show c6d8e75 --stat`). Hoy los proyectos son datos en `lib/data/projects.dart`.

## Pasos
1. **Fotos**: `assets/photos/<tecnologia>/<proyecto>/` con `<tecnologia>` = `flutter` | `unity` | `solidity`; nombre de carpeta en snake_case.
   Ficheros numerados y descriptivos (`0_login.png`, `1_portal_page.png`...) para fijar el orden.
2. **pubspec.yaml**: en `flutter: assets:` añade la carpeta con barra final (`- assets/photos/flutter/<proyecto>/`). Las subcarpetas NO se incluyen solas.
3. **Textos** (skill `i18n-texts`): en `lib/l10n/app_es.arb` y `app_en.arb`, dentro del bloque de su tecnología (`@_PROYECT_TAB_FLUTTER` / `_UNITY` / `_SOLIDITY`), con el siguiente número N libre (`flutterContent6...`):
   - `<tec>ContentNTitle` (empieza por `\u00B7 `, con fechas), `<tec>ContentNSubtitle`, `<tec>ContentNTecnologies`
   - `<tec>ContentNImageKTitle` y `<tec>ContentNImageKDescription` por cada foto K (1..n)
   - opcional `<tec>ContentNUrlText1` si hay enlace.
4. **Datos** (no hay que tocar widgets): en `lib/data/projects.dart`, añade un `Project(...)` al principio de `projects` de su `ProjectSection` (el más reciente va el primero):
   ```dart
   Project(
     title: (l) => l.flutterContentNTitle,
     subtitle: (l) => l.flutterContentNSubtitle,
     technologies: (l) => l.flutterContentNTecnologies, // o null
     links: [ProjectLink(url: 'https://...', text: (l) => l.flutterContentNUrlText1)], // o const []
     images: [
       ProjectImage('assets/photos/flutter/<proyecto>/0_x.png',
           (l) => l.flutterContentNImage1Title, (l) => l.flutterContentNImage1Description),
     ],
     shape: ProjectImageShape.landscape, // o .portrait (capturas de móvil)
   ),
   ```
   `landscape` = 450x250 (web/escritorio), `portrait` = 250x350 (apps móvil). Texto de enlace literal (p. ej. "Play Store"): `text: (_) => 'Play Store'`; `url: null` = texto sin enlace.
   Lo pinta `projects_tab.dart` + `projects_tab_widgets/project_widgets.dart` (filas de 3 imágenes; si sobran, van en una última fila).
5. **Regenerar**: `flutter gen-l10n` (o `flutter pub get`/`flutter run`, que lo hace con `generate: true`).
6. **Verificar**: `flutter analyze`; abrir la pestaña Proyectos y comprobar que las imágenes cargan (si no, falta el paso 2) y que ambos idiomas muestran texto.

## Errores típicos
- Clave en es y no en en: el generador avisa de mensajes sin traducir.
- Ruta de imagen con typo o carpeta sin declarar -> imagen rota en runtime, no en analyze.
- Una tecnología nueva = otra `ProjectSection` en `projectSections` (icono en `assets/icons/`, clave `<tec>Name`); el botón lateral de salto se crea solo. Consúltalo antes.
- Fotos: máx. 1600 px de lado largo y PNG optimizado (Pillow: `quantize(256)` + `optimize=True` si no se nota). La pestaña carga perezosa, pero el peso total cuenta para la descarga.
