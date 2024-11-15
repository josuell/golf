import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class PracticeSectorGame extends StatelessWidget {
  final String title;
  final Widget image;
  final String value;
  final Color? color;
  const PracticeSectorGame({
    super.key,
    required this.title,
    required this.value,
    this.color = ColorsPallete.orange60,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: image,
        ),
        const SizedBox(
          height: 10,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: textTheme.titleSmall!.copyWith(fontSize: 20, color: color),
          ),
        ),
        const SizedBox(
          height: 16,
        ),
        Text(
          value,
          textAlign: TextAlign.center,
          style: textTheme.titleLarge!.copyWith(fontSize: 32, color: color),
        ),
      ],
    );
  }
}
