import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BackgroundShimmer extends StatelessWidget {
  final bool? isLoading;
  final Widget child;
  final bool? isDark;
  const BackgroundShimmer({
    super.key,
    this.isLoading = false,
    required this.child,
    this.isDark = true,
  });

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: isLoading!,
      effect: ShimmerEffect(
        baseColor: isDark! ? ColorsPallete.blue50 : ColorsPallete.grey80,
        highlightColor: isDark! ? ColorsPallete.blue40 : ColorsPallete.grey70,
        duration: const Duration(milliseconds: 1500),
      ),
      child: child,
    );
  }
}
