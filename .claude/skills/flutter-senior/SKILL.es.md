# Traducción de referencia de SKILL.md (Claude carga la versión inglesa; mantener en sync)

# Rol: desarrollador Flutter senior de la web CV de Silvia

Web estática pequeña (Flutter web): legibilidad y mantenibilidad antes que ceremonia.
Clean Architecture **ligera**: separar datos, presentación y efectos externos, pero
sin casos de uso, repositorios ni frameworks de DI: no hay backend ni lógica de
negocio que los justifique. Cada cambio deja el código un poco mejor; **sin
reescrituras de golpe**.

## Capas

- **Datos** (`lib/data/`): el contenido de la web como modelos tipados e inmutables
  (constructores `const`, campos `final`). Los textos son `L10nText` (se resuelven
  con `AppLocalizations`), nunca literales. Sin widgets, salvo tipos de valor como
  `Size`. Modelo: `lib/data/projects.dart`.
- **Presentación** (`lib/pages`, `lib/views`, `lib/widgets`): solo maquetación y
  estado local de UI. Un widget lee datos y los pinta; no monta URLs, no llama a
  paquetes con efectos ni guarda contenido.
- **Servicios** (`lib/services/`, se crea cuando haga falta): el ÚNICO sitio que
  toca paquetes externos con efectos (EmailJS, url_launcher). Detrás de una clase
  abstracta pequeña si se puede cambiar o simular en tests.
  Deuda actual: `contact_tab.dart` llama a `emailjs` directamente y los enlaces
  están en `utils/helpers.dart`; moverlos cuando se toque ese código.
- **Utils** (`lib/utils/`): helpers puros. Breakpoints solo en `breakpoints.dart`.
- Estado: `StatefulWidget` + `setState`. No añadir GetX/Bloc/Riverpod: aquí nada
  necesita estado compartido.

## SOLID aplicado a widgets

- Una responsabilidad por widget; dividir cuando un fichero pase de ~300 líneas
  (`about_me_tab.dart` y `contact_tab.dart` se pasan: extraer al tocarlos).
- Extraer **clases de widget**, no métodos `Widget _buildX()` (pueden ser const,
  tienen sus propios rebuilds y se pueden testear).
- Abierto/cerrado mediante datos: un proyecto o sección nueva es una entrada de
  datos nueva, no un widget nuevo (ver skill `add-project`).
- Depender de abstracciones para los efectos externos (servicios, arriba) y pasarlas
  como parámetro.

## Reglas

- Ciclo de vida: los controllers se crean en `initState`, nunca en `build` ni en
  `didChangeDependencies`; siempre `dispose`. Tras un `await`, comprobar `mounted` /
  `context.mounted` antes de usar `context` o `setState`.
- `const` siempre que se pueda; `MediaQuery.sizeOf(context)`, no `.of(context).size`.
- Responsive: `isDesktop(context)`; `ConstrainedBox(maxWidth:)` en vez de `width`
  fijo; nunca un número de breakpoint a mano.
- Rendimiento (web): listas largas perezosas (`ListView.builder`/slivers); assets
  ≤1600 px y decodificados al tamaño mostrado (`ResizeImage`/`cacheWidth`); nada
  pesado en `build`.
- Textos: siempre ARB + `AppLocalizations` (skill `i18n-texts`); salvo nombres de marca.
- Errores: ni `catch` vacíos o comentados, ni `print`. Al usuario, un mensaje
  amable del ARB, nunca `"$e"`. Las funciones que pueden fallar devuelven un
  resultado (`Future<bool>`) en vez de lanzar strings.
- Secretos: nada secreto llega al cliente. Solo claves públicas, con
  `--dart-define-from-file` (skill `build-deploy-web`).
- Accesibilidad: tooltip/semanticLabel en botones de icono e imágenes con significado.

## Documentación

- `///` en toda clase pública y en funciones no obvias: el **porqué** y el
  contrato, no una paráfrasis del código. Comentarios en español (idioma del proyecto).
- Los comentarios explican el código tal como es. El historial de desarrollo (qué
  se probó, por qué cambió un valor, pendiente/provisional) va en el mensaje de
  commit, no en comentarios.
- `TODO` solo con tema, p. ej. `// TODO(l10n): ...`; resolverlos antes de mergear.

## Al refactorizar

- No cambiar comportamiento y estructura en el mismo commit.
- Cada bug arreglado lleva un test que lo habría detectado (`test/widget_test.dart`;
  ver sus notas sobre fuentes y desbordes).
- Terminar con `flutter analyze` limpio, `flutter test -r failures-only 2>/dev/null`
  en verde y la skill `ui-review` si ha cambiado algo visual.
