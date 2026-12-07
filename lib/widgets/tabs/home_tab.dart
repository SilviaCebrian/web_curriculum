import 'package:curriculum_web/theme/my_theme.dart';
import 'package:flutter/material.dart';
import 'package:curriculum_web/widgets/custom/animated_list.dart';
import 'package:curriculum_web/l10n/app_localizations.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  @override
  Widget build(BuildContext context) {
    bool isScreenWide = MediaQuery.of(context).size.width >= 1500;
    return LayoutBuilder(
      builder: (p0, p1) {
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: isScreenWide ? 50 : 10),
            child: Container(
                height: isScreenWide ? 650 : 1400,
                decoration: BoxDecoration(
                    border: Border.symmetric(
                      vertical: BorderSide.none,
                      horizontal: BorderSide(
                          width: 2.0, color: Theme.of(context).primaryColor),
                    ),
                    image: DecorationImage(
                        fit: BoxFit.cover,
                        image: const AssetImage('assets/photos/keyboard.jpg'),
                        colorFilter: ColorFilter.mode(
                          Colors.purple.withValues(alpha: 0.8),
                          BlendMode.hue,
                        ))),
                child: isScreenWide
                    ? Row(
                        children: _content(35, 20),
                      )
                    : Column(
                        children: _content(30, 20),
                      )),
          ),
        );
      },
    );
  }

  List<Widget> _content(double fontSize1, fontSize2) {
    return [
      Expanded(
        flex: 2,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const _Me(),
            _Title(fontSize: fontSize1),
            _SubTitle(fontSize: fontSize2)
          ],
        ),
      ),
      Flexible(
        fit: FlexFit.loose,
        flex: 2,
        child: AnimatedCustomList(
          fromTop: true,
          items: [
            _TextItem(text: AppLocalizations.of(context)!.knowledgeText),
            _TextItem(text: AppLocalizations.of(context)!.knowledge_1),
            _TextItem(text: AppLocalizations.of(context)!.knowledge_2),
            _TextItem(text: AppLocalizations.of(context)!.knowledge_3),
            _TextItem(text: AppLocalizations.of(context)!.knowledge_4),
            _TextItem(text: AppLocalizations.of(context)!.knowledge_5),
            _TextItem(text: AppLocalizations.of(context)!.knowledge_6),
          ],
          padding: const EdgeInsets.symmetric(horizontal: 36.0, vertical: 16),
          initialDelay: 250,
          direction: Axis.vertical,
          height: 700,
        ),
      ),
    ];
  }
}

class _TextItem extends StatelessWidget {
  final String text;
  const _TextItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(
            color: Colors.white,
            fontFamily: 'Boogaloo',
            fontSize: 38,
            shadows: [
              Shadow(
                blurRadius: 1,
                color: Color.fromARGB(255, 0, 0, 0),
                offset: Offset(3.0, 2.0),
              ),
              Shadow(
                blurRadius: 1,
                color: Color(0xFF9E62B9),
                offset: Offset(1.0, 1.0),
              ),
            ]));
  }
}

class _Me extends StatelessWidget {
  const _Me();

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Container(
      // margin: const EdgeInsets.only(bottom: 60, top: 30),
      width: 410,
      height: 410,
      decoration: BoxDecoration(
        // shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            spreadRadius: 4,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        borderRadius: BorderRadius.circular(53),
        border: Border.all(
          color: myTheme.primaryColor,
          width: 4,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(52),
        child: ColorFiltered(
          colorFilter: ColorFilter.mode(
            Colors.black.withValues(alpha: 0.2), // Ajusta la opacidad aquí
            BlendMode.darken,
          ),
          child: Image.asset(
            'assets/photos/me_2.jpeg',
            width: 410,
            height: 410,
            fit: BoxFit.cover,
          ),
        ),
      ),
    ));
  }
}

class _Title extends StatelessWidget {
  final double fontSize;
  const _Title({required this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 20.0, left: 20, right: 20, top: 40),
      child: Text(AppLocalizations.of(context)!.homeTabTitle,
          textAlign: TextAlign.center,
          style: TextStyle(
              color: Colors.white,
              fontFamily: 'Questrial',
              fontSize: fontSize,
              shadows: const [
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
              ])),
    );
  }
}

class _SubTitle extends StatelessWidget {
  final int fontSize;
  const _SubTitle({required this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30.0),
      child: Text(AppLocalizations.of(context)!.homeTabSubtitle,
          overflow: TextOverflow.fade,
          textAlign: TextAlign.center,
          style: const TextStyle(
              color: Color.fromARGB(255, 190, 190, 190),
              fontFamily: 'Questrial',
              fontWeight: FontWeight.bold,
              fontSize: 20)),
    );
  }
}
