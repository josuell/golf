import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/common.dart';
import '../../../features/testing/provider/testing_provider.dart';
import '../../../models/testing/recommendation-model.dart';
import '../../../widgets/button/custom_button.dart';
import '../practice/starting_test_practice_screen.dart';

class BoosterPage extends StatefulWidget {
  final List<RecommendationModel> recommandations;

  const BoosterPage({required this.recommandations, super.key});

  @override
  State<BoosterPage> createState() => _BoosterPageState();
}

class _BoosterPageState extends State<BoosterPage> {
  List<RecommendationModel> recommandations = [];

  @override
  void initState() {
    super.initState();
    recommandations = widget.recommandations;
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
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Image.network(recommandations.length > 1
                            ? recommandations[1].imageUrl
                            : ""))
                  ],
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
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Center(
                        child: Text(
                          "${word.booster} ${recommandations.length > 1 ? recommandations[0].name : ""}",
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
                        child: Image.network(testingProvider.imageUrl!))
                  ],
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
                pushWithoutNavBar(
                    context,
                    MaterialPageRoute(
                        builder: (_) => StartingTestPracticeScreen(
                            testingProvider.executedTest!)));
              })
        ],
      );
    });
  }
}
