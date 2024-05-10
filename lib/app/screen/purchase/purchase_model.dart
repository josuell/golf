import 'package:flutter/material.dart';

class PurchaseModel {
  final dynamic value;
  final Widget? title;
  final Widget child;

  PurchaseModel({required this.value, required this.child, this.title});
}
