import 'package:flutter/material.dart';

class CustomTrackShape extends SliderTrackShape {
  final double reduceSize;
  final double minus;
  final double redux;
  CustomTrackShape({required this.reduceSize, required this.minus, required this.redux});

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
    final double trackLeft = offset.dx;
    final double trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    final double trackWidth = parentBox.size.width - 2 * trackLeft;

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
    activeTrackWidth = activeTrackWidth.clamp(thumbRadius, trackWidth - thumbRadius);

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
    final double trackHeight = sliderTheme.trackHeight ?? 16.0;
    final double trackWidth = parentBox.size.width - (reduceSize * (reduceSize / minus));
    final double trackLeft = offset.dx + (reduceSize / redux + 3);
    final double trackTop = (parentBox.size.height - trackHeight) / 2;

    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}
