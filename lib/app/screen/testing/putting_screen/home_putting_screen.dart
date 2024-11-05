import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/models/type_question.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/expansion_tile_question.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/test_button.dart';

import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';

class HomePuttingScreen extends StatefulWidget {
  const HomePuttingScreen({super.key});

  @override
  State<HomePuttingScreen> createState() => _HomePuttingScreenState();
}

class _HomePuttingScreenState extends State<HomePuttingScreen> {
  BetterPlayerController? _betterPlayerController;

  @override
  void initState() {
    super.initState();
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network, '',
      // provider.subProgramDetails!.video!.videoUrl!,
      videoFormat: BetterPlayerVideoFormat.hls,
    );
    _betterPlayerController = BetterPlayerController(
      const BetterPlayerConfiguration(
        autoPlay: true,
        showPlaceholderUntilPlay: true,
        autoDispose: false,
        // placeholder: CustomCachedImage(
        //   imageUrl: provider.subProgramDetails!.video!.thumbnail!,
        //   defaultImageErrorPath: "${ConstantValue.baseUrl}/image/image.png",
        //   fit: BoxFit.contain,
        // ),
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
    // _betterPlayerController!.removeEventsListener(_previousControllerListener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   toolbarHeight: 0,
      // ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SafeArea(
                    bottom: false,
                    child: CustomBetterPlayer(
                      controller: _betterPlayerController!,
                    ),
                  ),
                  Positioned(
                    top: 0,
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: const CustomAppBar(
                        isWhite: true,
                        title: "Test Putting",
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    ExpansionTileQuestion(
                        "Connaissez vous votre niveau de jeu au Putting?", [
                      TypeQuestion.new(1, '1. Choisir un test'),
                      TypeQuestion.new(1, '2. Réaliser et noter vos scores en quelques instant'),
                      TypeQuestion.new(1, '3. Profitez des corrections personnalisés'),
                      TypeQuestion.new(1, '4. Votre test sera visible sur l\'ecran d\'accueil practice '),
                    ]),
                    const Gap(17),
                    const TestButton("Test puting - Distance",
                        typeTest: ["1m", "3m"]),
                    // const SizedBox(height: 41,),
                    const Gap(41),
                    const TestButton(
                        "Test puting - circuit 9T ou 18T sur un green",
                        typeTest: ["Circuit 9T", "Circuit 18T"]),
                    const Gap(50,),
                    const TestButton("Test puting - Stroke gained"),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
