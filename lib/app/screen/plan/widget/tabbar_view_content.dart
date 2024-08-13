import 'package:flutter/material.dart';

class TabbarViewContent extends StatelessWidget {
  final bool? isVisible;
  final String title;
  final Widget child;
  const TabbarViewContent({
    super.key,
    this.isVisible = false,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return child;
  }
}
