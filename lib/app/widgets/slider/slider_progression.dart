import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class SliderProgression extends StatefulWidget {
  const SliderProgression({super.key});

  @override
  State<SliderProgression> createState() => _SliderProgressionState();
}

class _SliderProgressionState extends State<SliderProgression> {
  double _sliderValue = 60;
  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        activeTrackColor: ColorsPallete.gray10,
        inactiveTrackColor: ColorsPallete.gray10,
        trackHeight: 16.0,
        thumbColor: ColorsPallete.orange60,

        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8.0),
        overlayColor: Colors.orange.withOpacity(0.2),
        overlayShape: const RoundSliderOverlayShape(overlayRadius: 20.0),
        tickMarkShape: const RoundSliderTickMarkShape(),
        activeTickMarkColor: Colors.white,
        inactiveTickMarkColor: Colors.white,
      ),
      child: Slider(
        value: _sliderValue,
        min: 0,
        max: 100,
        divisions: 4,
        onChanged: (value) {
          setState(() {
            _sliderValue = value;
          });
        },
      ),
    );
  }
}
