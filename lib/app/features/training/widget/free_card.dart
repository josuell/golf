import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class FreeCard extends StatefulWidget {
  final String imagePath;
  final String labelText;

  const FreeCard({super.key, required this.imagePath, required this.labelText});

  @override
  State<FreeCard> createState() => _FreeCardState();
}

class _FreeCardState extends State<FreeCard> {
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
              top: 9,
              right: 14,
              child: Align(
                alignment: Alignment.topRight,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: ColorsPallete.orange90,
                    borderRadius: BorderRadius.circular(36),
                  ),
                  child: Text(
                    'Free',
                    style: textTheme.titleMedium
                        ?.copyWith(color: ColorsPallete.white),
                  ),
                ),
              )),
          Positioned.fill(
            bottom: 15.0,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(16)),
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
