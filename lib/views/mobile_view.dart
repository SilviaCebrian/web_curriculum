import 'package:curriculum_web/views/base_view.dart';
import 'package:flutter/material.dart';

class MobileView extends BaseView {
  const MobileView({
    super.key,
    Key? keyChild,
    required super.controller,
    required super.tabs,
    required this.scaffoldKey,
    required this.width,
  });

  final double width;
  final GlobalKey<ScaffoldState> scaffoldKey;

  @override
  Widget build(BuildContext context) {
    return ContentViewWidget(
      controller: controller,
      tabs: tabs,
      widgetChild: IconButton(
        padding: EdgeInsets.zero,
        tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onPressed: () => scaffoldKey.currentState?.openEndDrawer(),
        icon: const Icon(Icons.menu_rounded, size: 30),
        color: Colors.white,
      ),
      screenRef: width,
    );
  }
}
