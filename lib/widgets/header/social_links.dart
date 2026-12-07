import 'package:flutter/material.dart';
import 'package:curriculum_web/utils/helpers.dart' as helper;

const String _linkedinPath = 'assets/icons/linkedin.png';
const String _githubPath = 'assets/icons/github.png';

/// LinkedIn y GitHub en fila (para el menú del móvil).
class SocialLinksRow extends StatelessWidget {
  const SocialLinksRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      spacing: 30,
      children: [
        SocialIconButton(
          asyncFunc: helper.linkedin,
          url: _linkedinPath,
          label: 'LinkedIn',
        ),
        SocialIconButton(
          asyncFunc: helper.github,
          url: _githubPath,
          label: 'GitHub',
        ),
      ],
    );
  }
}

/// Barra lateral con LinkedIn y GitHub (solo escritorio).
class SideLayout extends StatelessWidget {
  const SideLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      color: Theme.of(context).primaryColor.withAlpha(50),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 50.0),
            child: SocialIconButton(
              asyncFunc: helper.linkedin,
              url: _linkedinPath,
              label: 'LinkedIn',
            ),
          ),
          SocialIconButton(
            asyncFunc: helper.github,
            url: _githubPath,
            label: 'GitHub',
          ),
        ],
      ),
    );
  }
}

class SocialIconButton extends StatelessWidget {
  final void Function() asyncFunc;
  final String url;

  /// Nombre de la red (marca, no se traduce).
  final String label;

  const SocialIconButton({
    super.key,
    required this.asyncFunc,
    required this.url,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      child: Semantics(
        button: true,
        link: true,
        label: label,
        excludeSemantics: true,
        child: InkWell(
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          child: Image(
            image: AssetImage(url),
            semanticLabel: label,
            width: 30,
            height: 30,
          ),
          onTap: () => asyncFunc(),
        ),
      ),
    );
  }
}
