import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/bilan_physic_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/constant/physic_test_const.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widgets/slider/slider_progression.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';
import '../../../widgets/progress/custom_circular_progress.dart';

class TestingPhysicScreen extends StatefulWidget {
  final bool isFirstStep;
  final bool isLastStep;

  const TestingPhysicScreen(this.isFirstStep, this.isLastStep, {super.key});

  @override
  State<TestingPhysicScreen> createState() => _TestingPhysicScreenState();
}

class _TestingPhysicScreenState extends State<TestingPhysicScreen> {
  bool isMultipleDropdwon = false;
  BetterPlayerController? _betterPlayerController;
  @override
  void initState() {
    super.initState();
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      '',
      videoFormat: BetterPlayerVideoFormat.hls,
    );
    _betterPlayerController = BetterPlayerController(
      const BetterPlayerConfiguration(
        autoPlay: true,
        showPlaceholderUntilPlay: true,
        autoDispose: false,
        autoDetectFullscreenDeviceOrientation: true,
        autoDetectFullscreenAspectRatio: true,
        deviceOrientationsAfterFullScreen: [
          DeviceOrientation.portraitUp,
          DeviceOrientation.portraitDown,
        ],
        deviceOrientationsOnFullScreen: [
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ],
      ),
      betterPlayerDataSource: betterPlayerDataSource,
    );
  }

  @override
  void dispose() {
    _betterPlayerController!.pause();
    _betterPlayerController!.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    var word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    double availableWidth = MediaQuery.of(context).size.width * 0.4;
    double itemSize = availableWidth / 2.5;
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 13),
            child: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: const CustomAppBar(
                title: "Test équilibre ",
              ),
            ),
          ),
          SafeArea(
            bottom: false,
            child: CustomBetterPlayer(
              controller: _betterPlayerController!,
            ),
          ),

          Container(
            color: ColorsPallete.blue80,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(
                    "Les yeux fermés sur 1 pieds",
                    style: textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 20),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("0%",
                            style: textTheme.labelSmall!
                                .copyWith(color: Colors.white)),
                        const Expanded(child: SliderProgression(60,['','',''])),
                        Text("100%",
                            style: textTheme.labelSmall!
                                .copyWith(color: Colors.white)),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 48,
                          child: LabelWithDropdown(
                              dropdownList: PhysicTest.equilibres,
                              onChange: (var index, var returns) {}),
                        ),
                      ),
                      Visibility(
                          visible: isMultipleDropdwon, child: const Gap(16)),
                      Visibility(
                        visible: isMultipleDropdwon,
                        child: Expanded(
                          child: SizedBox(
                            height: 48,
                            child: LabelWithDropdown(
                                dropdownList: PhysicTest.equilibres,
                                onChange: (var index, var returns) {}),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Center(
                    child: Column(
                      children: [
                        const Gap(16.3),
                        CustomCircularProgress(
                          radius: itemSize,
                          lineWidth: 16,
                          textPadding:
                              const EdgeInsets.only(top: 16.0, bottom: 16.3),
                          labelValue: "60",
                          labelIndicator: "%",
                          labelIndicatorStyle: Theme.of(context)
                              .textTheme
                              .labelSmall!
                              .copyWith(color: Colors.white, fontSize: 12.8),
                          backgroundColor: ColorsPallete.blue,
                          labelValueStyle: Theme.of(context)
                              .textTheme
                              .titleLarge!
                              .copyWith(color: Colors.white, fontSize: 36),
                          title: "Votre résultat",
                          alignmentText: true,
                          isAlignedHorizontally: true,
                          titleStyle: Theme.of(context)
                              .textTheme
                              .displayLarge!
                              .copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                          color: ColorsPallete.purple60,
                        ),
                      ],
                    ),
                  ),
                  const Gap(8),
                ],
              ),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.symmetric(vertical: 25.64, horizontal: 16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Visibility(
                    visible: !widget.isFirstStep,
                    child: Expanded(
                        child: CustomButton(
                      borderColor: ColorsPallete.blue80,
                      text: Text(word.previous.toUpperCase(),
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge!
                              .copyWith(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                      onPressed: () {},
                    ))),
                Visibility(
                    visible: (!widget.isFirstStep), child: const Gap(24)),
                Visibility(
                  visible: !widget.isLastStep,child: Expanded(
                      child: CustomTextButton(
                    backgroundColor: ColorsPallete.green60,
                    text: ( word.next).toUpperCase(),
                    onPressed: () {},
                  )),
                ),
                Visibility(
                  visible: widget.isLastStep,
                  child: Expanded(
                      child: CustomTextButton(
                    backgroundColor: ColorsPallete.green60,
                    text: (word.validate).toUpperCase(),
                    onPressed: () {
                      pushScreen(context, screen: const BilanPhysicScreen(title: "Bilan",totalHcpLevel: ['','',''],isVitesse: false,));
                    },
                  )),
                )
              ],
            ),
          )
        ],
      )),
    );
  }
}
