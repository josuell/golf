import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/bilan_physic_screen.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/common.dart';
import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/button/custom_button.dart';
import '../../../widgets/dropdown/label_with_dropdown.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';

class SpeedTest extends StatefulWidget {
  const SpeedTest({super.key});

  @override
  State<SpeedTest> createState() => _SpeedTestState();
}

class _SpeedTestState extends State<SpeedTest> {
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
    AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
      body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.dark,
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 13.0),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: const CustomAppBar(
                            title: "Teste de vitesse",
                          ),
                        ),
                      ),
                      SafeArea(
                        bottom: false,
                        child: CustomBetterPlayer(
                          controller: _betterPlayerController!,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Container(
                        color: ColorsPallete.blue80,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ListView.builder(
                                itemCount: 3,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 32.0),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: LabelWithDropdown(
                                              dropdownList: const ["Catégories : séniors hommes +60 ", "Catégories : séniors hommes -60 "],
                                              onChange: (var index, var returns) {}),
                                        ),
                                        const Gap(16),
                                        const Tooltip(
                                          message: "",
                                          triggerMode: TooltipTriggerMode.tap,
                                          child: SizedBox(
                                            width: 20,
                                            child: Icon(
                                              FontAwesomeIcons.circleQuestion,
                                              size: 24,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                              Text(
                                'Précision:',
                                style: Theme.of(context).textTheme.displayLarge!.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "La vitesse est la base de votre potentiel de distance, plus la vitesse est haute, plus vous serez en mesure de produire des coups différents  et de vous donnez des opportunités  pour scorer bas !"
                                " Les résultats ne prénnent pas en compte les conditions extérieurs de parcours. L’objectif est de connaître de manière factuelle votre potentiel sans valeur ajoutée ( vent, roule des fairway..etc ",
                                style: Theme.of(context).textTheme.displaySmall!.copyWith(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
                        child: CustomButton(
                            backgroundColor: ColorsPallete.green80,
                            borderColor: Colors.transparent,
                            text: Text(
                              word.endSpeedTest.toUpperCase(),
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                            onPressed: () async {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const BilanPhysicScreen(
                                            title: "vitesse",
                                            totalHcpLevel: ['Négatif','0Hcp','5Hcp','10Hcp','15Hcp','20Hcp','25Hcp','30Hcp','36Hcp',],
                                            isVitesse: true,
                                          )));
                            }),
                      )
                    ],
                  )
                ],
              ),
            ),
          )),
    );
  }
}
