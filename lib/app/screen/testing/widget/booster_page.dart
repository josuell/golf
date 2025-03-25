import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_home_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/models/testing/practice/detail_recommendation.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/speed_training_model.dart';
import 'package:inside_golf_mobile/app/screen/training/program/program_details_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/speed_training/sub_theme_screen.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/common.dart';
import '../../../features/testing/provider/testing_provider.dart';
import '../../../models/testing/practice/boost.dart';
import '../../../models/testing/practice/boost_model.dart';
import '../../../widgets/button/custom_button.dart';
import '../../user/profil/tabs/subscription/subscription_screen.dart';

class BoosterPage extends StatefulWidget {
  final String suggestionMessage;
  final BoostModel? recommendations;
  final bool isSubscription;
  final bool isOnlyPop;
  final String recommendationMessage;
  final String textButton;
  final String goPopUntil;
  final BetterPlayerController? previousController;

  const BoosterPage({
    required this.recommendationMessage,
    required this.recommendations,
    required this.suggestionMessage,
    required this.isSubscription,
    required this.goPopUntil,
    super.key,
    this.isOnlyPop = false,
    required this.textButton,
    this.previousController,
  });

  @override
  State<BoosterPage> createState() => _BoosterPageState();
}

class _BoosterPageState extends State<BoosterPage> {
  late BoostModel boost;

  @override
  void initState() {
    super.initState();
    boost = widget.recommendations!;
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer<TestingProvider>(builder: (context, testingProvider, _) {
      return Column(
        children: [
          if (widget.isSubscription)
            _buildBoost(boost.recommendation, boost.subscription, true, word)
          else
            _buildBoost(boost.recommendation, boost.boost, false, word),
          const Gap(16),
          CustomButton(
              backgroundColor: ColorsPallete.green60,
              borderColor: Colors.transparent,
              text: Text(
                widget.textButton.toUpperCase(),
                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
              onPressed: () async {
                TestingHomeProvider provider = Provider.of<TestingHomeProvider>(context, listen: false);
                await provider.getTestingHomeData(context).then((value) {
                  provider.getAverageTestingPhysic();
                  if (widget.isOnlyPop) {
                    Navigator.of(context).pop();
                  } else {
                    for (var i = 0; i < 3; i++) {
                      Navigator.of(context).pop();
                    }
                  }
                });
              })
        ],
      );
    });
  }

  Row _buildBoost(DetailRecommendation? recommendation, Boost? boost, bool isSubscription, AppLocalizations word) {
    ProfilProvider provider = Provider.of<ProfilProvider>(context, listen: false);
    bool isSubscribed = provider.profil.isSubscribed;
    final bool shouldDisplayWidgets =
        (isSubscription && isSubscribed==false) || (!isSubscription);

    final bool hasData = recommendation != null && boost != null;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (recommendation != null)
          Expanded(
            child: InkWell(
              onTap: () async {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProgramDetailsScreen(
                      isFromTest: true,
                      subProgramTitle: recommendation.name ?? "",
                      subProgramUuid: recommendation.uuid,
                      previousController: widget.previousController,
                    ),
                  ),
                );
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Center(
                      child: Text(
                        padTextToTwoLines(widget.recommendationMessage),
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
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.network(
                          recommendation.imageUrl,
                          fit: BoxFit.cover,
                        ),
                      ))
                ],
              ),
            ),
          ),
        if (hasData && shouldDisplayWidgets)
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
        if (boost != null && shouldDisplayWidgets)
          Expanded(
            child: InkWell(
              onTap: () async {
                TestingHomeProvider provider = Provider.of<TestingHomeProvider>(context, listen: false);
                TestingProvider testprovider = Provider.of<TestingProvider>(context, listen: false);
                await provider.getTestingHomeData(context);
                testprovider.resetTestOptions();
                if (isSubscription) {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const SubscriptionScreen(
                        isFromPhysic: true,
                      ),
                    ),
                  );
                } else {
                  SpeedTrainingModel speedTraining = SpeedTrainingModel(
                    id: boost.id!,
                    uuid: boost.uuid!,
                    imageUrl: boost.imageUrl,
                    title: boost.title!,
                    isActive: boost.isActive!,
                  );
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => SubThemeScreen(
                        specificContext: context,
                        speedTraining: speedTraining,
                        isFromTest: true,
                        previousController: widget.previousController,
                      ),
                    ),
                  );
                }
              },
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Center(
                      child: Text(
                         padTextToTwoLines(widget.suggestionMessage),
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
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        boost.imageUrl,
                        fit: BoxFit.cover,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
      ],
    );
  }

  String padTextToTwoLines(String text) {
    // Estimate the number of characters per line (adjust as needed)
    const int charactersPerLine = 20; // You might need to adjust this based on your font and screen size

    // Calculate the number of lines the text currently occupies
    int currentLines = (text.length / charactersPerLine).ceil();

    // If the text already occupies two lines or more, no padding is needed
    if (currentLines >= 2) {
      return text;
    }

    // Calculate how many spaces are needed to fill the second line
    int spacesNeeded = charactersPerLine * (2 - currentLines);

    // Add spaces to the end of the text
    return text + " " * spacesNeeded;
  }
  
}
