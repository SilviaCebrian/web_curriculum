import 'package:flutter/material.dart';
import 'package:url_launcher/link.dart';
import '../widgets/header/custom_tab.dart';
import 'package:curriculum_web/l10n/app_localizations.dart';
import 'package:curriculum_web/utils/helpers.dart' as helper;

abstract class BaseView extends StatelessWidget {
  final TabController controller;
  final List<ContentView> tabs;
  const BaseView({super.key, required this.controller, required this.tabs});
}

class ContentViewWidget extends StatelessWidget {
  final TabController controller;
  final List<ContentView> tabs;
  final Widget widgetChild;
  final double screenRef;
  const ContentViewWidget({
    super.key,
    required this.controller,
    required this.tabs,
    required this.widgetChild,
    required this.screenRef,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.zero,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //Top name
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Container(
                  padding: const EdgeInsets.only(top: 20),
                  child: RichText(
                    text: TextSpan(
                      text: AppLocalizations.of(context)!.headerTitle,
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'Dangrek',
                        fontSize: 30,
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: '.',
                          style: TextStyle(
                            color: Theme.of(context).primaryColor,
                            fontFamily: 'Dangrek',
                            fontSize: 35,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              widgetChild,
            ],
          ),
        ),
        Expanded(
          child: SizedBox(
            height: screenRef,
            child: TabBarView(
              controller: controller,
              children: tabs.map((e) => e.content).toList(),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 10.0, top: 10.0, bottom: 10.0),
          child: SizedBox(
            width: double.infinity,
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  "© Silvia Cebrián Ruiz ${DateTime.now().year}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: 'Questrial',
                    fontSize: 15,
                  ),
                ),
                const Text(
                  '  ·  ',
                  style: TextStyle(
                    color: Colors.white54,
                    fontFamily: 'Questrial',
                    fontSize: 15,
                  ),
                ),
                const _TextVersionLink(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Enlace discreto a `cv.html`, la versión en texto del CV para buscadores,
/// IAs y lectores de pantalla. [Link] genera un `<a href>` real en el DOM.
class _TextVersionLink extends StatelessWidget {
  const _TextVersionLink();

  @override
  Widget build(BuildContext context) {
    return Link(
      // Relativo al base href (/curriculum/), así vale en local y publicado.
      uri: Uri.base.resolve('cv.html'),
      target: LinkTarget.blank,
      builder: (context, followLink) => MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: followLink,
          child: Text(
            AppLocalizations.of(context)!.textVersionLink,
            style: const TextStyle(
              color: Colors.white54,
              fontFamily: 'Questrial',
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }
}

class EmailViewWidget extends StatelessWidget {
  const EmailViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    double? textSize = 18;
    return TextButton(
      style: ButtonStyle(
        overlayColor: WidgetStatePropertyAll(Theme.of(context).primaryColor),
      ),
      onPressed: helper.mailTo,
      child: Align(
        alignment: Alignment.center,
        child: RichText(
          text: TextSpan(
            text: AppLocalizations.of(context)?.email,
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Dangrek',
              fontSize: textSize,
            ),
            children: <TextSpan>[
              TextSpan(
                text: '.',
                style: TextStyle(
                  color: Theme.of(context).primaryColor,
                  fontFamily: 'Dangrek',
                  fontSize: textSize,
                ),
              ),
              TextSpan(
                text: 'com',
                style: TextStyle(fontFamily: 'Dangrek', fontSize: textSize),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ContentView {
  final CustomTab tab;
  final Widget content;

  const ContentView({Key? key, required this.tab, required this.content});
}
