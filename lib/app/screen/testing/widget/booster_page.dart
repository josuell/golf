import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_home_provider.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training/speed_training_model.dart';
import 'package:inside_golf_mobile/app/screen/training/program/program_details_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/speed_training/sub_theme_screen.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/common.dart';
import '../../../features/testing/provider/testing_provider.dart';
import '../../../models/testing/practice/boost_model.dart';
import '../../../widgets/button/custom_button.dart';

class BoosterPage extends StatefulWidget {
  final String suggestionMessage;
  final BoostModel? recommendations;

  const BoosterPage(
      {required this.recommendations, required this.suggestionMessage, super.key});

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (boost.recommendation != null)
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (_) => ProgramDetailsScreen(
                              isFromTest: true,
                              subProgramTitle: boost.recommendation!.specifications!,
                              subProgramID: boost.recommendation!.id!,
                              subProgramUuid: boost.recommendation!.uuid)));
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
                              child: Image.network(
                                boost.recommendation!.imageUrl,
                                fit: BoxFit.fill,
                              ),
                            ))
                      ],
                    ),
                  ),
                ),
              if (boost.recommendation != null && boost.boost!=null)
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
              if (boost.boost != null)Expanded(
                child: InkWell(
                  onTap: () {
                    SpeedTrainingModel speedTraining = SpeedTrainingModel(
                        id: boost.boost!.id,
                        uuid: boost.boost!.uuid,
                        imageUrl: boost.boost!.imageUrl,
                        title: boost.boost!.title,
                        isActive: boost.boost!.isActive);
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => SubThemeScreen(
                              speedTraining: speedTraining,
                              isFromTest: true,
                            )));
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
                        child: Image.network(
                          boost.boost!.imageUrl,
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
                TestingHomeProvider provider =
                    Provider.of<TestingHomeProvider>(context, listen: false);
                await provider.getTestingHomeData(context).then((value) {
                  testingProvider.resetTestOptions();
                  Navigator.of(context).popUntil((route) => route.isFirst);
                });
              })
        ],
      );
    });
  }
}
