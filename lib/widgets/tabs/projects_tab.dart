import 'package:curriculum_web/widgets/tabs/projects_tab_widgets/flutter_experience.dart';
import 'package:curriculum_web/widgets/tabs/projects_tab_widgets/solidity_experience.dart';
import 'package:curriculum_web/widgets/tabs/projects_tab_widgets/unity_experience.dart';
import 'package:flutter/material.dart';
import 'package:curriculum_web/widgets/custom/animated_list.dart';
import '../custom/custom_full_screen_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:curriculum_web/utils/helpers.dart' as helper;
errwrwer
//TODO: acabar con los widgets y optimizar esto
//TODO: esto hay que optimizarlo, no puede cargar todo de una IMPORTANTE
class ProyectsTab extends StatefulWidget {
  static Size portrait = const Size(250, 350);
  static Size landscape = const Size(450, 250);
  const ProyectsTab({Key? key}) : super(key: key);

  @override
  State<ProyectsTab> createState() => _ProyectsTabState();
}

class _ProyectsTabState extends State<ProyectsTab> with AdaptiveTextSize {
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _keys = [
    GlobalKey(),
    GlobalKey(),
    GlobalKey(),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional.topEnd,
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 50.0),
          child: LayoutBuilder(builder: (p0, p1) {
            return SingleChildScrollView(
                controller: _scrollController,
                child: Container(
                    margin: const EdgeInsets.only(top: 50),
                    padding: const EdgeInsets.only(top: 50),
                    child: Flex(
                      direction: Axis.vertical,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        FlutterExperience(keyW: _keys[0]),
                        UnityExperience(keyW: _keys[1]),
                        SolidityExperience(keyW: _keys[2]),
                      ],
                    )));
          }),
        ),
        Container(
          margin: EdgeInsets.only(top: MediaQuery.of(context).size.height / 3),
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
              _LateralScrollIconButton(
                  iconPath: 'assets/icons/flutter.png',
                  widgetPosition: 0,
                  keys: _keys,
                  scrollController: _scrollController),
              _LateralScrollIconButton(
                  iconPath: 'assets/icons/unity.png',
                  widgetPosition: 1,
                  keys: _keys,
                  scrollController: _scrollController),
              _LateralScrollIconButton(
                  iconPath: 'assets/icons/solidity.png',
                  widgetPosition: 2,
                  keys: _keys,
                  scrollController: _scrollController),
            ],
          ),
        ),
      ],
    );
  }
}

class ProjectTabSection extends StatelessWidget {
  final GlobalKey keyW;
  final String iconURL;
  final String sectionTitle;
  final List<Widget> listEntries;
  const ProjectTabSection(
      {Key? key,
      required this.keyW,
      required this.iconURL,
      required this.sectionTitle,
      required this.listEntries})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
        key: keyW,
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
                height: 75,
                margin: const EdgeInsets.only(bottom: 20.0),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(
                            width: 2.0,
                            color: Theme.of(context).primaryColor))),
                child: Row(
                  children: [
                    Container(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Image.asset(
                          iconURL,
                          width: 40,
                          height: 40,
                          alignment: Alignment.topCenter,
                        )),
                    _H1(fontSize: 50, text: sectionTitle),
                  ],
                )),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0.0),
              child: AnimatedCustomList(
                fromTop: true,
                padding:
                    const EdgeInsets.symmetric(horizontal: 0, vertical: 15),
                initialDelay: 500,
                direction: Axis.vertical,
                height: 0,
                items: listEntries,
              ),
            )
          ],
        ));
  }
}

class _LateralScrollIconButton extends StatelessWidget {
  final String iconPath;
  final int widgetPosition;
  final ScrollController scrollController;
  final List<GlobalKey> keys;
  const _LateralScrollIconButton(
      {required this.iconPath,
      required this.widgetPosition,
      required this.scrollController,
      required this.keys});

  @override
  Widget build(BuildContext context) {
    return IconButton(
        iconSize: 35,
        color: Theme.of(context).primaryColor.withAlpha(50),
        onPressed: () {
          scrollController.jumpTo(_moveTo(widgetPosition));
        },
        icon: Image.asset(
          iconPath,
          fit: BoxFit.contain,
          isAntiAlias: true,
          filterQuality: FilterQuality.high,
        ));
  }

  double _moveTo(int widgetPosition) {
    double position = 0;
    for (int i = 0; i < widgetPosition; i++) {
      final RenderBox? box =
          keys[i].currentContext?.findRenderObject() as RenderBox?;
      if (box != null) {
        final Size size = box.size;
        position += size.height;
      }
    }
    return position;
  }
}

class _H1 extends StatelessWidget {
  const _H1({
    Key? key,
    required double fontSize,
    required String text,
  })  : _fontSize = fontSize,
        _text = text,
        super(key: key);

