import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class RectangleCard extends StatefulWidget {
  final String imagePath;

  const RectangleCard({super.key, required this.imagePath});

  @override
  State<RectangleCard> createState() => _RectangleCardCardState();
}

class _RectangleCardCardState extends State<RectangleCard> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(29),
        image:  DecorationImage(image: AssetImage(widget.imagePath), fit: BoxFit.cover)
      ),
      child:  Stack(
        children: [
          Positioned(
            child: Align(
              alignment: Alignment.center,
              child: Text('Putting', style: textTheme.titleLarge?.copyWith(
                color: ColorsPallete.white
              ),),
            ),
          )
        ],
      ),
    );
  }
}
