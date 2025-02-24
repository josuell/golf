import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/physic_constants.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/physic_testing_provider.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/speed_test_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/testing_physic_screen.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/dialog_utils.dart';
import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/dialog/message_dialog.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';

import '../../../widgets/loader/loader.dart';

class StartPhysicTesting extends StatefulWidget {
  final BetterPlayerController? previousController;
  const StartPhysicTesting({
    super.key,
    this.previousController,
  });

  @override
  State<StartPhysicTesting> createState() => _StartPhysicTestingState();
}

class _StartPhysicTestingState extends State<StartPhysicTesting> {
  late BetterPlayerController _betterPlayerController;
  BetterPlayerController? _previousController;
  final ScrollController _scrollController = ScrollController();
  bool isInitialized = false;
  bool forcePlay = false;
  final GlobalKey<State<StatefulWidget>> _betterPlayerKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    var provider = Provider.of<PhysicTestingProvider>(context, listen: false);
    if (widget.previousController != null) {
      _previousController = widget.previousController;
    }
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await provider.getSkillList();
      initVideo(provider.tests.video.videoUrl);
    });
  }

  void initVideo(String url) {
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      url,
      videoFormat: BetterPlayerVideoFormat.hls,
    );
    _betterPlayerController = BetterPlayerController(
      const BetterPlayerConfiguration(
        autoPlay: false,
        showPlaceholderUntilPlay: true,
        autoDispose: false,
        allowedScreenSleep: false,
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
    setState(() {
      isInitialized = true;
    });
    _betterPlayerController.addEventsListener(_betterPlayerControllerListener);
    if (_previousController != null) {
      _previousController!.addEventsListener(_previousControllerListener);
    }
  }

  void _previousControllerListener(BetterPlayerEvent event) {
    if (event.betterPlayerEventType == BetterPlayerEventType.initialized) {
      _previousController!.pause();
    }
  }

  void _betterPlayerControllerListener(BetterPlayerEvent event) {
    if ((event.betterPlayerEventType == BetterPlayerEventType.initialized) && !forcePlay) {
      _betterPlayerController.play();
      setState(() {
        forcePlay = true;
      });
    }
  }

  @override
  void dispose() {
    _betterPlayerController.removeEventsListener(_betterPlayerControllerListener);
    if (_previousController != null) {
      _previousController!.removeEventsListener(_previousControllerListener);
    }
    _betterPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: const TextScaler.linear(.95),
        ),
        child: Scaffold(
          body: Consumer<PhysicTestingProvider>(
            builder: (context, provider, _) {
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
              return !isInitialized
                  ? const Center(child: Loader())
                  : LoaderWrapper(
                      isLoading: provider.isLoading,
                      child: SafeArea(
                        child: ListView(
                          controller: _scrollController,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8.0),
                              child: CustomAppBar(
                                title: word.chooseTest,
                                autoPop: false,
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                              ),
                            ),
                            const Gap(13),
                            SafeArea(
                              bottom: false,
                              child: CustomBetterPlayer(
                                key: _betterPlayerKey,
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
                                      provider.tests.description ?? "",
                                      style: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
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
        ),
      ),
    );
  }

  Widget screenListTestPhysic(PhysicTestingProvider provider) {
    bool hasOddCount = provider.tests.sectors.length % 2 != 0;
    final lastItem = hasOddCount ? provider.tests.sectors.last : null;
    final gridItems = hasOddCount ? provider.tests.sectors.sublist(0, provider.tests.sectors.length - 1) : provider.tests.sectors;
    final double itemHeight = MediaQuery.of(context).size.width / 3;

    return Column(
      children: [
        GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: MediaQuery.of(context).size.width / 30,
            mainAxisExtent: itemHeight,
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
              height: itemHeight,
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
    _betterPlayerController.pause();
    if (index == PhysicConstants.speedId) {
      provider.getSpeedData().then((onValue) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SpeedTest(
              previousController: _betterPlayerController,
            ),
          ),
        );
      });
    } else {
      _betterPlayerController.pause();
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => TestingPhysicScreen(
            physicSkillId: index,
            previousController: _betterPlayerController,
          ),
        ),
      );
    }
  }
}
