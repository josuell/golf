import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';

class DurationText extends StatelessWidget {
  final int duration;
  final Color? color;
  final bool? showMinuteLabel;
  final TextStyle? style;
  const DurationText({
    super.key,
    required this.duration,
    this.color,
    this.showMinuteLabel = true,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        text: FormatStringUtils.formatDuration(duration),
        style: style ??
            Theme.of(context).textTheme.displayMedium!.copyWith(
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
        children: [
          showMinuteLabel!
              ? TextSpan(
                  text: "\tmin",
                  style: Theme.of(context).textTheme.displaySmall!.copyWith(
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                )
              : const TextSpan(),
        ],
      ),
    );
  }
}
