import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class ExpandedTextsBloc extends StatelessWidget {
  final Widget leading;
  final Widget ending;
  final TextStyle? leadingStyle;
  final TextStyle? endingStyle;
  final Color? dividerColor;
  final bool? addDivider;
  final double? height;
  final bool? editableMode;
  const ExpandedTextsBloc({
    super.key,
    required this.leading,
    required this.ending,
    this.dividerColor,
    this.height,
    this.addDivider = true,
    this.leadingStyle,
    this.endingStyle,
    this.editableMode,
  });

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return SizedBox(
      height: height,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                leading, ending,
                // Text(
                //   "leading",
                //   style: leadingStyle ?? textTheme.displayMedium,
                // ),
                // Text(
                //   "ending",
                //   style: endingStyle ?? textTheme.displayMedium,
                // ),
              ],
            ),
          ),
          Visibility(
            visible: addDivider!,
            child: Divider(
              color: dividerColor ?? ColorsPallete.gray30,
              height: 1,
            ),
          )
        ],
      ),
    );
  }
}
