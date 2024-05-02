import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class ExpandedTextsBloc extends StatelessWidget {
  final Widget leading;
  final Widget ending;
  final Color? dividerColor;
  final double? height;
  const ExpandedTextsBloc({
    super.key,
    required this.leading,
    required this.ending,
    this.dividerColor,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      child: Column(
        children: [
          height == null
              ? const SizedBox(
                  height: 10,
                )
              : const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [leading, ending],
          ),
          height == null
              ? const SizedBox(
                  height: 10,
                )
              : const Spacer(),
          Divider(
            color: dividerColor ?? ColorsPallete.grey30,
            height: 1,
          )
        ],
      ),
    );
  }
}
