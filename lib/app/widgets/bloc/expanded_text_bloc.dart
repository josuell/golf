import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class ExpandedTextsBloc extends StatelessWidget {
  final Widget leading;
  final Widget ending;
  final Color? dividerColor;
  final bool? addDivider;
  final double? height;
  const ExpandedTextsBloc({
    super.key,
    required this.leading,
    required this.ending,
    this.dividerColor,
    this.height,
    this.addDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [leading, ending],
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
