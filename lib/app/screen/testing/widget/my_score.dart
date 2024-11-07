
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/models/testing/test_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/index_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/putting_score.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../models/testing/putting_point_model.dart';
import '../../../models/testing/score_model.dart';
import '../../../widgets/button/custom_button.dart';
import '../../../widgets/dropdown/label_with_dropdown.dart';

class MyScore extends StatefulWidget {
  final TestModel test;

  const MyScore(this.test, {super.key});

  @override
  State<MyScore> createState() => _MyScoreState();
}

class _MyScoreState extends State<MyScore> {
  late TestModel test;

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
                    IndexScreen(),
                    const Gap(32),
                    PuttingScore([
                      ScoreModel("30m", [
                        PuttingPointModel(point: 0),
                        PuttingPointModel(point: 1),
                        PuttingPointModel(point: 2),
                        PuttingPointModel(point: 4),
                      ]),
                      ScoreModel("35m", [
                        PuttingPointModel(point: 0),
                        PuttingPointModel(point: 1),
                        PuttingPointModel(point: 2),
                        PuttingPointModel(point: 4),
                      ]),
                      ScoreModel("40m", [
                        PuttingPointModel(point: 0),
                        PuttingPointModel(point: 1),
                        PuttingPointModel(point: 2),
                        PuttingPointModel(point: 4),
                      ]),
                      ScoreModel("45m", [
                        PuttingPointModel(point: 0),
                        PuttingPointModel(point: 1),
                        PuttingPointModel(point: 2),
                        PuttingPointModel(point: 4),
                      ]),
                      ScoreModel("50m", [
                        PuttingPointModel(point: 0),
                        PuttingPointModel(point: 1),
                        PuttingPointModel(point: 2),
                        PuttingPointModel(point: 4),
                      ]),
                      ScoreModel("55m", [
                        PuttingPointModel(point: 0),
                        PuttingPointModel(point: 1),
                        PuttingPointModel(point: 2),
                        PuttingPointModel(point: 4),
                      ]),
                      ScoreModel("60m", [
                        PuttingPointModel(point: 0),
                        PuttingPointModel(point: 1),
                        PuttingPointModel(point: 2),
                        PuttingPointModel(point: 4),
                      ]),
                      ScoreModel("70m", [
                        PuttingPointModel(point: 0),
                        PuttingPointModel(point: 1),
                        PuttingPointModel(point: 2),
                        PuttingPointModel(point: 4),
                      ]),
                      ScoreModel("75m", [
                        PuttingPointModel(point: 0),
                        PuttingPointModel(point: 1),
                        PuttingPointModel(point: 2),
                        PuttingPointModel(point: 4),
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
