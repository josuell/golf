import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/add/plan_created_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/sector_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/add/theme_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/training_time_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/date_time_picker.dart';
import 'package:inside_golf_mobile/app/widgets/button/upload_video_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class AddTrainingForm extends StatefulWidget {
  final bool? isAddingPlan;
  final bool? hasSector;
  final PlanCreatedModel? planCreatedModel;
  final PlanTrainingType navigationType;
  final void Function() onCallback;
  final UnderSubThemeModel? video;
  const AddTrainingForm({
    super.key,
    this.isAddingPlan = true,
    this.hasSector = true,
    required this.navigationType,
    required this.onCallback,
    this.planCreatedModel,
    required this.video,
  });

  @override
  State<AddTrainingForm> createState() => _AddTrainingFormState();
}

class _AddTrainingFormState extends State<AddTrainingForm> {
  PlanCreatedModel? planModel;
  List<SectorPlanModel> sectorPlanList = [];
  List<SectorPlanModel> sectorPracticePlanList = [];

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  List<TrainingTimePlanModel> planHoursData = [];
  List<ThemePlanModel> themeList = [];
  bool isEditing = false;

  @override
  void initState() {
    super.initState();
    if (widget.planCreatedModel != null) {
      planModel = widget.planCreatedModel;
      themeList = widget.planCreatedModel!.sectorPlanModel!.theme!;
    } else {
      planModel = PlanCreatedModel(
        video: widget.video,
        navigation: widget.navigationType,
      );
    }
    setSectorList();
    final provider = Provider.of<PlanProvider>(context, listen: false);
    planHoursData = provider.planHours;
  }

  void handleDateChanged(DateTime? dateTime) {
    setState(() {
      selectedDate = dateTime;
      planModel!.setDate = selectedDate!;
    });
  }

  void setSectorList() {
    PlanProvider planProvider =
        Provider.of<PlanProvider>(context, listen: false);
    switch (widget.navigationType) {
      case PlanTrainingType.practice:
        sectorPracticePlanList = planProvider.trainingDataPlan.practice!;
        break;
      case PlanTrainingType.parcours:
        sectorPlanList = planProvider.trainingDataPlan.parcours!;
        themeList = planProvider.trainingDataPlan.parcours!.first.theme!;
        planModel!.setSector = planProvider.trainingDataPlan.parcours!.first;
        break;
      case PlanTrainingType.physics:
        sectorPlanList = planProvider.trainingDataPlan.physics!;
        themeList = planProvider.trainingDataPlan.physics!.first.theme!;
        planModel!.setSector = planProvider.trainingDataPlan.physics!.first;
        break;
      case PlanTrainingType.other:
        sectorPlanList = planProvider.trainingDataPlan.other!;
        themeList = planProvider.trainingDataPlan.other!.first.theme!;
        planModel!.setSector = planProvider.trainingDataPlan.other!.first;
        break;
      default:
        sectorPracticePlanList = planProvider.trainingDataPlan.practice!;
    }
  }

