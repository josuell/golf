import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';

class DurationText extends StatelessWidget {
  final int duration;
  const DurationText({super.key, required this.duration});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: FormatStringUtils.formatDuration(duration),
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontWeight: FontWeight.w500,
            ),
        children: [
          TextSpan(
            text: "\tmin",
            style: Theme.of(context).textTheme.displaySmall!.copyWith(
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}
