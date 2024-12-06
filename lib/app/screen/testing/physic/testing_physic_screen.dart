import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/physic_constants.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/physic_test_provider.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/bilan_physic_screen.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/slider/slider_progression.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/dialog_utils.dart';
import '../../../models/testing/physic/test_step.dart';
import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/dialog/message_dialog.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';
import '../../../widgets/progress/custom_circular_progress.dart';

class TestingPhysicScreen extends StatefulWidget {
  final int physicSkillId;

  const TestingPhysicScreen(this.physicSkillId, {super.key});

  @override
  State<TestingPhysicScreen> createState() => _TestingPhysicScreenState();
}

class _TestingPhysicScreenState extends State<TestingPhysicScreen> {
  bool isMultipleDropdown = false;
  BetterPlayerController? _betterPlayerController;
  int _currentIndex = 0;
  bool _isLastStep = false;
  bool _isFirstStep = true;
  double percentage = 0;
  String? selectedValue;
  late TestStep currentData;

  @override
  void initState() {
    super.initState();
    var provider = Provider.of<PhysicTestProvider>(context, listen: false);
     provider.getPhysicList().then((onValue){
      testSteps = provider.physics;
    setCurrentData();
    _initializeVideoPlayer(testSteps[0].video!.videoUrl);
    });
  }

  List<TestStep> testSteps =[];

  void updateIsLastStep() => _isLastStep = _currentIndex == testSteps.length - 1;

  void updateIsFirstStep() => _isFirstStep = _currentIndex == 0;

  void _nextSteps() {
    setState(() {
      if (!_isLastStep) {
        _currentIndex++;
        setCurrentData();
        updateIsLastStep();
        updateIsFirstStep();
        resetPercentage();
      }
    });
  }

  void _previousSteps() {
    setState(() {
      _currentIndex--;
      setCurrentData();
      updateIsLastStep();
      updateIsFirstStep();
    });
  }

  void setCurrentData() => currentData = testSteps[_currentIndex];

  void resetPercentage() {

    setState(() {
      percentage = 0;
    });
  }

/*  void _backAction() {
    print("back $_currentIndex = ${testSteps.length - 1}");
    _isFirstStep ? Navigator.of(context).pop() : _previousSteps();
  }*/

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
    _betterPlayerController?.pause();
    _betterPlayerController?.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    var word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    double availableWidth = MediaQuery.of(context).size.width * 0.4;
    double itemSize = availableWidth / 2.5;

    return Scaffold(
      body: Consumer<PhysicTestProvider>(
       builder: (BuildContext context, provider, Widget? child) {
         SchedulerBinding.instance.addPostFrameCallback(
               (_) {
             if (provider.hasError) {
               provider.resetErrorValue();
               DialogUtils.showMessageDialog(
                 context,
                 text: word.taskUnresolved,
                 dialogType: DialogType.error,
                 primaryButtonText: word.ok,
                 autoCloseOnPrimaryButtonClicked: true,
               );
             }
           },
         );
         return  LoaderWrapper(
           isLoading: provider.isLoading,
           child: SafeArea(
             child: Column(
               children: [
                 _buildAppBar(currentData.title),
                 _buildVideoPlayer(),
                 // _buildTestContent(textTheme, itemSize),
                 _buildFooter(word),
               ],
             ),
           ),
         );
      },
      ),
    );
  }

  Padding _buildAppBar(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: CustomAppBar(
          title: title,
        ),
      ),
    );
  }

  SafeArea _buildVideoPlayer() {
    return SafeArea(
      bottom: false,
      child: CustomBetterPlayer(
        controller: _betterPlayerController!,
      ),
    );
  }
/*
  Container _buildTestContent(TextTheme textTheme, double itemSize) {
    return Container(
      color: ColorsPallete.blue80,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildTestTitle(textTheme),
            _buildSliderProgression(textTheme),
            _buildDropdowns(),
            _buildResultProgress(textTheme, itemSize),
          ],
        ),
      ),
    );
  }*/

  Text _buildTestTitle(TextTheme textTheme) {
    return Text(
      "Les yeux fermés sur 1 pieds",
      style: textTheme.titleLarge!.copyWith(
        fontWeight: FontWeight.bold,
        color: Colors.white,
        fontSize: 20,
      ),
    );
  }
