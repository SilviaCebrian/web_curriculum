---
name: i18n-texts
description: Usar para añadir, cambiar o borrar cualquier texto visible de la web (español/inglés) y regenerar la localización.
---

# Textos (l10n)

## Ficheros
- `lib/l10n/app_es.arb`: plantilla (idioma base). `lib/l10n/app_en.arb`: traducción.
- Config de generación: `l10n.yaml` en la raíz (puede estar migrándose desde `l20n.yaml`; comprueba cuál existe). Usa `template-arb-file: app_es.arb`.
- `pubspec.yaml` tiene `flutter: generate: true`.

## Flujo
1. Añade la clave en **los dos** ARB, en el bloque que toque (`@_GENERAL_CONTENT`, `@_HOME_TAB`, `@_ABOUT_TAB`, `@_PROYECT_TAB_FLUTTER|UNITY|SOLIDITY`, `@_CONTACT_TAB_`). Mismo nombre, mismo orden aproximado.
2. Claves en camelCase: `flutterContent5Title`, `unityContent8Image2Description`...
3. Regenera: `flutter gen-l10n`.
4. Úsalo: `AppLocalizations.of(context)!.miClave`. El import de AppLocalizations es el que ya haya en `lib/main.dart` (cámbialo igual en ficheros nuevos; no asumas la ruta).
5. `flutter analyze`.

## Reglas
- Nada de strings hardcodeados en widgets (salvo nombres propios de enlaces como "Play Store"/"App Store", que hoy ya van literales en `CustomHref`).
- Caracteres especiales en JSON: `\u00B7` para el punto medio de los títulos de proyecto; comillas dobles escapadas `\"`.
- Si el texto lleva marcado/variables usa placeholders ARB (`{nombre}` + bloque `@clave`); revisa uno existente antes.
- Para cambiar solo una frase: edita en ambos idiomas, no toques el código Dart.
- Borrar una clave: quitar de ambos ARB y confirmar con grep que no se usa (`grep -rn miClave lib`).
- Idiomas soportados en `main.dart`: `en` y `es`. Un idioma nuevo = nuevo `app_xx.arb` + añadirlo a `supportedLocales`.
- El texto de la pestaña Proyectos es largo; mantén es/en con la misma estructura de claves.
