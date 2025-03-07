import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/physic_constants.dart';
import 'package:inside_golf_mobile/app/models/testing/physic/score_range_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/physic_report_screen.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/physic_testing_provider.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/slider/slider_progression.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/dialog_utils.dart';
import '../../../models/testing/physic/test_step.dart';
import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/dialog/message_dialog.dart';
import '../../../widgets/gallery/video/custom_better_player.dart';
import '../../../widgets/loader/loader.dart';
import '../../../widgets/progress/custom_circular_progress.dart';

class TestingPhysicScreen extends StatefulWidget {
  final int physicSkillId;
  final BetterPlayerController? previousController;

  const TestingPhysicScreen({
    super.key,
    required this.physicSkillId,
    required this.previousController,
  });

  @override
  State<TestingPhysicScreen> createState() => _TestingPhysicScreenState();
}

class _TestingPhysicScreenState extends State<TestingPhysicScreen> {
  bool isDualDropdown = false;

  BetterPlayerController? _betterPlayerController;
  BetterPlayerController? _previousController;

  int _currentIndex = 0;
  bool _isLastStep = false;
  bool _isFirstStep = true;
  double percentage = 0;
  TestStep? currentStep;
  List<TestStep> testSteps = [];
  late PhysicTestingProvider provider;
  String skillName = "";
  String skillLabel = "";
  bool isReadyToNext = false;

  List<String> genders = [];
  String? selectedGender;
  int selectedGenderId = 0;
  List<ScoreRangeModel> scoreRanges = [];
  bool isSkillPowerAndGenderSelected = false;
  bool forcePlay = false;
  late TextTheme textTheme;
  late AppLocalizations word;

