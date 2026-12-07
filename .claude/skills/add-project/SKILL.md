---
name: add-project
description: Usar para añadir un proyecto nuevo al portfolio (pestaña Proyectos: Flutter, Unity o Solidity) con fotos y textos es/en.
---

# Añadir un proyecto

Referencia: el commit `c6d8e75` añadió *inmertech* (`git show c6d8e75 --stat`). Hoy el código vive en `projects_tab_widgets/`.

## Pasos
1. **Fotos**: `assets/photos/<tecnologia>/<proyecto>/` con `<tecnologia>` = `flutter` | `unity` | `solidity`; nombre de carpeta en snake_case.
   Ficheros numerados y descriptivos (`0_login.png`, `1_portal_page.png`...) para fijar el orden.
2. **pubspec.yaml**: en `flutter: assets:` añade la carpeta con barra final (`- assets/photos/flutter/<proyecto>/`). Las subcarpetas NO se incluyen solas.
3. **Textos** (skill `i18n-texts`): en `lib/l10n/app_es.arb` y `app_en.arb`, dentro del bloque de su tecnología (`@_PROYECT_TAB_FLUTTER` / `_UNITY` / `_SOLIDITY`), con el siguiente número N libre (`flutterContent6...`):
   - `<tec>ContentNTitle` (empieza por `\u00B7 `, con fechas), `<tec>ContentNSubtitle`, `<tec>ContentNTecnologies`
   - `<tec>ContentNImageKTitle` y `<tec>ContentNImageKDescription` por cada foto K (1..n)
   - opcional `<tec>ContentNUrlText1` si hay enlace.
4. **Widget**: en `lib/widgets/tabs/projects_tab_widgets/<tec>_experience.dart`, añade un `Entry(...)` a `listEntries` (el más reciente va el primero):
   ```dart
   Entry(
     title: AppLocalizations.of(context)!.flutterContentNTitle,
     description: AppLocalizations.of(context)!.flutterContentNSubtitle,
     links: [CustomHref(uri: Uri(scheme: 'https', host: '...', path: '/'), text: "...")], // o const []
     tecnologies: AppLocalizations.of(context)!.flutterContentNTecnologies,
     images: [CustomImages('assets/photos/flutter/<proyecto>/0_x.png', <titulo>, <descripcion>), ...],
     imageSize: ProyectsTab.landscape, // o ProyectsTab.portrait (capturas de móvil)
   )
   ```
   `landscape` = 450x250 (web/escritorio), `portrait` = 250x350 (apps móvil). `Entry`, `CustomHref`, `CustomImages` están en `projects_tab.dart`.
5. **Regenerar**: `flutter gen-l10n` (o `flutter pub get`/`flutter run`, que lo hace con `generate: true`).
6. **Verificar**: `flutter analyze`; abrir la pestaña Proyectos y comprobar que las imágenes cargan (si no, falta el paso 2) y que ambos idiomas muestran texto.

## Errores típicos
- Clave en es y no en en: el generador avisa de mensajes sin traducir.
- Ruta de imagen con typo o carpeta sin declarar -> imagen rota en runtime, no en analyze.
- Un proyecto nuevo de otra tecnología distinta a las 3 existentes requiere una nueva sección (`ProjectTabSection` + una tercera clave en `_keys` de `projects_tab.dart`); consúltalo antes.
- Fotos pesadas (varios MB) ralentizan la carga: la pestaña carga todo de una vez; reduce/comprime.
