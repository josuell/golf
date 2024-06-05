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
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: background,
            ),
            Positioned.fill(
              child: text,
            )
          ],
        ),
      ),
    );
  }
}
