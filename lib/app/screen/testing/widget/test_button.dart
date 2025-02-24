import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../../utils/common.dart';
import '../../../models/testing/practice/level_model.dart';
import '../../../models/testing/practice/testing_model.dart';

class TestButton extends StatefulWidget {
  final TestingModel option;
  final Function(LevelModel level, int index)? onStartTest;

  const TestButton(this.option, {this.onStartTest, super.key});

  @override
  State<TestButton> createState() => _TestButtonState();
}

class _TestButtonState extends State<TestButton> {
  late String title;
  List<LevelModel> allSituations = [];
  LevelModel? situation;
  int optionId = 0;

  @override
  void initState() {
    super.initState();
    title = widget.option.title;
    allSituations = widget.option.value;
    if (allSituations.isNotEmpty) {
      situation = widget.option.levelSelected ?? allSituations.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: const TextScaler.linear(.95),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Tooltip(
                    message: widget.option.comment ?? '',
                    triggerMode: TooltipTriggerMode.tap,
                    child: const SizedBox(
                      width: 20,
                      child: Icon(
                        FontAwesomeIcons.circleQuestion,
                        size: 16,
                        color: ColorsPallete.blue80,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            allSituations.length <= 1
                ? Container()
                : Container(
                    height: 40, // si possible
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<LevelModel>(
                        value: situation ?? allSituations.first,
                        icon: const Padding(
                          padding: EdgeInsets.only(right: 16.0),
                          child: Icon(Icons.keyboard_arrow_down_rounded),
                        ),
                        iconSize: 24,
                        style: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
                        borderRadius: const BorderRadius.all(Radius.circular(16)),
                        onChanged: (LevelModel? value) {
                          setState(() {
                            situation = value!;
                            optionId = allSituations.indexOf(value);
                            widget.option.levelSelected = value;
                          });
                        },
                        isExpanded: true,
                        items: allSituations.map<DropdownMenuItem<LevelModel>>((LevelModel value) {
                          return DropdownMenuItem<LevelModel>(
                            value: value,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 16.0),
                              child: Container(alignment: Alignment.centerLeft, child: Text(value.name)),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
            const Gap(9),
            CustomButton(
                backgroundColor: ColorsPallete.green60,
                text: Text(
                  word.start.toUpperCase(),
                  style: Theme.of(context)
                      .textTheme
                      .displayLarge!
                      .copyWith(backgroundColor: Colors.transparent, color: Colors.white, fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  if (situation != null) {
                    widget.onStartTest!(situation!, optionId);
                  } else if (allSituations.length == 1) {
                    situation = allSituations.first;
                    optionId = allSituations.indexOf(situation!);
                    widget.option.levelSelected = situation;
                    widget.onStartTest!(situation!, optionId);
                  } else {
                    widget.onStartTest!;
                  }
                }),
            const Gap(17)
          ],
        ),
      ),
    );
  }
}
