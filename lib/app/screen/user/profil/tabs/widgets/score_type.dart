import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';

class ScoreType extends StatelessWidget {
  final String text;
  final bool isSelected;
  final Widget? image;
  const ScoreType(
      {super.key, required this.text, required this.isSelected, this.image});

  @override
  Widget build(BuildContext context) {
    TextTheme theme = Theme.of(context).textTheme;
    return GestureDetector(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        height: 83,
        width: 83,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.grey10, width: 1),
            color: isSelected ? AppColors.blue : Colors.transparent),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 53,
              width: 61,
              child: image ??
                  Image.asset(
                    AppImageAssets.logo,
                    fit: BoxFit.cover,
                  ),
            ),
            Text(
              text,
              style: theme.labelMedium,
            )
          ],
        ),
      ),
    );
  }
}
