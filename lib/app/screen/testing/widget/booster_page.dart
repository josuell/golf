import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_home_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/speed_training_model.dart';
import 'package:inside_golf_mobile/app/screen/training/program/program_details_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/program/programs_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/speed_training/sub_theme_screen.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/common.dart';
import '../../../features/testing/provider/testing_provider.dart';
import '../../../models/testing/practice/boost_model.dart';
import '../../../widgets/button/custom_button.dart';

class BoosterPage extends StatefulWidget {
  final String suggestionMessage;
  final BoostModel? recommendations;

  const BoosterPage({required this.recommendations, required this.suggestionMessage, super.key});

  @override
  State<BoosterPage> createState() => _BoosterPageState();
}

class _BoosterPageState extends State<BoosterPage> {
  late BoostModel recommendations;

  @override
  void initState() {
    super.initState();
    recommendations = widget.recommendations!;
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
                  onTap: () async {
                    pushWithNavBar(
                        context,
                        MaterialPageRoute(
                            builder: (_) => ProgramDetailsScreen(
                                subProgramTitle: recommendations.recommendation.specifications, subProgramID: recommendations.recommendation.id, subProgramUuid: recommendations.recommendation.uuid)));
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Center(
                          child: Text(
                            word.recommendation,
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            softWrap: true,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(wordSpacing: 2.0, color: ColorsPallete.blue80, fontWeight: FontWeight.bold),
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
                            child: Image.network(
                              recommendations.recommendation.imageUrl,
                              fit: BoxFit.fill,
                            ),
                          ))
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
                    Center(child: Text(word.where, style: const TextStyle(color: ColorsPallete.blue80, fontWeight: FontWeight.bold))),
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
                    SpeedTrainingModel speedTraining = SpeedTrainingModel(
                        id: recommendations.boost.id,
                        uuid: recommendations.boost.uuid,
                        imageUrl: recommendations.boost.imageUrl,
                        title: recommendations.boost.title,
                        isActive: recommendations.boost.isActive);
                    pushWithNavBar(context, MaterialPageRoute(builder: (_) => SubThemeScreen(speedTraining: speedTraining)));
                  },
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Center(
                          child: Text(
                            " ${widget.suggestionMessage}",
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            softWrap: true,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(wordSpacing: 2.0, color: ColorsPallete.blue80, fontWeight: FontWeight.bold),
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
                        child: Image.network(
                          recommendations.boost.imageUrl,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
          const Gap(16),
          CustomButton(
              backgroundColor: ColorsPallete.green60,
              borderColor: Colors.transparent,
              text: Text(
                word.endingTest.toUpperCase(),
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              onPressed: () async {
                TestingHomeProvider provider = Provider.of<TestingHomeProvider>(context, listen: false);
                await provider.getTestingHomeData(context).then((value) {
                  testingProvider.resetTestOptions();
                  Navigator.pop(context);
                });
              })
        ],
      );
    });
  }
}
