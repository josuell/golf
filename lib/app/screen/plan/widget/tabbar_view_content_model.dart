import 'package:flutter/material.dart';

class TabbarViewContentModel {
  final bool isVisible;
  final Widget child;
  final String title;

  TabbarViewContentModel({
    required this.isVisible,
    required this.child,
    required this.title,
  });
}
