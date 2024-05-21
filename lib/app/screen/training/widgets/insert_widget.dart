import 'package:flutter/material.dart';

class InsertWidget<T> extends StatelessWidget {
  final Widget background;
  final Widget text;
  final T value;
  final Function()? onInsertPressed;
  const InsertWidget({
    super.key,
    required this.background,
    required this.text,
    this.onInsertPressed,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onInsertPressed,
      child: Container(
        width: double.maxFinite,
        height: double.maxFinite,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
        child: Stack(
          fit: StackFit.expand,
          children: [background, text],
        ),
      ),
    );
  }
}
