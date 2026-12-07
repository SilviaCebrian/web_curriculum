import 'package:flutter/material.dart';
import 'package:curriculum_web/widgets/header/custom_drawer.dart';
import 'package:curriculum_web/widgets/header/custom_tab.dart';
import '../views/base_view.dart';
import '../views/desktop_view.dart';
import '../views/mobile_view.dart';
import '../widgets/tabs/about_me_tab.dart';
import '../widgets/tabs/home_tab.dart';
import '../widgets/tabs/projects_tab.dart';
import '../widgets/tabs/contact_tab.dart';
import 'package:curriculum_web/utils/helpers.dart' as helper;
import 'package:curriculum_web/l10n/app_localizations.dart';
import 'package:curriculum_web/utils/breakpoints.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  static const int _tabCount = 4;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  late final TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(
      length: _tabCount,
      vsync: this,
      initialIndex: _initialTabFromUrl(),
    );
  }

  /// `?tab=N` en la URL abre directamente esa pestaña (enlaces y capturas).
  static int _initialTabFromUrl() {
    final tab = int.tryParse(Uri.base.queryParameters['tab'] ?? '');
    return (tab != null && tab >= 0 && tab < _tabCount) ? tab : 0;
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  List<ContentView> _buildContentViews(AppLocalizations l10n) => [
    ContentView(
      tab: CustomTab(title: l10n.home.toUpperCase(), position: 0),
      content: const HomeTab(),
    ),
    ContentView(
      tab: CustomTab(title: l10n.aboutMe.toUpperCase(), position: 1),
      content: const AboutMeTab(),
    ),
    ContentView(
      tab: CustomTab(title: l10n.projects.toUpperCase(), position: 2),
      content: const ProyectsTab(),
    ),
    ContentView(
      tab: CustomTab(title: l10n.contact.toUpperCase(), position: 3),
      content: const ContactTab(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final contentViews = _buildContentViews(AppLocalizations.of(context)!);
    assert(contentViews.length == _tabCount);

    final size = MediaQuery.sizeOf(context);
    final double screenHeight = size.height;
    final double screenWidth = size.width;
    final double topPadding = screenHeight * 0.01;
    final double bottomPadding = screenHeight * 0.01;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(color: Theme.of(context).colorScheme.surface),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SideLayout(),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: bottomPadding,
                  top: topPadding,
                ),
                child: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    if (!isDesktopWidth(constraints.maxWidth)) {
                      return MobileView(
                        controller: tabController,
                        width: screenWidth,
                        scaffoldKey: scaffoldKey,
                        tabs: contentViews,
                      );
                    } else {
                      return DesktopView(
                        height: screenHeight * 0.85,
                        controller: tabController,
                        tabs: contentViews,
                      );
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      endDrawer: CustomDrawer(
        controller: tabController,
        tabs: contentViews,
        height: screenHeight,
      ),
      key: scaffoldKey,
    );
  }
}

class SideLayout extends StatelessWidget {
  final String linkedinPath = 'assets/icons/linkedin.png';
  final String githubPath = 'assets/icons/github.png';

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
            child: _ButtonLeftPanel(
              asyncFunc: helper.linkedin,
              url: linkedinPath,
              label: 'LinkedIn',
            ),
          ),
          _ButtonLeftPanel(
            asyncFunc: helper.github,
            url: githubPath,
            label: 'GitHub',
          ),
        ],
      ),
    );
  }
}

class _ButtonLeftPanel extends StatelessWidget {
  final void Function() asyncFunc;
  final String url;

  /// Nombre de la red (marca, no se traduce).
  final String label;

  const _ButtonLeftPanel({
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
