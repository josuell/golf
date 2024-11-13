import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:percent_indicator/percent_indicator.dart';

class CustomCircularProgress extends StatefulWidget {
  final String labelValue;
  final String? labelIndicator;
  final Color? color;
  final String? title;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? textPadding;
  final TextStyle? labelValueStyle;
  final TextStyle? labelIndicatorStyle;
  final TextStyle? titleStyle;
  final double? radius;
  final double? lineWidth;
  final double? percent;
  const CustomCircularProgress({
    super.key,
    required this.labelValue,
    this.labelIndicator,
    this.color = ColorsPallete.blue60,
    this.title = "",
    this.backgroundColor = ColorsPallete.gray10,
    this.textPadding,
    this.labelValueStyle,
    this.titleStyle,
    this.labelIndicatorStyle,
    this.radius = 70,
    this.lineWidth = 17,
    this.percent = 0.78,
  });

  @override
  State<CustomCircularProgress> createState() => _CustomCircularProgressState();
}

class _CustomCircularProgressState extends State<CustomCircularProgress> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        CircularPercentIndicator(
          radius: widget.radius!,
          lineWidth: widget.lineWidth!,
          backgroundColor: widget.backgroundColor!,
          percent: widget.percent!,
          progressColor: widget.color,
          animateFromLastPercent: true,
          rotateLinearGradient: true,
          circularStrokeCap: CircularStrokeCap.round,
          center: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.labelValue,
                  style: widget.labelValueStyle ??
                      textTheme.titleLarge!.copyWith(
                        color: widget.color,
                      ),
                ),
                Visibility(
                  visible: widget.labelIndicator!.isNotEmpty,
                  child: Text(
                    widget.labelIndicator!,
                    textAlign: TextAlign.center,
                    style: widget.labelIndicatorStyle ??
                        textTheme.titleSmall!.copyWith(
                          fontWeight: FontWeight.normal,
                          color: widget.color,
                        ),
                  ),
                )
              ],
            ),
          ),
        ),
        Visibility(
          visible: widget.title!.isNotEmpty,
          child: Padding(
            padding: widget.textPadding ?? const EdgeInsets.only(top: 50),
            child: Text(
              widget.title!,
              textAlign: TextAlign.center,
              style: widget.titleStyle ??
                  textTheme.displayMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                    color: widget.color,
                  ),
            ),
          ),
        )
      ],
    );
  }
}
