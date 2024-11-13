import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class PointMisEnJeuScreen extends StatefulWidget {
  const PointMisEnJeuScreen({super.key});

  @override
  State<PointMisEnJeuScreen> createState() => _PointMisEnJeuScreenState();
}

class _PointMisEnJeuScreenState extends State<PointMisEnJeuScreen> {
  List<bool> putBall = List.filled(14, false, growable: true);

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 5.0,
          mainAxisSpacing: 5.0,
        ),
        shrinkWrap: true,
        itemCount: 14,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (BuildContext context, int index) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Balle ${index + 1}",
                style: Theme.of(context)
                    .textTheme
                    .displayLarge!
                    .copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              const Gap(24),
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Out",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold),
                  ),
                 /* Expanded(
                    child: Transform.scale(
                      scale: 0.75,
                      child: Switch(
                          activeTrackColor: ColorsPallete.green60,
                          activeColor: Colors.white,
                          inactiveTrackColor: ColorsPallete.gray60,
                          trackOutlineColor: WidgetStateColor.transparent,
                          inactiveThumbColor: Colors.white,
                          value: putBall[index],
                          onChanged: (value) {
                            putBall[index] = value;
                            setState(() {});
                          }),
                    ),
                  ),*/
                  const Gap(5),
                  FlutterSwitch(
                    width: 36.0,
                    height: 18.0,
                    toggleSize: 10.0,
                    value: putBall[index],
                    activeColor: ColorsPallete.green60,
                    inactiveColor: ColorsPallete.gray60,
                    onToggle: (value) {
                      setState(() {
                        putBall[index] = value;
                      });
                    },
                  ),
                  const Gap(5),
                  const Text(
                    "In",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              )
            ],
          );
        });
  }
}
