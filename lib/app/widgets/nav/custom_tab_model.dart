import 'package:flutter/material.dart';

class TabItem {
  final String text;
  final double? width;
  final Widget widget;

  TabItem({
    required this.text,
    required this.widget,
    this.width = 90,
  });
}
