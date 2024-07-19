import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:percent_indicator/percent_indicator.dart';

class CustomLinearProgress extends StatefulWidget {
  final double value;
  final Color? valueColor;
  final Color? backgroundColor;
  final String? text;
  final Color? textColor;
  final double? lineHeight;
  const CustomLinearProgress({
    super.key,
    required this.value,
    this.valueColor = ColorsPallete.blue80,
    this.backgroundColor = ColorsPallete.grey20,
    this.text = "",
    this.textColor = ColorsPallete.orange60,
    this.lineHeight = 15,
  });

  @override
  State<CustomLinearProgress> createState() => _CustomLinearProgressState();
}

class _CustomLinearProgressState extends State<CustomLinearProgress> {
  double percent = 0;
  @override
  void initState() {
    super.initState();
    percent = widget.value / 100;
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return TweenAnimationBuilder<double>(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        tween: Tween<double>(begin: 0, end: percent),
        builder: (context, value, _) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Visibility(
                visible: widget.text!.isNotEmpty,
                child: Column(
                  children: [
                    Text(
                      widget.text!,
                      style: textTheme.displaySmall!.copyWith(
                        color: widget.textColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    )
                  ],
                ),
              ),
              LinearPercentIndicator(
                lineHeight: widget.lineHeight!,
                percent: percent,
                animation: true,
                animationDuration: 500,
                backgroundColor: widget.backgroundColor,
                progressColor: widget.valueColor,
                barRadius: const Radius.circular(20),
                animateFromLastPercent: true,
              ),
            ],
          );
        });
  }
}
