import 'package:flutter/widgets.dart';

/// Ancho a partir del cual se usa el diseño de escritorio.
const double kDesktopBreakpoint = 1500;

bool isDesktopWidth(double width) => width >= kDesktopBreakpoint;

bool isDesktop(BuildContext context) =>
    isDesktopWidth(MediaQuery.sizeOf(context).width);

/// Por debajo de este ancho no se pinta la barra lateral (LinkedIn/GitHub):
/// en móvil comería ancho; esos enlaces están en el menú.
const double kSideBarMinWidth = 700;

bool showSideBar(double width) => width >= kSideBarMinWidth;
