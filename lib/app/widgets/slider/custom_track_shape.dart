import 'package:flutter/material.dart';

class CustomTrackShape extends SliderTrackShape {
  final double reduceSize;
  final double minus;
  final double redux;
  final bool isGlobal;

  CustomTrackShape({required this.reduceSize,  this.minus=0,  this.redux=0, this.isGlobal = false});

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required Animation<double> enableAnimation,
    bool isDiscrete = false,
    bool isEnabled = true,
    required RenderBox parentBox,
    Offset? secondaryOffset,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required Offset thumbCenter,
  }) {
    final double trackHeight = sliderTheme.trackHeight ?? 4.0;
    final double thumbRadius = sliderTheme.thumbShape!.getPreferredSize(isEnabled, isDiscrete).width / 2;

    final double trackLeft = (isGlobal) ? offset.dx : offset.dx + thumbRadius;
    final double trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    final double trackWidth = parentBox.size.width - 2 * (isGlobal ? trackLeft : thumbRadius);

    final Paint activeTrackPaint = Paint()
      ..color = sliderTheme.activeTrackColor!
      ..style = PaintingStyle.fill;

    final Paint inactiveTrackPaint = Paint()
      ..color = sliderTheme.inactiveTrackColor!
      ..style = PaintingStyle.fill;

    final inactiveTrackRect = RRect.fromLTRBR(
      trackLeft,
      trackTop,
      trackLeft + trackWidth,
      trackTop + trackHeight,
      Radius.circular(trackHeight / 2),
    );
    context.canvas.drawRRect(inactiveTrackRect, inactiveTrackPaint);
    //
    double activeTrackWidth = thumbCenter.dx - trackLeft;
    activeTrackWidth = (isGlobal) ?
    activeTrackWidth.clamp(thumbRadius, trackWidth - thumbRadius) :
    activeTrackWidth.clamp(0, trackWidth);

    final activeTrackRect = RRect.fromLTRBR(
      trackLeft,
      trackTop,
      trackLeft + activeTrackWidth,
      trackTop + trackHeight,
      Radius.circular(trackHeight / 2),
    );
    context.canvas.drawRRect(activeTrackRect, activeTrackPaint);
  }

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool? isEnabled,
    bool? isDiscrete,
  }) {
    final double thumbRadius = sliderTheme.thumbShape!.getPreferredSize(isEnabled ?? true, isDiscrete ?? false).width / 1.4;

    final double trackHeight = sliderTheme.trackHeight ?? 16.0;
    final double trackLeft = (isGlobal)?offset.dx + (reduceSize / redux + 3):offset.dx + thumbRadius;
    final double trackWidth = (isGlobal)?parentBox.size.width - (reduceSize * (reduceSize / minus)): parentBox.size.width - 2 * thumbRadius;
    final double trackTop = (parentBox.size.height - trackHeight) / 2;

    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}
