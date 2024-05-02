import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CircleCard extends StatefulWidget {
  final String imagePath;
  final String labelText;

  const CircleCard(
      {super.key, required this.imagePath, required this.labelText});

  @override
  State<CircleCard> createState() => _CircleCardState();
}

class _CircleCardState extends State<CircleCard> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        CircleAvatar(
          maxRadius: 60,
          minRadius: 60,
          backgroundColor: ColorsPallete.white,
          child: SvgPicture.asset(
            widget.imagePath,
            fit: BoxFit.cover,
          ),
        ),
        Text(
          widget.labelText,
          style: textTheme.titleMedium?.copyWith(
              color: ColorsPallete.white,
              fontWeight: FontWeight.w700,
              overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}
