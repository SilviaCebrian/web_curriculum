import 'dart:async';

import 'package:curriculum_web/data/projects.dart';
import 'package:curriculum_web/l10n/app_localizations.dart';
import 'package:curriculum_web/utils/breakpoints.dart';
import 'package:curriculum_web/utils/helpers.dart' as helper;
import 'package:curriculum_web/widgets/custom/custom_full_screen_widget.dart';
import 'package:flutter/material.dart';

/// Imágenes por fila en la galería de cada proyecto.
const int kImagesPerRow = 3;

/// Escala el texto con la altura de pantalla (720 px = tamaño de referencia),
/// acotado para que no quede diminuto en pantallas bajas ni enorme en altas.
double adaptiveTextSize(BuildContext context, double value) {
  final double scaled = (value / 720) * MediaQuery.sizeOf(context).height * 1.1;
  return scaled.clamp(value * 0.9, value * 2.5);
}

/// Escritorio: bloques en fila; móvil: en columna.
Axis projectsDirection(BuildContext context) =>
    isDesktop(context) ? Axis.horizontal : Axis.vertical;

/// Cabecera de sección (icono + nombre con sombra morada).
class ProjectSectionHeader extends StatelessWidget {
  final ProjectSection section;
  const ProjectSectionHeader({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Container(
      height: 75,
      margin: const EdgeInsets.only(bottom: 20.0),
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(width: 2.0, color: Theme.of(context).primaryColor),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.only(bottom: 10),
            child: Image.asset(
              section.iconPath,
              width: 40,
              height: 40,
              alignment: Alignment.topCenter,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 20.0, left: 20, right: 20),
            child: Text(
              section.name(l),
              textAlign: TextAlign.start,
              style: const TextStyle(
                color: Colors.white,
                fontFamily: 'Boogaloo',
                fontSize: 50,
                shadows: [
                  Shadow(
                    blurRadius: 1,
                    color: Color.fromARGB(255, 0, 0, 0),
                    offset: Offset(3.0, 3.0),
                  ),
                  Shadow(
                    blurRadius: 1,
                    color: Color(0xFF9E62B9),
                    offset: Offset(1.0, 2.0),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Título, descripción, tecnologías y enlaces de un proyecto.
class ProjectHeader extends StatelessWidget {
  final Project project;
  const ProjectHeader({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final bool horizontal = projectsDirection(context) == Axis.horizontal;
    final Axis direction = projectsDirection(context);
    final double bodySize = adaptiveTextSize(context, 13);
    final technologies = project.technologies?.call(l) ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 25.0),
          child: Text(
            project.title(l),
            textAlign: TextAlign.left,
            style: TextStyle(
              color: Theme.of(context).primaryColor,
              fontFamily: 'Boogaloo',
              fontSize: adaptiveTextSize(context, 26),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text(
            project.subtitle(l),
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Questrial',
              fontSize: bodySize,
            ),
          ),
        ),
        if (technologies.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 30, top: 25),
            child: Flex(
              crossAxisAlignment: horizontal
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              direction: direction,
              children: [
                Text(
                  l.tecnologiesText,
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Questrial',
                    fontSize: bodySize,
                    overflow: TextOverflow.clip,
                  ),
                ),
                // En fila, Flexible para que una lista larga haga salto de
                // línea en vez de desbordar.
                Flexible(
                  fit: FlexFit.loose,
                  flex: horizontal ? 1 : 0,
                  child: Padding(
                    padding: horizontal
                        ? const EdgeInsets.only(left: 8, top: 0)
                        : const EdgeInsets.only(left: 26, top: 15),
                    child: Text(
                      technologies,
                      style: TextStyle(
                        color: Colors.grey,
                        fontFamily: 'Questrial',
                        fontSize: bodySize,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        if (project.links.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 15, left: 30),
            child: Flex(
              crossAxisAlignment: CrossAxisAlignment.start,
              direction: direction,
              children: [
                Text(
                  l.linksText,
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Questrial',
                    fontSize: bodySize,
                  ),
                ),
                Flex(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  direction: direction,
                  children: [
                    for (final link in project.links)
                      _ProjectLinkText(link: link, horizontal: horizontal),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _ProjectLinkText extends StatelessWidget {
  final ProjectLink link;
  final bool horizontal;
  const _ProjectLinkText({required this.link, required this.horizontal});

  @override
  Widget build(BuildContext context) {
    final String? url = link.url;
    return Padding(
      padding: EdgeInsets.only(
        left: horizontal ? 10 : 25,
        top: horizontal ? 0 : 15,
        bottom: horizontal ? 0 : 5,
      ),
      child: InkWell(
        onTap: url == null ? null : () => helper.launchURL(Uri.parse(url)),
        child: Text(
          link.text(AppLocalizations.of(context)!),
          textAlign: TextAlign.start,
          style: TextStyle(
            decoration: TextDecoration.underline,
            fontFamily: 'Questrial',
            fontSize: adaptiveTextSize(context, 13),
            color: Theme.of(context).primaryColor.withRed(250),
          ),
        ),
      ),
    );
  }
}

/// Una fila de la galería (hasta [kImagesPerRow] imágenes con su pie).
class ProjectImageRow extends StatelessWidget {
  final Project project;
  final List<ProjectImage> images;
  const ProjectImageRow({
    super.key,
    required this.project,
    required this.images,
  });

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final Axis direction = projectsDirection(context);
    final bool vertical = direction == Axis.vertical;
    final Size imageSize = project.shape.size;
    final double captionSize = adaptiveTextSize(context, 12);
    final String projectTitle = project.title(l);
    final double captionWidth = vertical
        ? double.infinity
        : imageSize.width * kImagesPerRow < 1200
            ? imageSize.width + 200
            : imageSize.width;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0),
      child: SizedBox(
        width: double.infinity,
        child: Flex(
          crossAxisAlignment:
              vertical ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          direction: direction,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (final image in images)
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CustomFullScreenWidget(
                    size: imageSize,
                    path: image.path,
                    backgroundColor: Theme.of(context).colorScheme.surface,
                    semanticLabel: '$projectTitle ${image.title(l)}',
                  ),
                  if (image.description(l).isNotEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: vertical ? 40 : 20),
                      child: SizedBox(
                        width: captionWidth,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              text: image.title(l),
                              style: TextStyle(
                                height: 1.2,
                                color: Theme.of(context).primaryColor,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Questrial',
                                fontSize: captionSize,
                              ),
                              children: [
                                TextSpan(
                                  text: ' ${image.description(l)}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w100,
                                    color: Colors.white,
                                    fontFamily: 'Questrial',
                                    fontSize: captionSize,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// Entrada deslizándose desde la derecha, escalonada como la antigua
/// `AnimatedCustomList`: empieza a [delay] desde que se abrió la pestaña
/// ([clock]). Si el elemento se construye tarde (carga perezosa al hacer
/// scroll) y su animación ya habría terminado, se pinta directamente.
class ProjectSlideIn extends StatefulWidget {
  static const Duration slideTime = Duration(milliseconds: 450);

  final Stopwatch clock;
  final Duration delay;
  final Widget child;
  const ProjectSlideIn({
    super.key,
    required this.clock,
    required this.delay,
    required this.child,
  });

  @override
  State<ProjectSlideIn> createState() => _ProjectSlideInState();
}

class _ProjectSlideInState extends State<ProjectSlideIn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: ProjectSlideIn.slideTime);
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    final Duration wait = widget.delay - widget.clock.elapsed;
    if (wait <= -ProjectSlideIn.slideTime) {
      _controller.value = 1;
    } else if (wait <= Duration.zero) {
      _controller.forward(
          from: -wait.inMicroseconds / ProjectSlideIn.slideTime.inMicroseconds);
    } else {
      _timer = Timer(wait, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        if (_controller.isCompleted) return child!;
        final double p = Curves.easeOut.transform(_controller.value);
        return Opacity(
          opacity: p,
          child: Transform.translate(
            offset: Offset((1.0 - p) * 150, 0),
            child: child,
          ),
        );
      },
    );
  }
}
