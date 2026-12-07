import 'package:curriculum_web/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Test de humo: la app arranca, se recorren las 4 pestañas en escritorio y
/// móvil (menú lateral) sin excepciones, y el formulario de contacto valida.
/// El idioma del test es inglés (locale por defecto de flutter_test).
///
/// Los desbordes (RenderFlex overflowed) no cuentan como fallo: en los tests
/// el texto sin fuente propia usa una fuente de cuadrados más ancha que la
/// real. El aspecto se revisa con la skill `ui-review`.
const _tabs = ['HOME', 'ABOUT ME', 'PROJECTS', 'CONTACT'];

/// Algunas animaciones pueden repetirse: avanzar tiempo fijo en vez de
/// pumpAndSettle.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _goToTabDesktop(WidgetTester tester, String tab) async {
  await tester.tap(find.text(tab).first);
  await _settle(tester);
}

Future<void> _goToTabMobile(WidgetTester tester, String tab) async {
  await tester.tap(find.byTooltip('Open navigation menu'));
  await _settle(tester);
  await tester.tap(find.text(tab).last);
  await _settle(tester);
}

Future<void> _loadFonts() async {
  const fonts = {
    'Dangrek': 'assets/fonts/Dangrek-Regular.ttf',
    'Boogaloo': 'assets/fonts/Boogaloo-Regular.ttf',
    'Questrial': 'assets/fonts/Questrial-Regular.ttf',
  };
  for (final entry in fonts.entries) {
    await (FontLoader(entry.key)..addFont(rootBundle.load(entry.value))).load();
  }
}

void _ignoreOverflowErrors() {
  final original = FlutterError.onError;
  FlutterError.onError = (details) {
    if (details.exceptionAsString().contains('overflowed')) return;
    original?.call(details);
  };
}

Future<void> _pumpApp(WidgetTester tester, Size size) async {
  _ignoreOverflowErrors();
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MyApp());
  await _settle(tester);
}

void main() {
  setUpAll(_loadFonts);

  testWidgets('escritorio: recorre todas las pestañas', (tester) async {
    await _pumpApp(tester, const Size(1920, 1080));
    for (final tab in _tabs) {
      await _goToTabDesktop(tester, tab);
      expect(tester.takeException(), isNull, reason: 'pestaña $tab');
    }
  });

  testWidgets('móvil: el menú abre y navega por todas las pestañas',
      (tester) async {
    await _pumpApp(tester, const Size(390, 844));
    for (final tab in _tabs) {
      await _goToTabMobile(tester, tab);
      expect(tester.takeException(), isNull, reason: 'pestaña $tab');
    }
  });

  testWidgets('contacto: valida campos vacíos y email', (tester) async {
    await _pumpApp(tester, const Size(1920, 1080));
    await _goToTabDesktop(tester, 'CONTACT');

    final send = find.widgetWithText(ElevatedButton, 'Contact');
    await tester.ensureVisible(send);
    await tester.tap(send);
    await _settle(tester);
    expect(find.text('The field cannot be left empty.'), findsWidgets);

    final fields = find.byType(TextFormField);
    expect(fields, findsNWidgets(3));
    await tester.enterText(fields.at(0), 'Ana');
    await tester.enterText(fields.at(1), 'no-es-un-email');
    await tester.enterText(fields.at(2), 'Hola');
    await tester.tap(send);
    await _settle(tester);
    expect(find.text('Invalid email'), findsOneWidget);

    // Sin --dart-define no hay claves: debe avisar, no romper.
    await tester.enterText(fields.at(1), 'ana@example.com');
    await tester.tap(send);
    await _settle(tester);
    expect(find.text('The contact form is not available.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
