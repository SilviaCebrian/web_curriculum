---
name: build-deploy-web
description: Usar para compilar la web, preparar el fichero dotenv, publicarla (GitHub Pages) o verificar con analyze/tests.
---

# Build y verificación

## Antes de nada: `dotenv`
- `dotenv` (raíz) está en `.gitignore` y se carga en `main.dart` (`dotenv.load(fileName: "dotenv")`) y está declarado como asset en `pubspec.yaml`. **Sin él, la app no arranca ni compila el asset.**
- Crear desde la plantilla: `cp dotenv_plantilla dotenv` y rellenar las claves `EMAILJS_*` (servicio, template, public, private) con los valores reales. No los pegues en chat, commits ni skills; no lees ni muestres `dotenv`.
- Lo usa el formulario de contacto (emailjs).

## Comandos
```
flutter pub get
flutter gen-l10n                      # si tocaste ARB
flutter analyze
flutter test -r failures-only 2>/dev/null
flutter run -d chrome                 # desarrollo
flutter build web                     # salida en build/web
```
- `web/index.html` trae `<base href="/curriculum/">`: la web se sirve bajo `/curriculum/` (GitHub Pages: https://silviacebrian.github.io/curriculum/). Para otra ruta: `flutter build web --base-href /otra/` (con `/` si va en la raíz del dominio).
- El README solo dice `flutter build web`; el base-href ya está en `web/index.html`.
- El build embebe `dotenv` en los assets: quien acceda a la web puede leer esas claves, así que usa solo claves públicas de emailjs en producción si es posible.

## Publicar
- Copiar el contenido de `build/web` al repo/rama de GitHub Pages del sitio `curriculum`. `build/` está ignorado en git.

## Verificación y avisos
- `test/widget_test.dart` es el test de plantilla del contador (no corresponde a la app) y fallará; no lo "arregles" sin que se pida, o sustitúyelo por un smoke test real.
- `flutter analyze` es la comprobación principal; los cambios de UI se prueban a ojo en Chrome a < 1500 px y >= 1500 px.
- Actualizar paquetes o migrar l10n: ver `i18n-texts`; ejecuta analyze después.
