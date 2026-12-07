import 'package:flutter/material.dart';

class CustomTab extends StatelessWidget {
  final String title;
  final int position;
  const CustomTab({super.key, required this.title, required this.position});
  @override
  Widget build(BuildContext context) {
    return Tab(
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Dangrek',
          fontSize: 20,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