  final double _fontSize;
  final String _text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0, left: 20, right: 20),
      child: Text(_text,
          textAlign: TextAlign.start,
          style: TextStyle(
              color: Colors.white,
              fontFamily: 'Boogaloo',
              fontSize: _fontSize,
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

abstract class AdaptiveTextSize {
  double getadaptiveTextSize(BuildContext context, dynamic value) {
    // 720 is medium screen height
    return (value / 720) * MediaQuery.of(context).size.height * 1.1;
  }

  Axis getCurrentDirection(BuildContext context) {
    bool isScreenWide = MediaQuery.of(context).size.width > 1500;
    return isScreenWide ? Axis.horizontal : Axis.vertical;
  }
}

class Entry extends StatelessWidget with AdaptiveTextSize {
  final String title;
  final String description;
  final List<CustomHref> links;
  final String tecnologies;
  final List<CustomImages> images;
  final Size imageSize;
  const Entry(
      {Key? key,
      required this.title,
      required this.description,
      required this.links,
      required this.tecnologies,
      required this.images,
      required this.imageSize})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _title(context),
        _subtitle(context),
        _tecnologies(context),
        _links(context),
        _images(context)
      ],
    );
  }

  Widget _title(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25.0),
      child: Text(title,
          textAlign: TextAlign.left,
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontFamily: 'Boogaloo',
            fontSize: getadaptiveTextSize(context, 26),
          )),
    );
  }

  Widget _subtitle(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: Text(description,
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Questrial',
            fontSize: getadaptiveTextSize(context, 13),
          )),
    );
  }

  Widget _links(BuildContext context) {
    if (links.isEmpty) return Container();
    final Axis currentDirection = getCurrentDirection(context);
    return Padding(
        padding: const EdgeInsets.only(top: 15, left: 30),
        child: Flex(
          crossAxisAlignment: CrossAxisAlignment.start,
          direction: currentDirection,
          children: [
            Text(AppLocalizations.of(context)!.linksText,
                style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Questrial',
                    fontSize: getadaptiveTextSize(context, 13))),
            Flex(
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              direction: currentDirection,
              children: links,
            )
          ],
        ));
  }

  Widget _tecnologies(BuildContext context) {
    if (tecnologies.isEmpty) return Container();
    return Padding(
      padding: const EdgeInsets.only(left: 30, top: 25),
      child: Flex(
        crossAxisAlignment: isVertical(context)
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        direction: getCurrentDirection(context),
        children: [
          Text(AppLocalizations.of(context)!.tecnologiesText,
              style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Questrial',
                  fontSize: getadaptiveTextSize(context, 13),
                  overflow: TextOverflow.clip)),
          Padding(
            padding: isVertical(context)
                ? const EdgeInsets.only(left: 8, top: 0)
                : const EdgeInsets.only(left: 26, top: 15),
            child: Text(tecnologies,
                style: TextStyle(
                    color: Colors.grey,
                    fontFamily: 'Questrial',
                    fontSize: getadaptiveTextSize(context, 13))),
          ),
        ],
      ),
    );
  }

  Widget _images(BuildContext context) {
    List<Widget> childs = [];
    List<Widget> provisionalChilds = [];
    int imagesProcessed = 0;
    int imagesPerRow = 3;
    final Axis cd = getCurrentDirection(context);
    for (var i = 0; i < images.length; i++) {
      provisionalChilds.add(Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          images[i].path.isEmpty
              ? Container()
              : CustomFullScreenWidget(
                  size: imageSize,
                  path: images[i].path,
                  backgroundColor: Theme.of(context).colorScheme.background,
                ),
          images[i].description.isEmpty
              ? Container()
              : Padding(
                  padding: EdgeInsets.only(
                      top: cd == Axis.vertical ? 40 : 20,
                      bottom: cd == Axis.vertical ? 40 : 20),
                  child: SizedBox(
                      width: MediaQuery.of(context).size.width > 1500
                          ? imageSize.width * 3 < 1200
                              ? imageSize.width + 200
                              : imageSize.width
                          : MediaQuery.of(context).size.width, //landscape size
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            text: images[i].descriptionTitle,
                            style: TextStyle(
                                height: 1.2,
                                color: Theme.of(context).primaryColor,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Questrial',
                                fontSize: getadaptiveTextSize(context, 12)),
                            children: <TextSpan>[
                              TextSpan(
                                  text: ' ${images[i].description}',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w100,
                                      color: Colors.white,
                                      fontFamily: 'Questrial',
                                      fontSize:
                                          getadaptiveTextSize(context, 12))),
                            ],
                          ),
                        ),
                      )),
                ),
        ],
      ));
      imagesProcessed++;
      if (imagesProcessed >= imagesPerRow) {
        childs.add(Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 0),
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: Flex(
              crossAxisAlignment: cd == Axis.vertical
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              direction: cd,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: provisionalChilds,
            ),
          ),
        ));
        provisionalChilds = [];
        imagesProcessed = 0;
      }
    }
    return Padding(
      padding: const EdgeInsets.only(top: 30.0, left: 20),
      child: Column(
        children: childs,
      ),
    );
  }

  bool isVertical(BuildContext context) {
    return getCurrentDirection(context) == Axis.horizontal;
  }
}

class CustomHref extends StatelessWidget with AdaptiveTextSize {
  final Uri uri;
  final String text;

  CustomHref({Key? key, required this.uri, required this.text})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool notMobile = getCurrentDirection(context) == Axis.horizontal;
    return Padding(
      padding: EdgeInsets.only(
          left: notMobile ? 10 : 25,
          top: notMobile ? 0 : 15,
          bottom: notMobile ? 0 : 5),
      child: InkWell(
        onTap: () => uri.path == '' ? {} : helper.launchURL(uri),
        child: Text(
          text,
          textAlign: TextAlign.start,
          style: TextStyle(
            decoration: TextDecoration.underline,
            fontFamily: 'Questrial',
            fontSize: getadaptiveTextSize(context, 13),
            color: Theme.of(context).primaryColor.withRed(250),
          ),
        ),
      ),
    );
  }
}

class CustomImages {
  final String path;
  final String descriptionTitle;
  final String description;

  const CustomImages(this.path, this.descriptionTitle, this.description);
}
