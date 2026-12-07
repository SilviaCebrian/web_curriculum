# Traducción de referencia de SKILL.md (Claude carga la versión inglesa; mantener en sync)

# Build y verificación

## Antes de nada: `emailjs.json`
- El formulario de contacto (emailjs) lee sus claves con `String.fromEnvironment` y se pasan al compilar con `--dart-define-from-file=emailjs.json`.
- Crear: `cp emailjs.example.json emailjs.json` y rellenar `EMAILJS_SERVICE_KEY`, `EMAILJS_TEMPLATE_KEY`, `EMAILJS_PUBLIC_KEY`. Está en `.gitignore`. No pegues los valores en chat, commits ni skills; no leas ni muestres `emailjs.json`.
- **Nunca** pongas la clave privada de EmailJS: todo lo que va en el build web es público. Ya no se usa `flutter_dotenv` ni el asset `dotenv` (el fichero `dotenv` local antiguo está ignorado y no se empaqueta).
- Sin el `--dart-define-from-file` la app compila y arranca, pero al enviar el formulario sale un SnackBar de error.

## Comandos
```
flutter pub get
flutter gen-l10n                      # si tocaste ARB
flutter analyze
flutter test -r failures-only 2>/dev/null
flutter run -d chrome --dart-define-from-file=emailjs.json   # desarrollo
flutter build web --dart-define-from-file=emailjs.json --base-href /curriculum/   # salida en build/web
```
- `web/index.html` usa `$FLUTTER_BASE_HREF`: hay que pasar siempre `--base-href`. La web se sirve bajo `/curriculum/` (GitHub Pages: https://silviacebrian.github.io/curriculum/). Para otra ruta: `flutter build web --base-href /otra/` (con `/` si va en la raíz del dominio).
- En Git Bash, prefija `MSYS_NO_PATHCONV=1` o convierte `/curriculum/` en una ruta de Windows y el build falla.
- Tras compilar, comprobar que no se cuela nada privado: `grep -rl PRIVATE build/web` debe salir vacío.

## Publicar
- La web se sirve desde otro repo distinto al del código: `SilviaCebrian/SilviaCebrian.github.io` (rama `main`), carpeta `curriculum/`. No está clonado en local: clonarlo (shallow) en el scratchpad, sustituir `curriculum/` entero por `build/web` (antes `git rm -r curriculum`, para que no queden assets viejos), commit y push. `build/` está ignorado en git.
- Pages tarda ~1-2 min; puede hacer falta Ctrl+F5 por el service worker.

## Verificación y avisos
- `test/widget_test.dart` es el test de plantilla del contador (no corresponde a la app) y fallará; no lo "arregles" sin que se pida, o sustitúyelo por un smoke test real.
- `flutter analyze` es la comprobación principal; los cambios de UI se prueban con la skill `ui-review`. Test de humo: `flutter test -r failures-only 2>/dev/null`.
- Actualizar paquetes o migrar l10n: ver `i18n-texts`; ejecuta analyze después.
