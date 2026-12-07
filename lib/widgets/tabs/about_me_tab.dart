import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:curriculum_web/utils/breakpoints.dart';
import '../custom/animated_list.dart';
import 'package:curriculum_web/l10n/app_localizations.dart';

class AboutMeTab extends StatefulWidget {
  const AboutMeTab({super.key});

  @override
  State<AboutMeTab> createState() => _AboutMeTabState();
}

class _AboutMeTabState extends State<AboutMeTab> {
  final GlobalKey _key = GlobalKey();
  final ScrollController _scrollController = ScrollController();

  bool toBottom = true;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isScreenWide = isDesktop(context);
    return LayoutBuilder(
      builder: (p0, p1) {
        return Stack(
          children: [
            Container(
              alignment: Alignment.center,
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Padding(
                  key: _key,
                  padding: EdgeInsets.symmetric(
                    vertical: isScreenWide ? 30 : 10,
                  ),
                  child: isScreenWide
                      ? Flex(
                          mainAxisAlignment: MainAxisAlignment.start,
                          direction: Axis.vertical,
                          children: [
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                _AboutContentLeft(),
                                _AboutContentRight(),
                              ],
                            ),
                            const SizedBox(height: 60),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [_MoreThingsWidget(isScreenWide)],
                            ),
                          ],
                        )
                      : Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: MediaQuery.sizeOf(context).width * 0.05,
                          ),
                          child: Flex(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            direction: Axis.vertical,
                            children: [
                              const _AboutContentLeft(),
                              const _AboutContentRight(),
                              _MoreThingsWidget(isScreenWide),
                            ],
                          ),
                        ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 10,
              child: FloatingActionButton(
                tooltip: toBottom
                    ? AppLocalizations.of(context)!.scrollToBottom
                    : AppLocalizations.of(context)!.scrollToTop,
                backgroundColor: Theme.of(context).primaryColor.withAlpha(100),
                child: Icon(toBottom ? Icons.expand_more : Icons.expand_less),
                onPressed: () {
                  if (!_scrollController.hasClients) return;
                  final double position = toBottom
                      ? (_key.currentContext?.size?.height ?? 0).clamp(
                          0.0,
                          _scrollController.position.maxScrollExtent,
                        )
                      : 0;
                  _scrollController.jumpTo(position);

                  setState(() {
                    toBottom = !toBottom;
                  });
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _AboutContentLeft extends StatelessWidget {
  const _AboutContentLeft();

  @override
  Widget build(BuildContext context) {
    bool isScreenWide = MediaQuery.sizeOf(context).width >= 500;
    final primarycolor = Theme.of(context).primaryColor;
    return LayoutBuilder(
      builder: (context, constraints) => Container(
        margin: const EdgeInsets.symmetric(vertical: 80),
        // 450 en escritorio; en móvil no pasa del ancho disponible.
        width: _fitWidth(450, constraints),
        height: 500,
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(width: 1.5, color: primarycolor),
            left: BorderSide(width: 1.5, color: primarycolor),
            bottom: BorderSide(width: 1.5, color: primarycolor),
          ),
        ),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isScreenWide ? 50 : 24,
            vertical: 10,
          ),
          height: 300,
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                alignment: Alignment.centerLeft,
                child: RichText(
                  text: TextSpan(
                    text: _getYearsWorking(),
                    style: const TextStyle(
                      height: 1,
                      color: Colors.white,
                      fontFamily: 'Dangrek',
                      fontSize: 180,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: '.',
                        style: TextStyle(
                          color: primarycolor,
                          fontFamily: 'Dangrek',
                          fontSize: 150,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(
                    flex: 5,
                    child: Text(
                      isScreenWide
                          ? AppLocalizations.of(context)!.yearsWorkingMultiText1
                          : AppLocalizations.of(
                              context,
                            )!.yearsWorkingMultiText2,
                      textAlign: TextAlign.left,
                      style: const TextStyle(
                        leadingDistribution:
                            TextLeadingDistribution.proportional,
                        color: Colors.white,
                        fontFamily: 'Questrial',
                        fontSize: 25,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 3, left: 20),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            width: 2,
                            color: Theme.of(context).primaryColor,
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
      ),
    );
  }

  String _getYearsWorking() {
    final int currentYear = DateTime.now().year;
    const int startYear = 2018;
    return (currentYear - startYear).toString();
  }
}

class _AboutContentRight extends StatelessWidget {
  const _AboutContentRight();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SizedBox(
        // 500 en escritorio; en móvil no pasa del ancho disponible.
        width: _fitWidth(500, constraints),
        // Alto según contenido: con altura fija las entradas se cortaban.
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 10.0),
                  child: Text(
                    AppLocalizations.of(context)!.experienceTitle,
                    style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'Questrial',
                      fontSize: 45,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  AppLocalizations.of(context)!.experienceSubtitle,
                  style: const TextStyle(
                    leadingDistribution: TextLeadingDistribution.proportional,
                    color: Colors.grey,
                    fontFamily: 'Questrial',
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: AnimatedCustomList(
                fromTop: true,
                items: [
                  _CurriculumEntryWidget(
                    context: context,
                    text1: AppLocalizations.of(context)!.experienceEntry4Title,
                    list: [
                      AppLocalizations.of(context)!.experienceEntry4Example1,
                      AppLocalizations.of(context)!.experienceEntry4Example2,
                    ],
                  ),
                  _CurriculumEntryWidget(
                    context: context,
                    text1: AppLocalizations.of(context)!.experienceEntry2Title,
                    list: [
                      AppLocalizations.of(context)!.experienceEntry2Example1,
                      AppLocalizations.of(context)!.experienceEntry2Example2,
                    ],
                  ),
                  _CurriculumEntryWidget(
                    context: context,
                    text1: AppLocalizations.of(context)!.experienceEntry1Title,
                    list: [
                      AppLocalizations.of(context)!.experienceEntry1Example1,
                      AppLocalizations.of(context)!.experienceEntry1Example2,
                    ],
                  ),
                  _CurriculumEntryWidget(
                    context: context,
                    text1: AppLocalizations.of(context)!.experienceEntry3Title,
                    list: [
                      AppLocalizations.of(context)!.experienceEntry3Example1,
                    ],
                  ),
                ],
                padding: const EdgeInsets.symmetric(
                  horizontal: 5.0,
                  vertical: 15,
                ),
                initialDelay: 500,
                direction: Axis.vertical,
                height: 0, // 0 = alto del contenido
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Ancho fijo de diseño, acotado al ancho disponible si está limitado
/// (en escritorio los bloques van en un `Row` con ancho no acotado).
double _fitWidth(double width, BoxConstraints constraints) =>
    constraints.hasBoundedWidth ? math.min(width, constraints.maxWidth) : width;

class _CurriculumEntryWidget extends StatelessWidget {
  const _CurriculumEntryWidget({
    required this.context,
    required this.text1,
    required this.list,
  });

  final BuildContext context;
  final String text1;
  final List<String> list;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 15.0),
          child: Text(
            text1,
            style: TextStyle(
              color: Theme.of(context).primaryColor,
              fontFamily: 'Dangrek',
              fontSize: 25,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: ListView(
            shrinkWrap: true,
            children: list
                .map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10.0, left: 10),
                    child: Text(
                      item,
                      style: const TextStyle(
                        color: Color.fromARGB(255, 255, 255, 255),
                        fontFamily: 'Questrial',
                        fontSize: 18,
                      ),
                    ),
                  ),
                )
                .toList(),
            // children: listItems,
          ),
        ),
      ],
    );
  }
}

class _MoreThingsWidget extends StatelessWidget {
  final bool _isScreenWide;
  final double _knowledgeWidgetHeight = 260;
  static const double _cardRowHeight = 200;

  const _MoreThingsWidget(this._isScreenWide);

  @override
  Widget build(BuildContext context) {
    return Flex(
      mainAxisAlignment: MainAxisAlignment.start,
      direction: Axis.vertical,
      children: [
        AnimatedCustomList(
          fromTop: false,
          items: [
            _KnowledgeItemWidget(
              knowledgeWidgetHeight: _knowledgeWidgetHeight,
              iconRoute: "assets/icons/code.png",
              text1: AppLocalizations.of(context)!.otherKnowledge2Title,
              text2: AppLocalizations.of(context)!.otherKnowledge2Description,
            ),
            _KnowledgeItemWidget(
              knowledgeWidgetHeight: _knowledgeWidgetHeight,
              iconRoute: "assets/icons/architecture_patterns.png",
              text1: AppLocalizations.of(context)!.otherKnowledge13Title,
              text2: AppLocalizations.of(context)!.otherKnowledge13Description,
            ),
            _KnowledgeItemWidget(
              knowledgeWidgetHeight: _knowledgeWidgetHeight,
              iconRoute: "assets/icons/herramienta.png",
              text1: AppLocalizations.of(context)!.otherKnowledge3Title,
              text2: AppLocalizations.of(context)!.otherKnowledge3Description,
            ),
            _KnowledgeItemWidget(
              knowledgeWidgetHeight: _knowledgeWidgetHeight,
              iconRoute: "assets/icons/ai.png",
              text1: AppLocalizations.of(context)!.otherKnowledge7Title,
              text2: AppLocalizations.of(context)!.otherKnowledge7Description,
            ),
            _KnowledgeItemWidget(
              knowledgeWidgetHeight: _knowledgeWidgetHeight,
              iconRoute: "assets/icons/firebase.png",
              text1: AppLocalizations.of(context)!.otherKnowledge15Title,
              text2: AppLocalizations.of(context)!.otherKnowledge15Description,
            ),
          ],
          padding: EdgeInsets.zero,
          initialDelay: 1700,
          direction: _isScreenWide ? Axis.horizontal : Axis.vertical,
          height: _isScreenWide ? _cardRowHeight : _knowledgeWidgetHeight * 5,
        ),
        Padding(
          padding: const EdgeInsets.only(top: 25.0),
          child: AnimatedCustomList(
            fromTop: false,
            items: [
              _KnowledgeItemWidget(
                knowledgeWidgetHeight: _knowledgeWidgetHeight,
                iconRoute: "assets/icons/bd.png",
                text1: AppLocalizations.of(context)!.otherKnowledge4Title,
                text2: AppLocalizations.of(context)!.otherKnowledge4Description,
              ),
              _KnowledgeItemWidget(
                knowledgeWidgetHeight: _knowledgeWidgetHeight,
                iconRoute: "assets/icons/gestion.png",
                text1: AppLocalizations.of(context)!.otherKnowledge14Title,
                text2: AppLocalizations.of(
                  context,
                )!.otherKnowledge14Description,
              ),
              _KnowledgeItemWidget(
                knowledgeWidgetHeight: _knowledgeWidgetHeight,
                iconRoute: "assets/icons/seo.png",
                text1: AppLocalizations.of(context)!.otherKnowledge5Title,
                text2: AppLocalizations.of(context)!.otherKnowledge5Description,
              ),
              _KnowledgeItemWidget(
                knowledgeWidgetHeight: _knowledgeWidgetHeight,
                iconRoute: "assets/icons/version_control_2.png",
                text1: AppLocalizations.of(context)!.otherKnowledge11Title,
                text2: AppLocalizations.of(
                  context,
                )!.otherKnowledge11Description,
              ),
              _KnowledgeItemWidget(
                knowledgeWidgetHeight: _knowledgeWidgetHeight,
                iconRoute: "assets/icons/ux_ui.png",
                text1: AppLocalizations.of(context)!.otherKnowledge12Title,
                text2: AppLocalizations.of(
                  context,
                )!.otherKnowledge12Description,
              ),
            ],
            padding: _isScreenWide ? EdgeInsets.zero : EdgeInsets.zero,
            initialDelay: 1600,
            direction: _isScreenWide ? Axis.horizontal : Axis.vertical,
            height: _isScreenWide ? _cardRowHeight : _knowledgeWidgetHeight * 5,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 25.0),
          child: AnimatedCustomList(
            fromTop: false,
            items: [
              _KnowledgeItemWidget(
                knowledgeWidgetHeight: _knowledgeWidgetHeight,
                iconRoute: "assets/icons/blockchain.png",
                text1: AppLocalizations.of(context)!.otherKnowledge8Title,
                text2: AppLocalizations.of(context)!.otherKnowledge8Description,
              ),
              _KnowledgeItemWidget(
                knowledgeWidgetHeight: _knowledgeWidgetHeight,
                iconRoute: "assets/icons/ar.png",
                text1: AppLocalizations.of(context)!.otherKnowledge6Title,
                text2: AppLocalizations.of(context)!.otherKnowledge6Description,
              ),
              _KnowledgeItemWidget(
                knowledgeWidgetHeight: _knowledgeWidgetHeight,
                iconRoute: "assets/icons/design.png",
                text1: AppLocalizations.of(context)!.otherKnowledge9Title,
                text2: AppLocalizations.of(context)!.otherKnowledge9Description,
              ),
              _KnowledgeItemWidget(
                knowledgeWidgetHeight: _knowledgeWidgetHeight,
                iconRoute: "assets/icons/robot.png",
                text1: AppLocalizations.of(context)!.otherKnowledge10Title,
                text2: AppLocalizations.of(
                  context,
                )!.otherKnowledge10Description,
              ),
              _KnowledgeItemWidget(
                knowledgeWidgetHeight: _knowledgeWidgetHeight,
                iconRoute: "assets/icons/traducir.png",
                text1: AppLocalizations.of(context)!.otherKnowledge1Title,
                text2: AppLocalizations.of(context)!.otherKnowledge1Description,
              ),
            ],
            padding: _isScreenWide ? EdgeInsets.zero : EdgeInsets.zero,
            initialDelay: 1600,
            direction: _isScreenWide ? Axis.horizontal : Axis.vertical,
            height: _isScreenWide ? _cardRowHeight : _knowledgeWidgetHeight * 5,
          ),
        ),
      ],
    );
  }
}

class _KnowledgeItemWidget extends StatelessWidget {
  final double knowledgeWidgetHeight;
  final String iconRoute;
  final String text1;
  final String text2;

  const _KnowledgeItemWidget({
    required this.knowledgeWidgetHeight,
    required this.iconRoute,
    required this.text1,
    required this.text2,
  });

  @override
  Widget build(BuildContext context) {
    final bool isScreenWide = isDesktop(context);
    return Container(
      height: isScreenWide ? 0 : knowledgeWidgetHeight,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 50),
      margin: EdgeInsets.zero,
      child: SizedBox(
        width: 170,
        height: 190,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              alignment: Alignment.bottomCenter,
              child: Image(
                fit: BoxFit.fill,
                image: AssetImage(iconRoute),
                width: 50,
                height: 50,
              ),
            ),
            // Hueco fijo de 2 líneas para el título: las descripciones
            // quedan alineadas aunque el título ocupe una o dos.
            Container(
              height: 48,
              margin: const EdgeInsets.only(top: 8, bottom: 6),
              alignment: Alignment.center,
              child: Text(
                text1,
                maxLines: 2,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Theme.of(context).primaryColor,
                  fontFamily: 'Questrial',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              text2,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color.fromARGB(255, 255, 255, 255),
                fontFamily: 'Questrial',
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