  final GlobalKey<State<StatefulWidget>> _betterPlayerKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    provider = Provider.of<PhysicTestingProvider>(context, listen: false);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      provider.getStepListBySkill(skillName).then((onValue) {
        setState(() {
          testSteps = provider.stepList;
          setCurrentData();
          _initializeVideoPlayer(currentStep!.video?.videoUrl ?? '');
          scoreRanges = currentStep!.metaData!;
        });
      });
    });
  }

  void _setLabel(String label) => skillLabel = label;

  bool isSkillPower() => widget.physicSkillId == PhysicConstants.powerId;

  bool isSkillFlexibility() => widget.physicSkillId == PhysicConstants.flexibilityId;

  String getSkillNameAndSetLabel(AppLocalizations word) {
    switch (widget.physicSkillId) {
      case PhysicConstants.balanceId:
        _setLabel(word.stability);
        return PhysicConstants.balance;
      case PhysicConstants.powerId:
        _setLabel(word.power);
        return PhysicConstants.power;
      case PhysicConstants.flexibilityId:
        _setLabel(word.flexibility);
        return PhysicConstants.flexibility;
      case PhysicConstants.coordinationId:
        _setLabel(word.coordination);
        return PhysicConstants.coordination;
      default:
        return "";
    }
  }

  void updateIsGenderSelected() => isSkillPowerAndGenderSelected = isSkillPower() && _currentIndex != 0;

  void updateIsLastStep() => _isLastStep = _currentIndex == testSteps.length - 1;

  void updateIsFirstStep() => _isFirstStep = _currentIndex == 0;

  void updateIsReadyToNext() {
    if (selectedGender != null) {
      isReadyToNext = scoreRanges[selectedGenderId].selectedValue != null;
    } else {
      isReadyToNext = scoreRanges.every((range) => range.selectedValue != null);
    }
  }

  void _nextSteps() {
    setState(() {
      if (!_isLastStep) {
        _currentIndex++;
        setCurrentData();
        updateIsLastStep();
        updateIsFirstStep();
        resetPercentage();
        updateIsReadyToNext();
        updateIsGenderSelected();
      }
    });
  }

  void _previousSteps() {
    setState(() {
      _currentIndex--;
      setCurrentData();
      updateIsLastStep();
      updateIsFirstStep();
      updateIsReadyToNext();
      updateIsGenderSelected();
    });
  }

  void setCurrentData() {
    currentStep = testSteps[_currentIndex];
    scoreRanges = currentStep!.metaData!;
  }

  void resetPercentage() {
    setState(() {
      percentage = 0;
    });
  }

  void _initializeVideoPlayer(String urlVideo) {
    BetterPlayerDataSource betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      urlVideo,
      videoFormat: BetterPlayerVideoFormat.hls,
    );
    _betterPlayerController = BetterPlayerController(
      const BetterPlayerConfiguration(
        autoPlay: false,
        showPlaceholderUntilPlay: true,
        allowedScreenSleep: false,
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
    _previousController!.pause();
  }

  @override
  void dispose() {
    _betterPlayerController!.removeEventsListener(_betterPlayerControllerListener);
    if (_previousController != null) {
      _previousController!.removeEventsListener(_previousControllerListener);
    }
    _betterPlayerController!.pause();
    _betterPlayerController!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    word = AppLocalizations.of(context)!;
    textTheme = Theme.of(context).textTheme;
    genders = [word.man, word.woman];
    skillName = getSkillNameAndSetLabel(word);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: const TextScaler.linear(.95),
        ),
        child: Scaffold(
          body: Consumer<PhysicTestingProvider>(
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
              return (provider.isLoading && currentStep == null)
                  ? const Center(child: Loader())
                  : LoaderWrapper(
                      isLoading: provider.isLoading,
                      child: SafeArea(
                        child: Column(
                          children: [
                            _buildAppBar(currentStep != null ? currentStep!.title : ""),
                            _buildVideoPlayer(),
                            Expanded(child: _buildTestContent(word, textTheme)),
                          ],
                        ),
                      ),
                    );
            },
          ),
          bottomNavigationBar: _buildFooter(word),
        ),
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
      child: _betterPlayerController != null
          ? CustomBetterPlayer(
              key: _betterPlayerKey,
              controller: _betterPlayerController!,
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
    );
  }

  Container _buildTestContent(AppLocalizations word, TextTheme textTheme) {
    return Container(
      color: ColorsPallete.blue80,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildTestTitle(textTheme),
              _buildSliderProgression(textTheme),
              _buildDropdowns(word),
              _buildResultProgress(textTheme),
            ],
          ),
        ),
      ),
    );
  }

  Text _buildTestTitle(TextTheme textTheme) {
    return Text(
      currentStep != null ? currentStep!.testName : "",
      textAlign: TextAlign.center,
      style: textTheme.titleLarge!.copyWith(
        fontWeight: FontWeight.bold,
        color: Colors.white,
        fontSize: 20,
      ),
    );
  }

  Padding _buildSliderProgression(TextTheme textTheme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text("0%", style: textTheme.labelSmall!.copyWith(color: Colors.white)),
          ),
          const Gap(4),
          Expanded(
            child: SliderProgression(
              maProgression: currentStep != null ? currentStep!.percentage! : 0,
              totalHcpLevel: const ['', '', ''],
            ),
          ),
          const Gap(4),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text("100%", style: textTheme.labelSmall!.copyWith(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildWidgetList(Widget Function(ScoreRangeModel) buildWidget) {
    List<Widget> widgets = [];
    for (int i = 0; i < scoreRanges.length; i++) {
      widgets.add(buildWidget(scoreRanges[i]));
      if (i < scoreRanges.length - 1) {
        widgets.add(const Gap(16));
      }
    }
    return widgets;
  }

  List<Widget> _buildDropdownsList() => _buildWidgetList(_buildDropdown);

  List<Widget> _buildCircularProgressList(TextTheme textTheme) {
    if (isSkillPower()) {
      return [customCircularProgress(textTheme, word, scoreRanges[selectedGenderId])];
    }
    return _buildWidgetList((scoreRange) => customCircularProgress(textTheme, word, scoreRange));
  }

  Widget _buildDropdowns(AppLocalizations word) {
    List<Widget> dropdownList = _buildDropdownsList();
    if (isSkillPower()) {
      return Column(children: [
        _buildDropdownGender(word),
        const SizedBox(height: 16),
        dropdownHideUnderline(scoreRanges[selectedGenderId], getHintText(scoreRanges[selectedGenderId], word.resultHint)),
      ]);
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: dropdownList,
    );
  }

  Expanded _buildDropdown(ScoreRangeModel scoreRange) {
    return Expanded(
      child: SizedBox(
        height: 48,
        child: dropdownHideUnderline(scoreRange, getHintText(scoreRange, word.resultHint)),
      ),
    );
  }

  GestureDetector _buildDropdownGender(AppLocalizations word) => dropdownHideUnderline(null, word.categoryHint);

  String getHintText(ScoreRangeModel? scoreRange, String hint) {
    String hintText = hint;
    if (scoreRange != null && scoreRange.description != null && isSkillFlexibility()) {
      hintText = scoreRange.description!;
    }
    return hintText;
  }


  OverlayEntry? overlayEntry;

  GestureDetector dropdownHideUnderline(ScoreRangeModel? scoreRange, String hintValue) {
    bool isRangeNotNull = scoreRange != null;
    List<String> dropdownItems = isRangeNotNull ? scoreRange.getDropdownList() : genders;
    final buttonKey = GlobalKey();

    void removeOverlay() {
      overlayEntry?.remove();
      overlayEntry = null;
    }

    void showOverlayMenu(BuildContext context) {
      removeOverlay();

      final overlay = Overlay.of(context);
      final renderBox = buttonKey.currentContext!.findRenderObject() as RenderBox;
      final buttonPosition = renderBox.localToGlobal(Offset.zero);
      final buttonSize = renderBox.size;

      overlayEntry = OverlayEntry(
        builder: (context) {
          return Stack(
            children: [
              GestureDetector(
                onTap: removeOverlay,
                behavior: HitTestBehavior.translucent,
                child: Container(color: Colors.transparent),
              ),
              Positioned(
                top: buttonPosition.dy + buttonSize.height,
                left: 0,
                width: MediaQuery.of(context).size.width,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.4,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Card(
                      color: Colors.white,
                      margin: EdgeInsets.zero,
                      child: ScrollConfiguration(
                        behavior: const ScrollBehavior().copyWith(overscroll: false),
                        child: ListView.separated(
                          physics: const AlwaysScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: dropdownItems.length,
                          separatorBuilder: (_, __) => const Divider(height: 1, color: Colors.white),
                          itemBuilder: (context, index) {
                            final value = dropdownItems[index];
                            return ListTile(
                              title:  Text(
                                value,
                                softWrap: true,
                                maxLines: null,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              onTap: () {
                              setState(() {
                                if (isRangeNotNull) {
                                  scoreRange.selectedValue = dropdownItems[index];
                                  if (selectedGender != null) {
                                    currentStep!.setPercentage(genderId: selectedGenderId);
                                  } else {
                                    currentStep!.setPercentage();
                                  }
                                } else {
                                  selectedGender = dropdownItems[index];
                                  selectedGenderId = genders.indexOf(dropdownItems[index]);
                                }
                                updateIsReadyToNext();
                              });

                              removeOverlay();
                            },
                            ) /*Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                  child: TextButton(
                                    style: TextButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    child: Text(
                                      dropdownItems[index],
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                                    ),
                                    ,
                                  ),
                                ),
                              ],
                            )*/;
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      );

      overlay.insert(overlayEntry!);
    }

    return GestureDetector(
      key: buttonKey,
      onTap: () {
        if (isSkillPowerAndGenderSelected && !isRangeNotNull) return;
        showOverlayMenu(context);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white),
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 12,
              child: Text(
                isRangeNotNull ? scoreRange.selectedValue ?? hintValue : selectedGender ?? hintValue,
                style: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
            Expanded(flex: 1, child: _buildArrowDown()),
          ],
        ),
      ),
    );
  }


  Padding hint(String hintText) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Text(
        hintText,
        style: textTheme.displayLarge!.copyWith(
          color: ColorsPallete.blue80,
          fontWeight: FontWeight.bold,
        ),
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        softWrap: true,
      ),
    );
  }

  DropdownMenuItem<String> dropdownMenuItem(String value) {
    return DropdownMenuItem<String>(
      value: value,
      child: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: Container(alignment: Alignment.centerLeft, child: Text(value)),
      ),
    );
  }

  Padding _buildArrowDown() {
    return const Padding(
      padding: EdgeInsets.only(right: 16.0),
      child: Icon(
        Icons.keyboard_arrow_down_rounded,
        color: ColorsPallete.blue80,
      ),
    );
  }

  Center _buildResultProgress(TextTheme textTheme) {
    return Center(
      child: Column(
        children: [const Gap(16.3), Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: _buildCircularProgressList(textTheme))],
      ),
    );
  }

  CustomCircularProgress customCircularProgress(
    TextTheme textTheme,
    AppLocalizations word,
    ScoreRangeModel scoreRange,
  ) {
    double availableWidth = MediaQuery.of(context).size.width * 0.4;
    double itemSize = availableWidth / 2.5;
    return CustomCircularProgress(
      radius: itemSize,
      lineWidth: 16,
      textPadding: const EdgeInsets.only(top: 16.0, bottom: 16.3),
      labelValue: scoreRange.getPercentageString(),
      percent: scoreRange.getPercentage(),
      labelIndicator: "%",
      labelIndicatorStyle: textTheme.labelSmall!.copyWith(color: Colors.white, fontSize: 12.8),
      backgroundColor: ColorsPallete.blue,
      labelValueStyle: textTheme.titleLarge!.copyWith(color: Colors.white, fontSize: 36),
      title: word.yourResult,
      alignmentText: true,
      isAlignedHorizontally: true,
      titleStyle: textTheme.displayLarge!.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
      color: ColorsPallete.purple60,
    );
  }

  Padding _buildFooter(AppLocalizations word) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 64, top: 24),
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
          style: textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold, fontSize: 16),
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
        backgroundColor: isReadyToNext ? ColorsPallete.green60 : ColorsPallete.gray10,
        text: word.next.toUpperCase(),
        onPressed: () {
          if (isReadyToNext) _nextSteps();
        },
      ),
    );
  }

  Expanded _buildValidateButton(AppLocalizations word) {
    return Expanded(
      child: CustomTextButton(
        backgroundColor: isReadyToNext ? ColorsPallete.green60 : ColorsPallete.gray10,
        text: word.validate.toUpperCase(),
        onPressed: () {
          if (isReadyToNext) {
            provider.saveTesting(testSteps, skillName).then((onValue) {
              redirectToPhysicReport(word);
            });
          }
        },
      ),
    );
  }

  void redirectToPhysicReport(AppLocalizations word) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PhysicReportScreen(
          previousController: _betterPlayerController,
          physicReport: provider.physicReport,
          title: "${word.report} $skillLabel",
          totalHcpLevel: const ['', '', ''],
          isSpeed: false,
        ),
      ),
    );
  }
}
