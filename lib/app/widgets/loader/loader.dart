import 'package:flutter/material.dart';
import 'package:flutter_animated_loadingkit/flutter_animated_loadingkit.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class Loader extends StatelessWidget {
  final Color? color;
  const Loader({
    super.key,
    this.color = ColorsPallete.green50,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedLoadingSpiralLines(
      numberOfLines: 2,
      strokeWidth: 3,
      color: color!,
    );
  }
}
