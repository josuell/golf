import 'package:flutter/material.dart';

class PercentTestingModel {
  late int value;
  late String label;
  late Color? color;

  PercentTestingModel({
    required this.value,
    required this.label,
    this.color = Colors.white,
  });
}
