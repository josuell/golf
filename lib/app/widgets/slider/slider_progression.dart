import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class SliderProgression extends StatefulWidget {
  final double maProgression;
  final List<String> totalHcpLevel;

  const SliderProgression(this.maProgression, this.totalHcpLevel, {super.key});

  @override
  State<SliderProgression> createState() => _SliderProgressionState();
}

class _SliderProgressionState extends State<SliderProgression> {
  double _sliderValue = 60;
  double heightLine = 28.68;
  List<String> hcpLevel = [];

  @override
  void initState() {
    super.initState();
    _sliderValue = widget.maProgression;
    hcpLevel = widget.totalHcpLevel;
  }

  @override
  Widget build(BuildContext context) {
    return /*Stack(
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
        ...List.generate(hcpLevel.length, (index) {
          double positionFactor = (index + 1) / (hcpLevel.length+1);
          return Positioned(
            left: MediaQuery.of(context).size.width * positionFactor,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 1,
                  height: heightLine,
                  color: Colors.white,
                ),
                if(hcpLevel[index].isNotEmpty)Text(hcpLevel[index],style: Theme.of(context).textTheme.displaySmall!.copyWith(color: Colors.white),),
              ],
            ),
          );
        }),
      ],
    )*/
        Stack(
      alignment: Alignment.center,
      children: [
        // Le Slider
        SizedBox(
          width: double.infinity,
          height: heightLine,
          child: SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: ColorsPallete.gray10,
              inactiveTrackColor: ColorsPallete.gray10,
              trackHeight: 16.0,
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

        Positioned.fill(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(hcpLevel.length, (index) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Container(
                          width: 1,
                          height: heightLine,
                          color: Colors.white,
                        ),
                      ),
                      const Gap(4),
                      Text(
                        hcpLevel[index],
                        style: Theme.of(context).textTheme.displaySmall!.copyWith(color: Colors.white),
                      ),
                    ],
                  );
                }),
              );
            },
          ),
        ),
      ],
    );
  }
}
