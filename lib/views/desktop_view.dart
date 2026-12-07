import 'package:curriculum_web/views/base_view.dart';
import 'package:flutter/material.dart';
import '../widgets/header/custom_tab_bar.dart';

class DesktopView extends BaseView {
  const DesktopView(
      {Key? key,
      Key? keyChild,
      required controller,
      required tabs,
      required this.height})
      : super(key: key, controller: controller, tabs: tabs);
  final double height;

  @override
  Widget build(BuildContext context) {
    return ContentViewWidget(
        controller: controller,
        tabs: tabs,
        widgetChild: Row(children: [
          CustomTabBar(
            controller: controller,
            tabs: tabs.map((e) => e.tab).toList(),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 50),
            child: EmailViewWidget(),
          )
        ]),
        screenRef: height);
  }
}
