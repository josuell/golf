import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:percent_indicator/percent_indicator.dart';

class CustomCircularProgress extends StatefulWidget {
  final String labelValue;
  final String? labelIndicator;
  final Color? color;
  final String? title;
  final Color? backgroundColor;
  const CustomCircularProgress({
    super.key,
    required this.labelValue,
    this.labelIndicator,
    this.color = ColorsPallete.blue60,
    this.title,
    this.backgroundColor = ColorsPallete.grey10,
  });

  @override
  State<CustomCircularProgress> createState() => _CustomCircularProgressState();
}

class _CustomCircularProgressState extends State<CustomCircularProgress> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return SizedBox(
      width: 150,
      child: Column(
        children: [
          CircularPercentIndicator(
            radius: 70,
            lineWidth: 15,
            backgroundColor: widget.backgroundColor!,
            percent: 0.78,
            progressColor: widget.color,
            circularStrokeCap: CircularStrokeCap.round,
            center: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.labelValue,
                  style: textTheme.titleLarge!.copyWith(color: widget.color),
                ),
                Visibility(
                  visible: widget.labelIndicator!.isNotEmpty,
                  child: Text(
                    widget.labelIndicator!,
                    style: textTheme.titleSmall!.copyWith(
                      fontWeight: FontWeight.normal,
                      color: widget.color,
                    ),
                  ),
                )
              ],
            ),
          ),
          const SizedBox(
            height: 50,
          ),
          Visibility(
            visible: widget.title!.isNotEmpty,
            child: Text(
              widget.title!,
              style: textTheme.displayMedium!.copyWith(
                fontWeight: FontWeight.bold,
                color: widget.color,
              ),
            ),
          )
        ],
      ),
    );
  }
}
