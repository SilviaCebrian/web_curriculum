---
name: ui-review
description: Usar para revisar visualmente la web (cómo se ve, qué se ha roto, responsive, contraste, textos cortados) tras cambios de interfaz o antes de publicar. Saca capturas en varios anchos y pestañas y las inspecciona.
---

# Revisión visual de la web

Para una revisión completa sin gastar contexto, lanza el agente `ui-reviewer`
(`.claude/agents/ui-reviewer.md`); esta skill es el procedimiento que sigue.

## 1. Compilar y capturar
```bash
flutter build web --dart-define-from-file=emailjs.json --base-href /
bash tool/ui_screenshots.sh build/ui_review es
bash tool/ui_screenshots.sh build/ui_review en   # si se tocaron textos
```
- `--base-href /` solo para revisar en local; para publicar se usa `/curriculum/` (skill `build-deploy-web`).
- Anchos: 390 (móvil), 768 (tablet), 1366 (portátil), 1920 (escritorio). Breakpoint
  móvil/escritorio en `lib/utils/breakpoints.dart` (`kDesktopBreakpoint`).
- `?tab=N` abre la pestaña N (0 Inicio, 1 Sobre mí, 2 Proyectos, 3 Contacto).
- Las capturas solo ven la parte de arriba de cada pestaña. Para el resto (scroll,
  menú móvil, imagen a pantalla completa, formulario) usar `flutter run -d chrome
  --dart-define-from-file=emailjs.json` y probar a mano, o el navegador si hay
  herramienta disponible.

## 2. Qué mirar en cada captura (Read de la imagen)
- **Roturas**: pantalla gris/roja (excepción), bandas amarillas/negras de overflow,
  pantalla en blanco (fallo de carga: mirar consola).
- **Responsive**: nada cortado ni desbordando en 390; en 1366 se ve la vista que
  toca según el breakpoint; márgenes coherentes entre pestañas.
- **Texto**: no truncado, tamaño legible (≥12 px aprox.), sin claves l10n en crudo,
  en `en` no queda español (salvo nombres propios).
- **Contraste**: texto morado (#9E62B9) pequeño sobre fondo oscuro es el punto débil.
- **Imágenes**: cargan (no huecos), proporción correcta, no pixeladas.
- **Coherencia**: fuentes del tema (skill `flutter-ui`), alineación de títulos, iconos.

## 3. Informe
Lista corta priorizada: `[Alta|Media|Baja] ancho/pestaña — problema — fichero probable`.
Adjunta rutas absolutas de las capturas relevantes. No arreglar dentro de la
revisión salvo que se pida; los retoques se hacen después con la skill `flutter-ui`.
