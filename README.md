# curriculum_web
Proyecto hecho en flutter para utilizarlo de curriculum.

## Compilar web

Copia `emailjs.example.json` a `emailjs.json` (ignorado en git) con las claves públicas de EmailJS y:

flutter build web --dart-define-from-file=emailjs.json --base-href /curriculum/

## Localizacion
- Para añadir los textos ir a lib > l10n > el file en y es y añadir lo que toque.
- Para aplicar los cambios ejecutar flutter gen-l10n.

## Enlace de la web
https://silviacebrian.github.io/curriculum/#/