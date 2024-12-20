import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/speed/speed_data.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/speed/speed_metadata.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/physic_report_screen.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/common.dart';
import '../../../features/testing/provider/physic_testing_provider.dart';
import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/button/custom_button.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';

class SpeedTest extends StatefulWidget {
  const SpeedTest({super.key});

  @override
  State<SpeedTest> createState() => _SpeedTestState();
}

class _SpeedTestState extends State<SpeedTest> {
  BetterPlayerController? _betterPlayerController;
  TextEditingController controller = TextEditingController();
  late PhysicTestingProvider provider;
  late SpeedData speedData;
  final _formKey = GlobalKey<FormState>();
  SpeedMetadata? selectedCategory;
  String? selectedSpeed;
  bool isReadyToValidate = false;

  @override
  void initState() {
    super.initState();
    provider = Provider.of<PhysicTestingProvider>(context, listen: false);
    speedData = provider.speedData!;
    provider.setCategories();
    _initializeVideoPlayer(speedData.video?.videoUrl ?? '');
  }

  void updateReadyToValidate() =>
      isReadyToValidate = selectedCategory != null && selectedSpeed != null;

  void _initializeVideoPlayer(String urlVideo) {
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      urlVideo,
      videoFormat: BetterPlayerVideoFormat.hls,
    );
    _betterPlayerController = BetterPlayerController(
      const BetterPlayerConfiguration(
        autoPlay: true,
        showPlaceholderUntilPlay: true,
        // autoDispose: false,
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
    // _betterPlayerController!.dispose();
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
              child: Form(
                key: _formKey,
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
                              title: "Test de vitesse",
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 32.0),
                                  child: Row(
                                    children: [
                                      Expanded(child: categoryDropdown()),
                                      const Gap(16),
                                      Tooltip(
                                        message: provider.speedData?.categoryInformation!,
                                        triggerMode: TooltipTriggerMode.tap,
                                        child: SizedBox(
                                          width: 24,
                                          child:
                                              SvgPicture.asset(AppIconAssets.toolTipIcon),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 32.0),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          children: [
                                            Container(
                                              height: 45,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(16),
                                              ),
                                              child: TextFormField(
                                                controller: controller,
                                                decoration: InputDecoration(
                                                  focusedBorder: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(16.0),
                                                  ),
                                                  enabledBorder: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(16.0),
                                                  ),
                                                  errorBorder: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(16.0),
                                                    borderSide: const BorderSide(
                                                      color: Colors.transparent,
                                                    ),
                                                  ),
                                                  focusedErrorBorder: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(16.0),
                                                    borderSide: const BorderSide(
                                                      color: Colors.transparent,
                                                    ),
                                                  ),
                                                  hintText:
                                                      'Votre distance TOTAL au driver',
                                                  hintStyle: Theme.of(context)
                                                      .textTheme
                                                      .displayLarge!
                                                      .copyWith(
                                                          fontWeight: FontWeight.bold),
                                                ),
                                                keyboardType: TextInputType.number,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displayLarge!
                                                    .copyWith(
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: 18),
                                                validator: (String? value) {
                                                  if (value == null || value.isEmpty) {
                                                    return 'Veuillez remplir ce champ';
                                                  } else if (int.parse(value) < 0) {
                                                    return 'Trop peu';
                                                  } else if (int.parse(value) > 400) {
                                                    return 'Il doit être inférieur à 400';
                                                  }
                                                  return null;
                                                },
                                              ),
                                            ),
                                          ],
                                        ),

                                        // Un bouton pour soumettre le formulaire
                                      ),
                                      const Gap(16),
                                      Tooltip(
                                        message: provider.speedData?.distanceInformation!,
                                        triggerMode: TooltipTriggerMode.tap,
                                        child: SizedBox(
                                          width: 24,
                                          child:
                                              SvgPicture.asset(AppIconAssets.toolTipIcon),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Visibility(
                                  visible: selectedCategory != null,
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 32.0),
                                    child: Row(
                                      children: [
                                        Expanded(child: speedDropdown()),
                                        const Gap(16),
                                        Tooltip(
                                          message: provider.speedData?.speedInformation!,
                                          triggerMode: TooltipTriggerMode.tap,
                                          child: SizedBox(
                                            width: 24,
                                            child: SvgPicture.asset(
                                                AppIconAssets.toolTipIcon),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const Gap(32),
                                Text(
                                  'Précisions :',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayLarge!
                                      .copyWith(
                                          fontSize: 16,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  provider.speedData!.description!,
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall!
                                      .copyWith(fontSize: 12.8, color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
                      child: CustomButton(
                          backgroundColor: isReadyToValidate
                              ? ColorsPallete.green60
                              : ColorsPallete.gray10,
                          borderColor: Colors.transparent,
                          text: Text(
                            word.endSpeedTest.toUpperCase(),
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          onPressed: () async {
                            if (isReadyToValidate && _formKey.currentState!.validate()) {
                              provider.setDistanceFromString(controller.text);
                              provider.saveSpeedTesting().then((onValue) {
                                redirectToPhysicReport(word);
                              });
                            }
                          }),
                    )
                  ],
                ),
              ),
            ),
          )),
    );
  }

  void redirectToPhysicReport(AppLocalizations word) {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (_) => PhysicReportScreen(
                  physicReport: provider.physicReport,
                  title: "${word.report} ${word.speed} ",
                  totalHcpLevel: const [
                    'Négatif',
                    '0Hcp',
                    '5Hcp',
                    '10Hcp',
                    '15Hcp',
                    '20Hcp',
                    '25Hcp',
                    '30Hcp',
                    '36Hcp',
                  ],
                  isSpeed: true,
                )));
  }

  DropdownButtonHideUnderline categoryDropdown() {
    AppLocalizations word = AppLocalizations.of(context)!;
    List<SpeedMetadata> categories = provider.categories;
    return DropdownButtonHideUnderline(
      child: Container(
        decoration:
            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: DropdownButton<SpeedMetadata>(
          hint: dropdownText(word.categoryHint),
          value: selectedCategory,
          icon: const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(
              Icons.keyboard_arrow_down_rounded,
              color: ColorsPallete.blue80,
            ),
          ),
          iconSize: 24,
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .copyWith(fontWeight: FontWeight.bold),
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          onChanged: (SpeedMetadata? value) {
            setState(() {
              provider.setCategory(value!);
              provider.setListSpeeds();
              selectedCategory = value;
              selectedSpeed = null;
              updateReadyToValidate();
            });
          },
          isExpanded: true,
          items: categories.map<DropdownMenuItem<SpeedMetadata>>((SpeedMetadata value) {
            return DropdownMenuItem<SpeedMetadata>(
              value: value,
              child: Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: Container(
                    alignment: Alignment.centerLeft, child: Text(value.category)),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  DropdownButtonHideUnderline speedDropdown() {
    AppLocalizations word = AppLocalizations.of(context)!;
    List<String> speeds = provider.category != null ? provider.getListSpeeds() : [""];
    return DropdownButtonHideUnderline(
      child: Container(
        decoration:
            BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: DropdownButton<String>(
          value: selectedSpeed,
          hint: dropdownText(word.dropDownChoice),
          icon: const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(
              Icons.keyboard_arrow_down_rounded,
              color: ColorsPallete.blue80,
            ),
          ),
          iconSize: 24,
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .copyWith(fontWeight: FontWeight.bold),
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          onChanged: (String? value) {
            setState(() {
              provider.setSpeedFromString(value!);
              selectedSpeed = value;
              updateReadyToValidate();
            });
          },
          isExpanded: true,
          items: speeds.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: dropdownText(value),
            );
          }).toList(),
        ),
      ),
    );
  }

  Padding dropdownText(String value) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0),
      child: Container(
          alignment: Alignment.centerLeft,
          child: Text(
            value,
            style: Theme.of(context)
                .textTheme
                .displayLarge!
                .copyWith(color: ColorsPallete.blue80, fontWeight: FontWeight.bold),
          )),
    );
  }
}
