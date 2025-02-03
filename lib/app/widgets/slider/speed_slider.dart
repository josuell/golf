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
                trackShape: CustomTrackShape(reduceSize: (reduxSize ~/ 55).toDouble(), minus: 4, redux: 5, isGlobal: true),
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
