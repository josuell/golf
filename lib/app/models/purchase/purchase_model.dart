import 'package:flutter/material.dart';

class PurchaseModel<T> {
  final T value;
  final Widget? title;
  final Widget child;

  PurchaseModel({
    required this.value,
    required this.child,
    this.title,
  });
}
