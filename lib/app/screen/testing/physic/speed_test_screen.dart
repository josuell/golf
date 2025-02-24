import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/speed/speed_data.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/speed/speed_metadata.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/physic_report_screen.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/common.dart';
import '../../../features/testing/provider/physic_testing_provider.dart';
import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/button/custom_button.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';

class SpeedTest extends StatefulWidget {
  final BetterPlayerController? previousController;
  const SpeedTest({
    super.key,
    required this.previousController,
  });

  @override
  State<SpeedTest> createState() => _SpeedTestState();
}

class _SpeedTestState extends State<SpeedTest> {
  BetterPlayerController? _betterPlayerController;
  BetterPlayerController? _previousController;
  TextEditingController controller = TextEditingController();
  late PhysicTestingProvider provider;
  late SpeedData speedData;
  final _formKey = GlobalKey<FormState>();
  SpeedMetadata? selectedCategory;
  String? selectedSpeed;
  bool isReadyToValidate = false;
  bool forcePlay = false;

  final GlobalKey<State<StatefulWidget>> _betterPlayerKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    provider = Provider.of<PhysicTestingProvider>(context, listen: false);
    speedData = provider.speedData!;
    provider.setCategories();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      _initializeVideoPlayer(speedData.video?.videoUrl ?? '');
    });
  }

  void updateReadyToValidate() => isReadyToValidate = selectedCategory != null && selectedSpeed != null;

  void _initializeVideoPlayer(String urlVideo) {
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      urlVideo,
      videoFormat: BetterPlayerVideoFormat.hls,
    );
    _betterPlayerController = BetterPlayerController(
      const BetterPlayerConfiguration(
        autoPlay: false,
        autoDispose: true,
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
    _previousController = widget.previousController;
    if (_previousController != null) {
      _previousController!.addEventsListener(_previousControllerListener);
    }
    _betterPlayerController!.addEventsListener(_betterPlayerControllerListener);
  }

  void _betterPlayerControllerListener(BetterPlayerEvent event) {
    if ((event.betterPlayerEventType == BetterPlayerEventType.initialized) && !forcePlay) {
      _betterPlayerController!.play();
      setState(() {
        forcePlay = true;
      });
    }
  }

  void _previousControllerListener(BetterPlayerEvent event) {
    if (event.betterPlayerEventType == BetterPlayerEventType.initialized) {
      _previousController!.pause();
    }
  }

  @override
  void dispose() {
    _betterPlayerController!.removeEventsListener(_betterPlayerControllerListener);
    if (_previousController != null) {
      _previousController!.removeEventsListener(_previousControllerListener);
    }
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
        child: Consumer<PhysicTestingProvider>(builder: (context, provider, _) {
          return LoaderWrapper(
            isLoading: provider.isLoading,
            child: Scaffold(
              body: SafeArea(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 13.0),
                        child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          child: CustomAppBar(
                            title: word.speedTesting,
                          ),
                        ),
                      ),
                      _betterPlayerController != null
                          ? SafeArea(
                              bottom: false,
                              child: CustomBetterPlayer(
                                key: _betterPlayerKey,
                                controller: _betterPlayerController!,
                              ),
                            )
                          : AspectRatio(
                              aspectRatio: 16 / 9,
                              child: Container(
                                color: Colors.black,
                                height: double.maxFinite,
                                width: double.maxFinite,
                                child: const Center(
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                      Expanded(
                        child: Container(
                          color: ColorsPallete.blue80,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: SingleChildScrollView(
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
                                            child: SvgPicture.asset(AppIconAssets.toolTipIcon),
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
                                                      borderRadius: BorderRadius.circular(16.0),
                                                    ),
                                                    enabledBorder: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(16.0),
                                                    ),
                                                    errorBorder: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(16.0),
                                                      borderSide: const BorderSide(
                                                        color: Colors.transparent,
                                                      ),
                                                    ),
                                                    focusedErrorBorder: OutlineInputBorder(
                                                      borderRadius: BorderRadius.circular(16.0),
                                                      borderSide: const BorderSide(
                                                        color: Colors.transparent,
                                                      ),
                                                    ),
                                                    hintText: word.totalDriver,
                                                    hintStyle: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
                                                  ),
                                                  keyboardType: TextInputType.number,
                                                  style:
                                                      Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold, fontSize: 18),
                                                  validator: (String? value) {
                                                    if (value == null || value.isEmpty) {
                                                      return word.fillBlanc;
                                                    } else if (int.parse(value) < 0) {
                                                      return word.less;
                                                    } else if (int.parse(value) > 400) {
                                                      return word.belowFourHundred;
                                                    }
                                                    return null;
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const Gap(16),
                                        Tooltip(
                                          message: provider.speedData?.distanceInformation!,
                                          triggerMode: TooltipTriggerMode.tap,
                                          child: SizedBox(
                                            width: 24,
                                            child: SvgPicture.asset(AppIconAssets.toolTipIcon),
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
                                              child: SvgPicture.asset(AppIconAssets.toolTipIcon),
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
                                        .copyWith(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    provider.speedData!.description!,
                                    style: Theme.of(context).textTheme.displaySmall!.copyWith(fontSize: 12.8, color: Colors.white),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              bottomNavigationBar: Padding(
                padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 64, top: 24),
                child: CustomButton(
                  backgroundColor: isReadyToValidate ? ColorsPallete.green60 : ColorsPallete.gray10,
                  borderColor: Colors.transparent,
                  text: Text(
                    word.endSpeedTest.toUpperCase(),
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  onPressed: () async {
                    if (isReadyToValidate && _formKey.currentState!.validate()) {
                      provider.setDistanceFromString(controller.text);
                      provider.saveSpeedTesting().then((onValue) {
                        redirectToPhysicReport(word);
                      });
                    }
                  },
                ),
              ),
            ),
          );
        }),
      ),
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
            '',
            '0Hcp',
            '5Hcp',
            '10Hcp',
            '15Hcp',
            '20Hcp',
            '25Hcp',
            '30Hcp',
            '36 et +',
          ],
          isSpeed: true,
          previousController: _betterPlayerController,
        ),
      ),
    );
  }

  DropdownButtonHideUnderline categoryDropdown() {
    AppLocalizations word = AppLocalizations.of(context)!;
    List<SpeedMetadata> categories = provider.categories;
    return DropdownButtonHideUnderline(
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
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
          style: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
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
                child: Container(alignment: Alignment.centerLeft, child: Text(value.category)),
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
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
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
          style: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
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
          style: Theme.of(context).textTheme.displayLarge!.copyWith(
                color: ColorsPallete.blue80,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
    );
  }
}
