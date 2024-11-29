import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/models/testing/boost_model.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_model.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/speed_training_model.dart';
import 'package:inside_golf_mobile/app/screen/training/program/sub_program_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/speed_training/sub_theme_screen.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/common.dart';
import '../../../features/testing/provider/testing_provider.dart';
import '../../../widgets/button/custom_button.dart';
import '../practice/starting_test_practice_screen.dart';

class BoosterPage extends StatefulWidget {
  final String nameTest;
  final BoostModel? recommandations;

  const BoosterPage(
      {required this.recommandations, required this.nameTest, super.key});

  @override
  State<BoosterPage> createState() => _BoosterPageState();
}

class _BoosterPageState extends State<BoosterPage> {
  late BoostModel recommandations;

  @override
  void initState() {
    super.initState();
    recommandations = widget.recommandations!;
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer<TestingProvider>(builder: (context, testingProvider, _) {
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    recommandations.recommendation.uuid;
                    ProgramModel program = ProgramModel(
                        id: recommandations.recommendation.id,
                        name: recommandations.recommendation.name,
                        imageUrl: recommandations.recommendation.imageUrl,
                        specifications: recommandations.recommendation
                            .specifications,
                        uuid: recommandations.recommendation.uuid);
                    pushWithNavBar(context, MaterialPageRoute(
                        builder: (_) => SubProgramScreen(program: program)));
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Center(
                          child: Text(
                            '${word.recommendation} ',
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            softWrap: true,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                wordSpacing: 2.0,
                                color: ColorsPallete.blue80,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      Container(
                          height: 94,
                          width: 300,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.network(recommandations.recommendation
                                .imageUrl,fit: BoxFit.fill,),
                          )
                      )
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Container(
                      width: 1,
                      height: 60,
                      color: ColorsPallete.blue80,
                    ),
                    Center(
                        child: Text(word.where,
                            style: const TextStyle(
                                color: ColorsPallete.blue80,
                                fontWeight: FontWeight.bold))),
                    Container(
                      width: 1,
                      height: 60,
                      color: ColorsPallete.blue80,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () {
                    recommandations.boost.uuid;
                    SpeedTrainingModel speedTraining = SpeedTrainingModel(
                        id: recommandations.boost.id,
                        uuid: recommandations.boost.uuid,
                        imageUrl: recommandations.boost.imageUrl,
                        title: recommandations.boost.title,
                        isActive: recommandations.boost.isActive);
                    pushWithNavBar(context, MaterialPageRoute(
                        builder: (_) =>
                            SubThemeScreen(speedTraining: speedTraining)));
                  },
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Center(
                          child: Text(
                            "${word.booster} ${widget.nameTest}",
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            softWrap: true,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                wordSpacing: 2.0,
                                color: ColorsPallete.blue80,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      Container(
                          height: 94,
                          width: double.maxFinite,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey),
                          ),
                          child: Image.network(recommandations.boost.imageUrl))
                    ],
                  ),
                ),
              ),
            ],
          ),
          const Gap(16),
          CustomButton(
              backgroundColor: ColorsPallete.green80,
              borderColor: Colors.transparent,
              text: Text(
                word.endingTest.toUpperCase(),
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.white),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            StartingTestPracticeScreen(
                                testingProvider.executedTest!)));
              })
        ],
      );
    });
  }
}
