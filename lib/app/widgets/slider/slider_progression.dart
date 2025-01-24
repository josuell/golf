
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SliderProgression extends StatefulWidget {
  final double maProgression;
  final List<String> totalHcpLevel;

  const SliderProgression({required this.maProgression,required this.totalHcpLevel, super.key});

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
        _sliderValue = widget.maProgression.clamp(0, 100);
      });
    }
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
                activeTrackColor:  Colors.grey[300],
                inactiveTrackColor: Colors.grey[300],
                trackHeight: 16.0,
                thumbColor: Colors.orange,
                overlayColor: Colors.orange.withOpacity(0.2),
                activeTickMarkColor: Colors.white,
                inactiveTickMarkColor: Colors.white,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8.0),
                overlayShape: SliderComponentShape.noOverlay,
                trackShape: CustomTrackShape(reduxSize~/55),
              ),

              child: Slider(
                value: _sliderValue,
                min: 0,
                max: 100,
                onChanged: (value) {},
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
                              style: Theme.of(context).textTheme.displaySmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w500),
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

class CustomTrackShape extends SliderTrackShape {
  final int reduceSize;
  CustomTrackShape(this.reduceSize);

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

    // Ajustement pour correspondre à la piste visible
    final double trackLeft = offset.dx + thumbRadius;
    final double trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    final double trackWidth = parentBox.size.width - 2 * thumbRadius;

    final Paint activeTrackPaint = Paint()
      ..color = sliderTheme.activeTrackColor!
      ..style = PaintingStyle.fill;

    final Paint inactiveTrackPaint = Paint()
      ..color = sliderTheme.inactiveTrackColor!
      ..style = PaintingStyle.fill;

    // Dessiner la piste inactive
    final inactiveTrackRect = RRect.fromLTRBR(
      trackLeft, trackTop, trackLeft + trackWidth, trackTop + trackHeight,
      Radius.circular(trackHeight / 2),
    );
    context.canvas.drawRRect(inactiveTrackRect, inactiveTrackPaint);

    // Dessiner la piste active
    double activeTrackWidth = thumbCenter.dx - trackLeft;
    activeTrackWidth = activeTrackWidth.clamp(0, trackWidth);

    final activeTrackRect = RRect.fromLTRBR(
      trackLeft, trackTop, trackLeft + activeTrackWidth, trackTop + trackHeight,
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
    final double thumbRadius = sliderTheme.thumbShape!.getPreferredSize(isEnabled ?? true, isDiscrete ?? false).width / 1.4;

    // Ajuster les bords gauche et droit pour que le pouce reste dans les limites
    final double trackLeft = offset.dx + thumbRadius;
    final double trackWidth = parentBox.size.width - 2 * thumbRadius;
    final double trackTop = (parentBox.size.height - trackHeight) / 2;

    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }

}
