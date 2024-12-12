import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/physic_constants.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/physic_test_provider.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/speed_test.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/testing_physic_screen.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../models/testing/practice/practice_home_model.dart';
import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';
import 'const_physic/const_physic_test.dart';

class StartPhysicTest extends StatefulWidget {
  const StartPhysicTest({super.key});

  @override
  State<StartPhysicTest> createState() => _StartPhysicTestState();
}

class _StartPhysicTestState extends State<StartPhysicTest> {
  BetterPlayerController? _betterPlayerController;
  List<PracticeHomeModel> physicTests = [];

  @override
  void initState() {
    super.initState();

  }


  void initVideo(String url){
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
    return Scaffold(
      body: Consumer<PhysicTestProvider>(
        builder: (BuildContext context, PhysicTestProvider provider, Widget? child) {

          return AnnotatedRegion<SystemUiOverlayStyle>(
              value: SystemUiOverlayStyle.dark,
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const CustomAppBar(
                        title: "Choisir votre test",
                      ),
                      const Gap(13),
                      SafeArea(
                        bottom: false,
                        child: CustomBetterPlayer(
                          controller: _betterPlayerController!,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 24.0, bottom: 16),
                              child: Text(
                                "Réaliser les tests physiques pour connaitre vos forces et vos faiblesses à améliorer dans votre swing pour devenir plus régulier ! Mieux bouger c’est mieux jouer !",
                                style: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            screenListTestPhysic(),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ));
        },
      ),
    );
  }

  Widget screenListTestPhysic() {
    bool hasOddCount = ConstPhysicTest.physic.length % 2 != 0;

    final lastItem = hasOddCount ? ConstPhysicTest.physic.last : null;

    final gridItems = hasOddCount ? ConstPhysicTest.physic.sublist(0, ConstPhysicTest.physic.length - 1) : ConstPhysicTest.physic;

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
                  redirectToTestingPhysic(index);
                },
                child: Column(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 75,
                        width: 75,
                        child: Image.network(gridItems[index].icon),
                      ),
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
                  redirectToTestingPhysic(PhysicConstants.coordinationId);
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 75,
                      width: 75,
                      child: Image.network(lastItem!.icon),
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

  void redirectToTestingPhysic(int index) {
    if (index == PhysicConstants.speedId) {
      pushWithoutNavBar(context, MaterialPageRoute(builder: (_) => const SpeedTest()));
    } else {
      pushWithoutNavBar(context, MaterialPageRoute(builder: (_) => TestingPhysicScreen(index)));
    }
  }
}
