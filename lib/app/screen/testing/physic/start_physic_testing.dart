import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/physic_constants.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/physic_testing_provider.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/physic_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/speed_test.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/testing_physic_screen.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/dialog_utils.dart';
import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/dialog/message_dialog.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';

import '../../../widgets/loader/loader.dart';

class StartPhysicTesting extends StatefulWidget {
  final PhysicModel test;

  const StartPhysicTesting({required this.test, super.key});

  @override
  State<StartPhysicTesting> createState() => _StartPhysicTestingState();
}

class _StartPhysicTestingState extends State<StartPhysicTesting> {
  late BetterPlayerController _betterPlayerController;
  late PhysicModel physicTests;

  @override
  void initState() {
    super.initState();
    physicTests = widget.test;
    initVideo(physicTests.video.videoUrl);
  }

  void initVideo(String url) {
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      url,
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
    _betterPlayerController.pause();
    _betterPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
      body: Consumer<PhysicTestingProvider>(
        builder: (BuildContext context, PhysicTestingProvider provider, Widget? child) {
          SchedulerBinding.instance.addPostFrameCallback(
                  (timeStamp) {
                if (provider.hasError) {
                  DialogUtils.showMessageDialog(
                    context,
                    text: word.taskUnresolved,
                    dialogType: DialogType.error,
                    primaryButtonText: word.unexpectedError,
                    autoCloseOnPrimaryButtonClicked: true,
                  );
                }
              },
            );
            return (provider.isLoading)
                ? const Center(child: Loader())
                : SafeArea(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: CustomAppBar(
                              title: word.chooseTest,
                            ),
                          ),
                          const Gap(13),
                          SafeArea(
                            bottom: false,
                            child: CustomBetterPlayer(
                              controller: _betterPlayerController,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 8.0, bottom: 16),
                                  child: Text(
                                    physicTests.description ?? "",
                                    style: Theme.of(context)
                                        .textTheme
                                        .displayLarge!
                                        .copyWith(fontWeight: FontWeight.bold),
                                  ),
                                ),
                                screenListTestPhysic(provider),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  );
          },

      ),
    );
  }

  Widget screenListTestPhysic(PhysicTestingProvider provider) {
    bool hasOddCount = physicTests.sectors.length % 2 != 0;
    final lastItem = hasOddCount ? physicTests.sectors.last : null;
    final gridItems = hasOddCount
        ? physicTests.sectors.sublist(0, physicTests.sectors.length - 1)
        : physicTests.sectors;

    return Column(
      children: [
        GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            mainAxisExtent: 130, // Hauteur des éléments
          ),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: gridItems.length,
          itemBuilder: (BuildContext context, int index) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: ColorsPallete.blue80),
              ),
              child: InkWell(
                onTap: () {
                  redirectToTestingPhysic(provider, index);
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 75,
                      width: 75,
                      child: Image.network(gridItems[index].imageUrl),
                    ),
                    const Gap(8),
                    Center(
                      child: Text(
                        gridItems[index].title,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          wordSpacing: 2.0,
                          color: ColorsPallete.blue80,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Gap(10),
                  ],
                ),
              ),
            );
          },
        ),
        if (hasOddCount)
          Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: Container(
              width: double.infinity,
              height: 130,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: ColorsPallete.blue80),
              ),
              child: InkWell(
                onTap: () {
                  redirectToTestingPhysic(provider, PhysicConstants.coordinationId);
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 75,
                      width: 75,
                      child: Image.network(lastItem!.imageUrl),
                    ),
                    const Gap(8),
                    Center(
                      child: Text(
                        lastItem.title,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          wordSpacing: 2.0,
                          color: ColorsPallete.blue80,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Gap(10),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  void redirectToTestingPhysic(PhysicTestingProvider provider, int index) {
    // Pause the video before navigation
    _betterPlayerController.pause();

    // Navigate to the corresponding screen
    if (index == PhysicConstants.speedId) {
      provider.getSpeedData().then((onValue) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SpeedTest()),
        );
      });
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => TestingPhysicScreen(index)),
      );
    }
  }
}
