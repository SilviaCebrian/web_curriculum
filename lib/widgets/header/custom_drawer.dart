import 'package:flutter/material.dart';
import '../../views/base_view.dart';
import '../custom/close_button_animated.dart';
import 'social_links.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({
    super.key,
    required this.tabs,
    required this.height,
    required this.controller,
  });
  final List<ContentView> tabs;
  final double height;
  final TabController controller;

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer>
    with SingleTickerProviderStateMixin {
  late AnimationController _drawerSlideController;
  static const _initialDelayTime = Duration(milliseconds: 50);
  static const _itemSlideTime = Duration(milliseconds: 450);
  static const _staggerTime = Duration(milliseconds: 200);
  static const _buttonDelayTime = Duration(milliseconds: 150);
  static const _buttonTime = Duration(milliseconds: 500);

  late Duration _animationDuration;
  final List<Interval> _itemSlideIntervals = [];

  @override
  void initState() {
    super.initState();
    _animationDuration =
        _initialDelayTime +
        (_staggerTime * widget.tabs.length) +
        _buttonDelayTime +
        _buttonTime;
    _createAnimationIntervals();

    _drawerSlideController = AnimationController(
      vsync: this,
      duration: _animationDuration,
    )..forward();
  }

  @override
  void dispose() {
    _drawerSlideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);
    return Container(
      width: size.width,
      height: size.height,
      color: theme.colorScheme.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10, bottom: 20),
            child: CloseButtonAnimated(
              buttonSize: 30,
              color: theme.primaryColor,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          Expanded(
            flex: 2,
            child: ListView(
              children: widget.tabs.indexed.map((entry) {
                final (index, e) = entry;
                return AnimatedBuilder(
                  animation: _drawerSlideController,
                  builder: (BuildContext context, Widget? child) {
                    final animationPercent = Curves.easeOut.transform(
                      _itemSlideIntervals[index].transform(
                        _drawerSlideController.value,
                      ),
                    );
                    final opacity = animationPercent;
                    final slideDistance = (1.0 - animationPercent) * 150;

                    return Opacity(
                      opacity: opacity,
                      child: Transform.translate(
                        offset: Offset(slideDistance, 0),
                        child: child,
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10, top: 10),
                    child: ListTile(
                      title: Text(
                        e.tab.title,
                        style: const TextStyle(
                          fontFamily: 'Dangrek',
                          fontSize: 28,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onTap: () {
                        widget.controller.animateTo(
                          e.tab.position,
                          duration: const Duration(seconds: 2),
                          curve: Curves.easeInOut,
                        );
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 30, bottom: 40),
            child: SocialLinksRow(),
          ),
        ],
      ),
    );
  }

  void _createAnimationIntervals() {
    final totalMs = _animationDuration.inMilliseconds;
    for (var i = 0; i < widget.tabs.length; ++i) {
      final startTime = _initialDelayTime + (_staggerTime * i);
      final endTime = startTime + _itemSlideTime;
      _itemSlideIntervals.add(
        Interval(
          startTime.inMilliseconds / totalMs,
          (endTime.inMilliseconds / totalMs).clamp(0.0, 1.0),
        ),
      );
    }
    assert(_itemSlideIntervals.length == widget.tabs.length);
  }
}
