import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class SliderProgression extends StatefulWidget {
  final double maProgression;
  const SliderProgression(this.maProgression,{super.key});

  @override
  State<SliderProgression> createState() => _SliderProgressionState();
}

class _SliderProgressionState extends State<SliderProgression> {
  double _sliderValue = 60;


  @override
  void initState() {
    super.initState();
    _sliderValue = widget.maProgression;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.8,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: ColorsPallete.gray10,
            inactiveTrackColor: ColorsPallete.gray10,
            // valueIndicatorColor: Colors.transparent,
            valueIndicatorStrokeColor: Colors.transparent,
            trackHeight: 16.0,
            minThumbSeparation: 100,
            thumbColor: ColorsPallete.orange60,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8.0),
            overlayColor: Colors.orange.withOpacity(0.2),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 20.0),
            tickMarkShape: const RoundSliderTickMarkShape(),
            activeTickMarkColor: Colors.white,
            inactiveTickMarkColor: Colors.white,
            trackShape: const RoundedRectSliderTrackShape(),

          ),
          child: Slider(
            value: _sliderValue,
            min: 0,
            max: 100,

            // divisions: 4,
            onChanged: (value) {
              // setState(() {
              //   _sliderValue = value;
              // });
            },
          ),
        ),
          ...List.generate(3, (index) {
            double positionFactor = (index + 1) / 5; // positions: 25%, 50%, 75%
            return Positioned(
              left: MediaQuery.of(context).size.width * positionFactor,
              child: Container(
                width: 1,
                height: 28.68,
                color: Colors.white,
              ),
            );
          }),
        ],
      ),
    );
  }
}
