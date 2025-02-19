import 'package:flutter/material.dart';

class ImageHomeTotalScore extends StatelessWidget {
  final String title;
  final double? value;
  final String indexValue;
  final TextStyle? titleStyle;
  final TextStyle? valueStyle;
  final TextStyle? indexStyle;
  final Widget thumbnail;
  const ImageHomeTotalScore({
    super.key,
    required this.title,
    required this.value,
    this.titleStyle,
    this.valueStyle,
    required this.indexValue,
    this.indexStyle,
    required this.thumbnail,
  });

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: thumbnail,
        ),
        Column(
          children: [
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: titleStyle ??
                  textTheme.titleMedium!.copyWith(
                    color: Colors.white,
                    fontSize: 24,
                  ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Divider(),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value == null ? "-" : value!.toStringAsFixed(1),
                  style: valueStyle ??
                      textTheme.titleLarge!.copyWith(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(
                  width: 5,
                ),
                Text(
                  indexValue,
                  style: indexStyle ??
                      textTheme.displayLarge!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
