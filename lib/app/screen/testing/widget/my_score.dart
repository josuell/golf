import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/index_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/putting_score.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/situation_screen.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../models/testing/putting_point_model.dart';
import '../../../models/testing/score_model.dart';
import '../../../models/testing/situation_model.dart';
import '../../../widgets/button/custom_button.dart';

class MyScore extends StatefulWidget {
  final SituationModel test;

  const MyScore(this.test, {super.key});

  @override
  State<MyScore> createState() => _MyScoreState();
}

class _MyScoreState extends State<MyScore> {
  late SituationModel test;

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
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SituationScreen(test.situationType!),
                    const Gap(32),
                    const IndexScreen(),
                    buildScore(test.nbTour ?? 1),
                    const Gap(32),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> buildPuttingScores(int count) {
    List<Widget> puttingScores = [];

    for (int i = 0; i < count; i++) {
      int distance = 30 + (i * 5);
      puttingScores.add(Padding(
        padding: const EdgeInsets.only(bottom: 32.0),
        child: PuttingScore([
          ScoreModel("${distance}m", [
            PuttingPointModel(point: 0),
            PuttingPointModel(point: 1),
            PuttingPointModel(point: 2),
            PuttingPointModel(point: 4),
          ]),
        ]),
      ));
    }

    return puttingScores;
  }

  List<ScoreModel> generateScoreModels(List<int> distances) {
    return distances.map((distance) {
      return ScoreModel("$distance", [
        PuttingPointModel(point: 0),
        PuttingPointModel(point: 1),
        PuttingPointModel(point: 2),
        PuttingPointModel(point: 4),
      ]);
    }).toList();
  }

  Widget buildScore(int countTour) {
    return Flexible(
        child: Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(countTour, (index) {
        return Flexible(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: generateScoreModels(test.distance!)
                      .sublist(0, 4)
                      .map((score) => PuttingScore([score]))
                      .toList(),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: generateScoreModels(test.distance!)
                      .sublist(4, 8)
                      .map((score) => PuttingScore([score]))
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          CustomButton(
              borderColor: Colors.transparent,
              backgroundColor: ColorsPallete.green80,
              text: Text(
                "Valider mes scores".toUpperCase(),
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.white),
              ),
              onPressed: () {}),
        ]));
      }),
    ));
  }
}