/*
  Padding _buildSliderProgression(TextTheme textTheme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("0%", style: textTheme.labelSmall!.copyWith(color: Colors.white)),
          Expanded(child: SliderProgression(currentData.metadata.score, const ['', '', ''])),
          Text("100%", style: textTheme.labelSmall!.copyWith(color: Colors.white)),
        ],
      ),
    );
  }*/

  /* Row _buildDropdowns() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildDropdown(),
        if (isMultipleDropdown) ...[
          const Gap(16),
          _buildDropdown(),
        ]
      ],
    );
  }

  Expanded _buildDropdown() {
    return Expanded(
      child: SizedBox(
        height: 48,
        child: dropdownHideUnderline(),
      ),
    );
  }*/
/*
  DropdownButtonHideUnderline dropdownHideUnderline() {
    return DropdownButtonHideUnderline(
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: DropdownButton<String>(
          value: currentData.selectedValue??currentData.metadata.first,
          icon: const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.keyboard_arrow_down_rounded,color: ColorsPallete.blue80,),
          ),
          iconSize: 24,
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .copyWith( fontWeight: FontWeight.bold),
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          onChanged: (String? value) {
            setState(() {
              currentData.selectedValue = value;
              currentData.setPercentage();
            });
          },
          isExpanded: true,
          items: currentData.metadata.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: Container(alignment: Alignment.centerLeft, child: Text(value)),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }*/

 /* Center _buildResultProgress(
    TextTheme textTheme,
    double itemSize,
  ) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        children: [
          const Gap(16.3),
          CustomCircularProgress(
            radius: itemSize,
            lineWidth: 16,
            textPadding: const EdgeInsets.only(top: 16.0, bottom: 16.3),
            labelValue: currentData.getPercentageString(),
            percent: currentData.percentage,
            labelIndicator: "%",
            labelIndicatorStyle:
                textTheme.labelSmall!.copyWith(color: Colors.white, fontSize: 12.8),
            backgroundColor: ColorsPallete.blue,
            labelValueStyle:
                textTheme.titleLarge!.copyWith(color: Colors.white, fontSize: 36),
            title: word.yourResult,
            alignmentText: true,
            isAlignedHorizontally: true,
            titleStyle: textTheme.displayLarge!.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            color: ColorsPallete.purple60,
          ),
        ],
      ),
    );
  }*/

  Padding _buildFooter(AppLocalizations word) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 25.64, horizontal: 16),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          if (!_isFirstStep) ...[_buildPreviousButton(word), const Gap(24)],
          if (!_isLastStep) _buildNextButton(word),
          if (_isLastStep) _buildValidateButton(word),
        ],
      ),
    );
  }

  Expanded _buildPreviousButton(AppLocalizations word) {
    return Expanded(
      child: CustomButton(
        borderColor: ColorsPallete.blue80,
        text: Text(
          word.previous.toUpperCase(),
          style: Theme.of(context)
              .textTheme
              .displayLarge!
              .copyWith(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        onPressed: () {
          _previousSteps();
        },
      ),
    );
  }

  Expanded _buildNextButton(AppLocalizations word) {
    return Expanded(
      child: CustomTextButton(
        backgroundColor: ColorsPallete.green60,
        text: word.next.toUpperCase(),
        onPressed: () {
          _nextSteps();
        },
      ),
    );
  }

  Expanded _buildValidateButton(AppLocalizations word) {
    return Expanded(
      child: CustomTextButton(
        backgroundColor: ColorsPallete.green60,
        text: word.validate.toUpperCase(),
        onPressed: () {
          pushScreen(
            context,
            screen: BilanPhysicScreen(
              title: "Bilan",
              totalHcpLevel: const ['', '', ''],
              allSteps: testSteps,
              isVitesse: false,
            ),
          );
        },
      ),
    );
  }
}

