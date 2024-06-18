import 'package:flutter/material.dart';

class CustomColumnButton extends StatefulWidget {
  final Widget leading;
  final Widget text;
  final Function()? onPressed;
  const CustomColumnButton({
    super.key,
    required this.leading,
    required this.text,
    this.onPressed,
  });

  @override
  State<CustomColumnButton> createState() => _CustomColumnButtonState();
}

class _CustomColumnButtonState extends State<CustomColumnButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onPressed,
      child: SizedBox(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            widget.leading,
            const SizedBox(
              height: 5,
            ),
            widget.text
          ],
        ),
      ),
    );
  }
}
