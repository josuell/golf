import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';

class PercentTestingModel {
  late double? value;
  late double? percent;
  late String label;
  late Color? color;
  late GameSector? gameSector;

  PercentTestingModel({
    required this.value,
    this.percent,
    required this.label,
    this.color = Colors.white,
    this.gameSector = GameSector.putting,
  });
}
