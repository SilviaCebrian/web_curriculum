import 'package:flutter/widgets.dart';

/// Ancho a partir del cual se usa el diseño de escritorio.
const double kDesktopBreakpoint = 1500;

bool isDesktopWidth(double width) => width >= kDesktopBreakpoint;

bool isDesktop(BuildContext context) =>
    isDesktopWidth(MediaQuery.sizeOf(context).width);
