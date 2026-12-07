// ignore_for_file: constant_identifier_names

library;

import 'package:curriculum_web/widgets/custom/close_button_animated.dart';
import 'package:flutter/material.dart';
import 'package:curriculum_web/utils/breakpoints.dart';

// import 'package:vector_math/vector_math_64.dart' as vector;
//full_screen_image_null_safe package
class CustomFullScreenWidget extends StatelessWidget {
  const CustomFullScreenWidget({
    super.key,
    required this.backgroundColor,
    this.backgroundIsTransparent = true,
    this.disposeLevel,
    required this.path,
    required this.size,
    this.semanticLabel,
  });

  final String path;
  final Color backgroundColor;
  final bool backgroundIsTransparent;
  final DisposeLevel? disposeLevel;
  final Size size;

  /// Descripción de la imagen para lectores de pantalla (opcional).
  final String? semanticLabel;

  /// Miniatura decodificada al tamaño en que se pinta (no a resolución
  /// completa): ahorra memoria y tiempo de decodificación. La pantalla
  /// completa sí usa la imagen original para poder hacer zoom.
  Widget _thumbnail(BuildContext context, double width, double? height) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    int? px(double? v) => v == null || !v.isFinite ? null : (v * dpr).ceil();
    final w = px(width), h = px(height);
    final ImageProvider asset = AssetImage(path);
    return Image(
      image: w == null && h == null
          ? asset
          : ResizeImage(
              asset,
              width: w,
              height: h,
              policy: ResizeImagePolicy.fit,
            ),
      semanticLabel: semanticLabel,
      fit: BoxFit.scaleDown,
      width: height == null ? null : width,
      height: height,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            opaque: false,
            barrierColor: backgroundIsTransparent
                ? Colors.white.withValues(alpha: 0)
                : backgroundColor,
            pageBuilder: (BuildContext context, _, _) {
              return FullScreenPageCustom(
                backgroundColor: backgroundColor,
                backgroundIsTransparent: backgroundIsTransparent,
                disposeLevel: disposeLevel,
                child: Image.asset(
                  path,
                  semanticLabel: semanticLabel,
                  fit: isDesktop(context) ? BoxFit.contain : BoxFit.fitWidth,
                ),
              );
            },
          ),
        );
      },
      child: Semantics(
        button: true,
        child: isDesktop(context)
            ? _thumbnail(context, size.width, size.height)
            : LayoutBuilder(
                builder: (context, constraints) =>
                    _thumbnail(context, constraints.maxWidth, null),
              ),
      ),
    );
  }
}

enum DisposeLevel { High, Medium, Low }

class FullScreenPageCustom extends StatelessWidget {
  const FullScreenPageCustom({
    super.key,
    required this.child,
    this.backgroundColor = Colors.black,
    this.backgroundIsTransparent = true,
    this.disposeLevel = DisposeLevel.Medium,
  });

  final Widget child;
  final Color backgroundColor;
  final bool backgroundIsTransparent;

  /// Sin uso desde que se quitó el gesto de arrastrar para cerrar; se mantiene
  /// por compatibilidad con quien lo pase.
  final DisposeLevel? disposeLevel;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: backgroundIsTransparent
          ? Colors.transparent
          : backgroundColor,
      body: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Container(
          color: backgroundColor,
          constraints: BoxConstraints.expand(height: size.height),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: CloseButtonAnimated(
                  buttonSize: 50,
                  color: Theme.of(context).primaryColor,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
              InteractiveViewer(
                minScale: 1,
                maxScale: 4,
                child: SizedBox(
                  width: size.width,
                  height: size.height - 200,
                  child: Center(
                    child: GestureDetector(onTap: () {}, child: child),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
