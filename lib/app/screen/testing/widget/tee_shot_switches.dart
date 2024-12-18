import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../../utils/common.dart';

class TeesShotSwitches extends StatefulWidget {
  const TeesShotSwitches({super.key, required this.switchValues});
  final List<bool> switchValues;

  @override
  State<TeesShotSwitches> createState() => _TeesShotSwitchesState();
}

class _TeesShotSwitchesState extends State<TeesShotSwitches> {

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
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
                "${word.ball} ${index + 1}",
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
                  Text(
                    word.out,
                    style:
                        const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                  const Gap(5),
                  FlutterSwitch(
                    width: 36.0,
                    height: 18.0,
                    toggleSize: 10.0,
                    value: widget.switchValues[index],
                    activeColor: ColorsPallete.green60,
                    inactiveColor: ColorsPallete.gray60,
                    onToggle: (value) {
                      setState(() {
                        widget.switchValues[index] = value;
                      });
                    },
                  ),
                  const Gap(5),
                   Text(
                    word.ballIn,
                    style:
                        const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ],
              )
            ],
          );
        });
  }
}
