import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class SquareImageButton extends StatelessWidget {
  final String? text;
  final bool isSelected;
  final String image;
  final Function() onPressed;
  const SquareImageButton({
    super.key,
    required this.text,
    required this.isSelected,
    required this.image,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    TextTheme theme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: MediaQuery.of(context).size.width / 4.65,
        width: MediaQuery.of(context).size.width / 4.65,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: ColorsPallete.gray10, width: 1),
          color: isSelected ? ColorsPallete.blue : Colors.transparent,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(
                  image,
                ),
              ),
            ),
            Visibility(
              child: SizedBox(
                height: 25,
                child: Text(
                  text!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: theme.labelMedium!.copyWith(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
