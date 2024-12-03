import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class SliderProgression extends StatefulWidget {
  final double maProgression;
  final int hcpLevel;
  const SliderProgression(this.maProgression,this.hcpLevel,{super.key});

  @override
  State<SliderProgression> createState() => _SliderProgressionState();
}

class _SliderProgressionState extends State<SliderProgression> {
  double _sliderValue = 60;
double heightLine = 28.68;

  @override
  void initState() {
    super.initState();
    _sliderValue = widget.maProgression;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: double.infinity,
          height:heightLine,
          child: SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: ColorsPallete.gray10,
            inactiveTrackColor: ColorsPallete.gray10,
            trackHeight: 16.0,
            minThumbSeparation: 100,
            thumbColor: ColorsPallete.orange60,
            overlayColor: Colors.orange.withOpacity(0.2),
            activeTickMarkColor: Colors.white,
            inactiveTickMarkColor: Colors.white,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8.0),
              overlayShape: SliderComponentShape.noOverlay,
              trackShape: const RoundedRectSliderTrackShape(),
          ),
          child: Slider(
            value: _sliderValue,
            min: 0,
            max: 100,

            onChanged: (value) {
            },
          ),
                ),
        ),
        ...List.generate(widget.hcpLevel, (index) {
          double positionFactor = (index + 1) / (widget.hcpLevel+1);
          return Positioned(
            left: MediaQuery.of(context).size.width * positionFactor,
            child: Container(
              width: 1,
              height: heightLine,
              color: Colors.white,
            ),
          );
        }),
      ],
    );
  }
}
