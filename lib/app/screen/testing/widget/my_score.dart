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
                    buildScore(test.nbTour ?? 1, test.distance!),
                    const Gap(24),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  List<ScoreModel> generateScoreModels(List<int> distances) {
    return distances.map((distance) {
      return ScoreModel("$distance m", [
        PuttingPointModel(point: 0),
        PuttingPointModel(point: 1),
        PuttingPointModel(point: 2),
        PuttingPointModel(point: 4),
      ]);
    }).toList();
  }

  Widget buildScore(int countTour, List<int> distances) {
    return Flexible(
        child: Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(countTour, (index) {
        return Flexible(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Gap(32),
          Visibility(
              visible: countTour > 1,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Tour ${index + 1}",
                      style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    const Gap(15),
                  ],
                ),
              )),
          PuttingScore(generateScoreModels(distances)),
          const Gap(32),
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
