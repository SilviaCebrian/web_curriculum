import 'package:curriculum_web/data/projects.dart';
import 'package:curriculum_web/l10n/app_localizations.dart';
import 'package:curriculum_web/widgets/tabs/projects_tab_widgets/project_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Pestaña Proyectos. Los datos están en `lib/data/projects.dart`; aquí solo
/// se pintan, con carga perezosa (slivers) para no montar todas las imágenes.
class ProyectsTab extends StatefulWidget {
  const ProyectsTab({super.key});

  @override
  State<ProyectsTab> createState() => _ProyectsTabState();
}

class _ProyectsTabState extends State<ProyectsTab> {
  /// Hueco superior antes de la primera sección.
  static const double _topSpace = 100;
  static const int _maxScrollCorrections = 4;

  final ScrollController _scrollController = ScrollController();
  final Stopwatch _clock = Stopwatch()..start();
  late final List<GlobalKey> _sectionKeys =
      List.generate(projectSections.length, (_) => GlobalKey());

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Salta a la sección [index]. Las secciones aún no construidas tienen una
  /// altura estimada, así que se corrige el salto en los frames siguientes.
  void _scrollToSection(int index, [int attempt = 0]) {
    if (!_scrollController.hasClients) return;
    final ScrollPosition position = _scrollController.position;
    double target = 0;
    if (index > 0) {
      final RenderObject? box =
          _sectionKeys[index].currentContext?.findRenderObject();
      if (box == null) return;
      target = RenderAbstractViewport.of(box).getOffsetToReveal(box, 0).offset -
          _topSpace;
    }
    target = target.clamp(position.minScrollExtent, position.maxScrollExtent);
    if ((position.pixels - target).abs() < 1) return;
    position.jumpTo(target);
    if (attempt < _maxScrollCorrections) {
      WidgetsBinding.instance.addPostFrameCallback(
          (_) => _scrollToSection(index, attempt + 1));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Stack(
      alignment: AlignmentDirectional.topEnd,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 50.0),
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              const SliverToBoxAdapter(child: SizedBox(height: _topSpace)),
              for (var i = 0; i < projectSections.length; i++)
                _sectionSliver(projectSections[i], _sectionKeys[i]),
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.only(top: MediaQuery.sizeOf(context).height / 3),
          padding:
              const EdgeInsets.only(top: 10, bottom: 10, left: 10, right: 0),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withAlpha(50),
            borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20), topLeft: Radius.circular(20)),
          ),
          width: 50,
          height: 200,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var i = 0; i < projectSections.length; i++)
                _LateralScrollIconButton(
                  iconPath: projectSections[i].iconPath,
                  tooltip: _plainName(projectSections[i].name(l)),
                  onPressed: () => _scrollToSection(i),
                ),
            ],
          ),
        ),
      ],
    );
  }

  /// "· FLUTTER:" -> "FLUTTER"
  static String _plainName(String name) =>
      name.replaceAll(RegExp(r'[·:]'), '').trim();

  Widget _sectionSliver(ProjectSection section, GlobalKey key) {
    // Cada proyecto = una cabecera + sus filas de imágenes, como elementos
    // independientes de la lista para que las imágenes se carguen al verse.
    final items = <_ListItem>[];
    for (var p = 0; p < section.projects.length; p++) {
      final project = section.projects[p];
      final rows = <List<ProjectImage>>[];
      for (var i = 0; i < project.images.length; i += kImagesPerRow) {
        rows.add(project.images.sublist(
            i, (i + kImagesPerRow).clamp(0, project.images.length)));
      }
      items.add(_ListItem(p, project, null, rows.isEmpty, false));
      for (var r = 0; r < rows.length; r++) {
        items.add(_ListItem(p, project, rows[r], r == rows.length - 1, r == 0));
      }
    }

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      sliver: SliverMainAxisGroup(
        slivers: [
          SliverToBoxAdapter(
            key: key,
            child: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: ProjectSectionHeader(section: section),
            ),
          ),
          SliverList.builder(
            itemCount: items.length,
            itemBuilder: (context, index) => _buildItem(items[index]),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 10)),
        ],
      ),
    );
  }

  Widget _buildItem(_ListItem item) {
    final List<ProjectImage>? row = item.row;
    final Widget child = row == null
        ? Padding(
            padding: EdgeInsets.only(top: 15, bottom: item.isLast ? 15 : 0),
            child: ProjectHeader(project: item.project),
          )
        : Padding(
            padding: EdgeInsets.only(
              left: 20,
              top: item.isFirstRow ? 30 : 0,
              bottom: item.isLast ? 15 : 0,
            ),
            child: ProjectImageRow(project: item.project, images: row),
          );
    return ProjectSlideIn(
      clock: _clock,
      delay: Duration(milliseconds: 500 + 200 * item.projectIndex),
      child: child,
    );
  }
}

class _ListItem {
  final int projectIndex;
  final Project project;

  /// `null` = cabecera del proyecto.
  final List<ProjectImage>? row;
  final bool isLast;
  final bool isFirstRow;
  const _ListItem(
      this.projectIndex, this.project, this.row, this.isLast, this.isFirstRow);
}

class _LateralScrollIconButton extends StatelessWidget {
  final String iconPath;
  final String tooltip;
  final VoidCallback onPressed;
  const _LateralScrollIconButton({
    required this.iconPath,
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      iconSize: 35,
      tooltip: tooltip,
      color: Theme.of(context).primaryColor.withAlpha(50),
      onPressed: onPressed,
      icon: Image.asset(
        iconPath,
        fit: BoxFit.contain,
        isAntiAlias: true,
        filterQuality: FilterQuality.high,
      ),
    );
  }
}
