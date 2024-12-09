import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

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
  void didUpdateWidget(covariant SliderProgression oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.maProgression != widget.maProgression) {
      setState(() {
        _sliderValue = widget.maProgression;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return
      SizedBox(
        height: 30,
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
                  trackShape: const RoundedRectSliderTrackShape(),
                ),
                child: Slider(
                  value: _sliderValue,
                  min: 0,
                  max: 100,
                  onChanged: (value) {
                    setState(() {

                    });
                  },
                ),
              ),
            ),

            Positioned.fill(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final screenWidth = constraints.maxWidth;
                  final sectionWidth = screenWidth / hcpLevel.length;

                  return Stack(
                    children: List.generate(hcpLevel.length, (index) {
                      final position = (index + 0.5) * sectionWidth;

                      return Positioned(
                        left: position - (sectionWidth / 2),
                        width: sectionWidth,
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 1,
                                height: heightLine,
                                color: Colors.white,
                              ),
                              const Gap(4),
                              Text(
                                hcpLevel[index],
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(color: Colors.white,fontWeight: FontWeight.w500),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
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
