import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/physic_constants.dart';
import 'package:inside_golf_mobile/app/models/testing/practice/boost_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/speed_balance_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/booster_page.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/evaluated_physic.dart';
import 'package:inside_golf_mobile/app/widgets/slider/slider_progression.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../../utils/common.dart';
import '../../../models/testing/physic/physic_report.dart';
import '../../../models/testing/physic/pro_tips.dart';
import '../../../models/testing/physic/test_step.dart';
import '../../../widgets/avatar/network_circle_avatar.dart';
import '../../../widgets/bar/custom_app_bar.dart';

class PhysicReportScreen extends StatefulWidget {
  final String title;
  final List<String> totalHcpLevel;
  final bool isSpeed;
  final PhysicReport? physicReport;
  final BetterPlayerController? previousController;

  const PhysicReportScreen({
    required this.physicReport,
    required this.title,
    required this.totalHcpLevel,
    required this.isSpeed,
    super.key,
    this.previousController,
  });

  @override
  State<PhysicReportScreen> createState() => _PhysicReportScreenState();
}

class _PhysicReportScreenState extends State<PhysicReportScreen> {
  List<String> totalHcp = [];
  BetterPlayerController? _previousController;
  PhysicReport? physicReport;
  BoostModel? boostModel;
  late ProTips proTips;
  double average = 0;
  bool showAllText = false;

  @override
  void initState() {
    super.initState();
    totalHcp = widget.totalHcpLevel;
    physicReport = widget.physicReport;
    proTips = physicReport!.proTips;
    average = physicReport!.reportAverage;
    boostModel = BoostModel(recommendation: physicReport!.recommendation, subscription: physicReport!.subscription);

    _previousController = widget.previousController;
    if (_previousController != null) {
      _previousController!.addEventsListener(_previousControllerListener);
    }
  }

  void _previousControllerListener(BetterPlayerEvent event) {
    if ((event.betterPlayerEventType == BetterPlayerEventType.play) ||
        (event.betterPlayerEventType == BetterPlayerEventType.bufferingUpdate) ||
        (event.betterPlayerEventType == BetterPlayerEventType.progress)) {
      _previousController!.pause();
    }
  }

  @override
  void dispose() {
    if (_previousController != null) {
      _previousController!.removeEventsListener(_previousControllerListener);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: SafeArea(
            child: SingleChildScrollView(
          child: Column(
            children: [
              _buildAppBar(context),
              const Gap(24),
              Container(
                color: ColorsPallete.blue80,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            showAllText = !showAllText;
                          });
                        },
                        child: Stack(
                          children: [
                            Card(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ListTile(
                                  title: Text(
                                    word.proAdvice,
                                    style: textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  subtitle: Text(
                                    proTips.tips,
                                    style: textTheme.displaySmall!,
                                    maxLines: showAllText ? 1 : null,
                                    overflow: showAllText ? TextOverflow.ellipsis : TextOverflow.visible,
                                  ),
                                  leading: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [_profileImage(proTips.imageUrl), Text(proTips.name)],
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 10,
                              right: 10,
                              child: Icon(
                                (showAllText) ? Icons.keyboard_arrow_down_rounded : Icons.keyboard_arrow_up,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Gap(32),
                      _buildSliderProgression(textTheme),
                      const Gap(16),
                      (widget.isSpeed) ? SpeedBalanceScreen(physicReport!) : buildReportList()
                    ],
                  ),
                ),
              ),
              Visibility(
                visible: boostModel != null,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: BoosterPage(
                    textButton: word.ending,
                    goPopUntil: PhysicConstants.startPhysicTesting,
                    recommendationMessage: word.physicRecommendation,
                    suggestionMessage: word.subscriptionApp,
                    recommendations: boostModel,
                    isSubscription: true,
                  ),
                ),
              ),
            ],
          ),
        )),
      ),
    );
  }

  Row _buildSliderProgression(TextTheme textTheme) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        percentageText(textTheme, "0%"),
        const Gap(4),
        // if (average > -1)
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: SliderProgression(
              maProgression: average,
              totalHcpLevel: totalHcp,
              isSpeed: widget.isSpeed,
            ),
          ),
        ),
        percentageText(textTheme, "100%")
      ],
    );
  }

  Widget percentageText(TextTheme textTheme, String percentage) {
    if (widget.isSpeed) {
      return const SizedBox.shrink();
    } else {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Text(
          percentage,
          style: textTheme.labelSmall!.copyWith(color: Colors.white),
        ),
      );
    }
  }

  SizedBox _buildAppBar(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: CustomAppBar(
        title: widget.title,
      ),
    );
  }

  NetworkCircleAvatar _profileImage(String imageUrl) {
    return NetworkCircleAvatar(
      size: 37,
      borderColor: ColorsPallete.blue80,
      imageUrl: imageUrl,
    );
  }

  ListView buildReportList() {
    List<TestStep> testSteps = physicReport!.casesResult!;
    return ListView.builder(
      itemCount: testSteps.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: EvaluatedPhysic(
            test: testSteps[index],
          ),
        );
      },
    );
  }
}