  bool stateCondition() {
    switch (widget.navigationType) {
      case PlanTrainingType.practice:
        return (planModel!.date != null) &&
            (planModel!.duration != null) &&
            (planModel!.sectorPlanModel != null) &&
            (planModel!.theme != null) &&
            (planModel!.video != null);
      case PlanTrainingType.parcours:
        return (planModel!.date != null) &&
            (planModel!.duration != null) &&
            (planModel!.theme != null) &&
            (planModel!.video != null);
      case PlanTrainingType.physics:
        return (planModel!.date != null) &&
            (planModel!.duration != null) &&
            (planModel!.theme != null) &&
            (planModel!.video != null);
      case PlanTrainingType.other:
        return (planModel!.date != null) &&
            (planModel!.duration != null) &&
            (planModel!.theme != null) &&
            (planModel!.video != null);
      default:
        return (planModel!.date != null) &&
            (planModel!.duration != null) &&
            (planModel!.sectorPlanModel != null) &&
            (planModel!.theme != null) &&
            (planModel!.video != null);
    }
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer<PlanProvider>(builder: (context, planProvider, _) {
      return Column(
        children: [
          DateTimePicker(
            onDateTimeChanged: handleDateChanged,
            selectedDateTime: planModel!.date,
          ),
          InkWell(
            onTap: () {
              setState(() {
                planModel!.setWeekly = !planModel!.isWeekly!;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                children: [
                  SizedBox(
                    height: 0,
                    width: 20,
                    child: Transform.scale(
                      scale: 0.8,
                      child: Checkbox(
                        value: planModel!.isWeekly,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        side: const BorderSide(
                          color: ColorsPallete.gray60,
                          width: 1.5,
                        ),
                        onChanged: (value) {},
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 2,
                  ),
                  Text(
                    word.makeTrainingToWeekly,
                    style: textTheme.displayMedium,
                  ),
                ],
              ),
            ),
          ),
          LabelWithDropdown(
            isExpanded: false,
            dropdownList: planHoursData.map((model) => model.duration).toList(),
            hintText: word.chooseTrainingTime,
            labelText: word.time,
            direction: Axis.vertical,
            selectedValue: planModel?.duration == null
                ? null
                : planModel!.duration!.duration,
            autoSelectLastIndex: false,
            onChange: (index, labelIndex) {
              setState(() {
                planModel!.setDuration = planHoursData[index];
              });
            },
          ),
          const SizedBox(height: 16),
          (widget.navigationType == PlanTrainingType.practice)
              ? LabelWithDropdown(
                  isExpanded: false,
                  dropdownList: sectorPracticePlanList
                      .map((sector) => sector.sector!)
                      .toList(),
                  labelText: word.sector,
                  autoSelectLastIndex: false,
                  selectedValue: planModel?.sectorPlanModel == null
                      ? null
                      : planModel!.sectorPlanModel!.sector,
                  direction: Axis.vertical,
                  hintText: word.chooseSector,
                  onChange: (index, labelIndex) {
                    setState(() {
                      themeList = [];
                      planModel!.setTheme = null;
                    });
                    Future.delayed(const Duration(milliseconds: 100), () {
                      setState(() {
                        planModel!.setSector = sectorPracticePlanList[index];
                        themeList = planModel!.sectorPlanModel!.theme!;
                      });
                    });
                  },
                )
              : Container(),
          const SizedBox(height: 16),
          themeList.isNotEmpty
              ? LabelWithDropdown(
                  isExpanded: false,
                  dropdownList: themeList.isNotEmpty
                      ? themeList.map((theme) => theme.title).toList()
                      : [],
                  labelText: word.theme,
                  direction: Axis.vertical,
                  selectedValue:
                      planModel?.theme == null ? null : planModel!.theme!.title,
                  hintText: word.chooseTheme,
                  onChange: (index, labelIndex) {
                    setState(() {
                      planModel!.setTheme =
                          planModel!.sectorPlanModel!.theme![index];
                    });
                  },
                )
              : LabelWithDropdown(
                  key: UniqueKey(),
                  isExpanded: false,
                  dropdownList: const [],
                  labelText: word.theme,
                  direction: Axis.vertical,
                  hintText: word.chooseTheme,
                  onChange: (index, labelIndex) {},
                ),
          const SizedBox(height: 16),
          UploadVideoButton(
            menuImportData:
                planProvider.menuImportList.map((menu) => menu).toList(),
            video: planModel!.video,
            onSelectVideo: (video) {
              setState(() {
                planModel!.setVideo = video!;
              });
            },
          ),
          const SizedBox(height: 16),
          Column(
            children: [
              IgnorePointer(
                ignoring: !stateCondition(),
                child: CustomButton(
                  backgroundColor: stateCondition()
                      ? ColorsPallete.green60
                      : ColorsPallete.gray50,
                  borderColor: stateCondition()
                      ? ColorsPallete.green60
                      : ColorsPallete.gray50,
                  text: Text(
                    widget.planCreatedModel == null
                        ? word.validateTraining.toUpperCase()
                        : word.saveChanges.toUpperCase(),
                    style: textTheme.labelLarge!.copyWith(
                        color: ColorsPallete.white,
                        fontWeight: FontWeight.w700),
                  ),
                  onPressed: () {
                    setState(() {
                      planModel!.setNavigation = widget.navigationType;
                    });
                    if (widget.planCreatedModel != null) {
                      planProvider.setEditingPlan(
                        planProvider.editingPlanIndex!,
                        planModel!,
                      );
                    } else {
                      planProvider.savePracticePlan(planModel!);
                    }
                    widget.onCallback();
                  },
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          TextButton(
            child: Text(
              word.deleteThemeWork,
              style: textTheme.bodyMedium!.copyWith(
                color: ColorsPallete.red70,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
                decorationColor: ColorsPallete.red70,
              ),
            ),
            onPressed: () {
              if (widget.planCreatedModel != null) {
                planProvider.deletePresavedPlan(
                  planProvider.editingPlanIndex!,
                );
              }
              widget.onCallback();
            },
          )
        ],
      );
    });
  }
}
