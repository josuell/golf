
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/index_estime.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/putting_score.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../models/test/Test.dart';
import '../../../models/test/putting_point.dart';
import '../../../models/test/score.dart';
import '../../../widgets/button/custom_button.dart';
import '../../../widgets/dropdown/label_with_dropdown.dart';
import '../../../widgets/progress/custom_circular_progress.dart';

class MyScore extends StatefulWidget {
  final Test test;

  const MyScore(this.test, {super.key});

  @override
  State<MyScore> createState() => _MyScoreState();
}

class _MyScoreState extends State<MyScore> {
  late Test test;

  @override
  void initState() {
    super.initState();
    test = widget.test;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Container(
              color: ColorsPallete.blue80,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Types de situations",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    const Gap(8),
                    LabelWithDropdown(
                      direction: Axis.horizontal,
                      dropdownList: test.situationType!,
                      onChange: (int index, int labelIndex) {},
                      notAlignmentCenter: true,
                    ),
                    const Gap(32),
                    Card(
                      color: ColorsPallete.blue,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Expanded(
                              child: IndexEstime(),
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  Container(
                                    width: 1,
                                    height: 100,
                                    color: ColorsPallete.blue80,
                                  ),
                                ],
                              ),
                            ),
                            const Expanded(
                              child: CustomCircularProgress(
                                radius: 40,
                                lineWidth: 10,
                                textPadding: EdgeInsets.all(0.0),
                                labelValue: "31",
                                labelIndicator: "",
                                backgroundColor: ColorsPallete.blue10,
                                title: "Total de points",
                                titleStyle: TextStyle(
                                    color: ColorsPallete.blue80,
                                    fontWeight: FontWeight.bold),
                                color: ColorsPallete.green60,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    const Gap(32),
                    PuttingScore([
                      Score("30m", [
                        PuttingPoint(point: 0),
                        PuttingPoint(point: 1),
                        PuttingPoint(point: 2),
                        PuttingPoint(point: 4),
                      ]),
                      Score("35m", [
                        PuttingPoint(point: 0),
                        PuttingPoint(point: 1),
                        PuttingPoint(point: 2),
                        PuttingPoint(point: 4),
                      ]),
                      Score("40m", [
                        PuttingPoint(point: 0),
                        PuttingPoint(point: 1),
                        PuttingPoint(point: 2),
                        PuttingPoint(point: 4),
                      ]),
                      Score("45m", [
                        PuttingPoint(point: 0),
                        PuttingPoint(point: 1),
                        PuttingPoint(point: 2),
                        PuttingPoint(point: 4),
                      ]),
                      Score("50m", [
                        PuttingPoint(point: 0),
                        PuttingPoint(point: 1),
                        PuttingPoint(point: 2),
                        PuttingPoint(point: 4),
                      ]),
                      Score("55m", [
                        PuttingPoint(point: 0),
                        PuttingPoint(point: 1),
                        PuttingPoint(point: 2),
                        PuttingPoint(point: 4),
                      ]),
                      Score("60m", [
                        PuttingPoint(point: 0),
                        PuttingPoint(point: 1),
                        PuttingPoint(point: 2),
                        PuttingPoint(point: 4),
                      ]),
                      Score("70m", [
                        PuttingPoint(point: 0),
                        PuttingPoint(point: 1),
                        PuttingPoint(point: 2),
                        PuttingPoint(point: 4),
                      ]),
                      Score("75m", [
                        PuttingPoint(point: 0),
                        PuttingPoint(point: 1),
                        PuttingPoint(point: 2),
                        PuttingPoint(point: 4),
                      ]),
                    ]),
                    const Gap(32),
                    CustomButton(
                      borderColor: Colors.transparent,
                        backgroundColor: ColorsPallete.green80,
                        text: Text(
                          "Valider mes scores".toUpperCase(),
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        onPressed:(){

                        })
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
