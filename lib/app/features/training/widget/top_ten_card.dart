import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class TopTenCard extends StatefulWidget {
  final String imagePath;
  final String labelText;

  const TopTenCard(
      {super.key, required this.imagePath, required this.labelText});

  @override
  State<TopTenCard> createState() => _TopTenCardState();
}

class _TopTenCardState extends State<TopTenCard> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      height: MediaQuery.of(context).size.height / 2.5,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: AssetImage(widget.imagePath),
            fit: BoxFit.cover,
          )),
      child: Stack(
        children: [
          Positioned.fill(
            bottom: 15.0,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16) 
                ),
                child: Text(widget.labelText,
                    style: textTheme.titleMedium?.copyWith(
                      color: ColorsPallete.white,
                    )),
              ),
            ),
          )
        ],
      ),
    );
  }
}
