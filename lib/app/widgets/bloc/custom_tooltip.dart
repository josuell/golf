import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CustomToolTip extends StatelessWidget {
  final String message;
  final Widget? child;
  const CustomToolTip({super.key, required this.message, this.child});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Tooltip(
      showDuration : const Duration(minutes: 1),
      enableTapToDismiss: true,
      message: message,
      triggerMode: TooltipTriggerMode.tap,
      decoration: BoxDecoration(
        color: ColorsPallete.blue30,
        borderRadius: BorderRadius.circular(8),
      ),
      textAlign: TextAlign.center,
      padding: const EdgeInsets.all(18),
      textStyle: textTheme.displayMedium!.copyWith(color: Colors.white),
      child: child ??
          Container(
            height: 24,
            width: 24,
            decoration: BoxDecoration(border: Border.all(color: ColorsPallete.blue80, width: 2), borderRadius: BorderRadius.circular(20)),
            child: const Center(
              child: Icon(
                Icons.question_mark,
                size: 13,
                color: ColorsPallete.blue80,
              ),
            ),
          ),
    );
  }
}
