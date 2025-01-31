import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'custom_track_shape.dart';

class SpeedSlider extends StatefulWidget {
  final double maProgression;
  final List<String> totalHcpLevel;

  const SpeedSlider({required this.maProgression, required this.totalHcpLevel, super.key});

  @override
  State<SpeedSlider> createState() => _SpeedSliderState();
}

class _SpeedSliderState extends State<SpeedSlider> {
  double _sliderValue = 60;
  double heightLine = 28.68;
  List<String> hcpLevel = [];

  @override
  void initState() {
    super.initState();
    _sliderValue = (widget.maProgression > 36) ? 37 : widget.maProgression;
    _sliderValue = (widget.maProgression < 0) ? -2 : widget.maProgression;
    hcpLevel = widget.totalHcpLevel;
  }

  @override
  void didUpdateWidget(covariant SpeedSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.maProgression != widget.maProgression) {
      setState(() {
        _sliderValue = (widget.maProgression > 35) ? 36 : widget.maProgression;
      });
    }
  }

  double getSliderPosition(double value, double min, double max, double width) {
    return ((value - min) / (max - min)) * width;
  }

  int getIndexFromValue(double value, double min, double max, int totalMarkers) {
    return ((value - min) / (max - min) * (totalMarkers - 1)).round();
  }

  double getValueFromIndex(int index, double min, double max, int totalMarkers) {
    return min + (index / (totalMarkers - 1)) * (max - min);
  }

  @override
  Widget build(BuildContext context) {
    int reduxSize = MediaQuery.of(context).size.width.toInt();
    return SizedBox(
      height: 50,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          SizedBox(
            width: double.infinity,
            height: heightLine,
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: Colors.grey[300],
                inactiveTrackColor: Colors.grey[300],
                trackHeight: 16.0,
                thumbColor: Colors.orange,
                overlayColor: Colors.orange.withOpacity(0.2),
                activeTickMarkColor: Colors.white,
                inactiveTickMarkColor: Colors.white,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8.0),
                overlayShape: SliderComponentShape.noOverlay,
                trackShape: CustomTrackShape(reduceSize: (reduxSize ~/ 55).toDouble(), minus: 4, redux: 5),
              ),
              child: Slider(
                value: _sliderValue,
                min: -2,
                max: 36,
                onChanged: (value) {},
              ),
            ),
          ),
          Positioned(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final screenWidth = constraints.maxWidth;
                final sectionWidth = screenWidth / (hcpLevel.length);
                const double offset = 0;

                return Stack(
                  children: List.generate(hcpLevel.length, (index) {
                    final position = (index / (hcpLevel.length - 1)) * screenWidth + offset;

                    return Positioned(
                      left: position - (index == 0 ? 0 : sectionWidth),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          (index != 0)
                              ? Container(
                                  width: 1,
                                  height: heightLine,
                                  color: Colors.white,
                                )
                              : Container(),
                          const Gap(4),
                          SizedBox(
                            width: sectionWidth * 0.9,
                            child: Text(
                              hcpLevel[index],
                              style:
                                  Theme.of(context).textTheme.displaySmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 11),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.start,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
//
// class CustomTrackShape extends SliderTrackShape {
//   final int reduceSize;
//   CustomTrackShape(this.reduceSize);
//
//   @override
//   void paint(
//       PaintingContext context,
//       Offset offset, {
//         required Animation<double> enableAnimation,
//         bool isDiscrete = false,
//         bool isEnabled = true,
//         required RenderBox parentBox,
//         Offset? secondaryOffset,
//         required SliderThemeData sliderTheme,
//         required TextDirection textDirection,
//         required Offset thumbCenter,
//       }) {
//     final double trackHeight = sliderTheme.trackHeight ?? 4.0;
//     final double thumbRadius = sliderTheme.thumbShape!.getPreferredSize(isEnabled,isDiscrete).width / 2;
//     final double trackLeft = offset.dx;
//     final double trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
//     final double trackWidth = parentBox.size.width - 2 * trackLeft;
//
//     final Paint activeTrackPaint = Paint()
//       ..color = sliderTheme.activeTrackColor!
//       ..style = PaintingStyle.fill;
//
//     final Paint inactiveTrackPaint = Paint()
//       ..color = sliderTheme.inactiveTrackColor!
//       ..style = PaintingStyle.fill;
//
//     final inactiveTrackRect = RRect.fromLTRBR(
//       trackLeft, trackTop, trackLeft + trackWidth, trackTop + trackHeight,
//       Radius.circular(trackHeight / 2),
//     );
//     context.canvas.drawRRect(inactiveTrackRect, inactiveTrackPaint);
//
//     double activeTrackWidth = thumbCenter.dx - trackLeft;
//     activeTrackWidth = activeTrackWidth.clamp(thumbRadius, trackWidth - thumbRadius);
//
//     final activeTrackRect = RRect.fromLTRBR(
//       trackLeft, trackTop, trackLeft + activeTrackWidth, trackTop + trackHeight,
//       Radius.circular(trackHeight / 2),
//     );
//     context.canvas.drawRRect(activeTrackRect, activeTrackPaint);
//   }
//
//   @override
//   Rect getPreferredRect({
//     required RenderBox parentBox,
//     Offset offset = Offset.zero,
//     required SliderThemeData sliderTheme,
//     bool? isEnabled,
//     bool? isDiscrete,
//   }) {
//     final double trackHeight = sliderTheme.trackHeight ?? 16.0;
//     final double trackWidth = parentBox.size.width-(reduceSize*(reduceSize/4));
//     final double trackLeft = offset.dx+(reduceSize/6);
//     final double trackTop = (parentBox.size.height - trackHeight) / 2;
//
//     return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
//   }
//
//
// }
