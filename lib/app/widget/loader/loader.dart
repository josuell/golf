import 'package:flutter/material.dart';
import 'package:flutter_animated_loadingkit/flutter_animated_loadingkit.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';

class Loader extends StatelessWidget {
  final Color? color;
  const Loader({super.key, this.color = AppColors.blue70});

  @override
  Widget build(BuildContext context) {
    return AnimatedLoadingSpiralLines(
      numberOfLines: 2,
      strokeWidth: 3,
      color: color!,
    );
  }
}
