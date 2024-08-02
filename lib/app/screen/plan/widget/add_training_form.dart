import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_created_model.dart';
import 'package:inside_golf_mobile/app/models/plan/sector_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/theme_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/training_time_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/date_time_picker.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/upload.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:provider/provider.dart';

class AddTrainingForm extends StatefulWidget {
  final bool? isAddingPlan;
  final bool? hasSector;
  final String navigationType;
  final void Function() onCallback;
  const AddTrainingForm({
    super.key,
    this.isAddingPlan = true,
    this.hasSector = true,
    required this.navigationType,
    required this.onCallback,
  });

  @override
  State<AddTrainingForm> createState() => _AddTrainingFormState();
}

class _AddTrainingFormState extends State<AddTrainingForm> {
  PlanCreatedModel? planModel;
  List<ThemePlanModel> themePlanModel = [];

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  List<TrainingTimePlanModel> planHoursData = [];

  List<String> days = ["Lundi", "Mardi"];
  List<String> hours = ["9h30", "10h30"];
  List<String> times = ["30min", "60min"];

  @override
  void initState() {
    super.initState();
    planModel = PlanCreatedModel(
      navigation: widget.navigationType,
      sectorPlanModel: const SectorPlanModel(
        id: 0,
        uuid: "shih",
        title: "Aucun",
        theme: [],
      ),
      theme: const ThemePlanModel(
        id: 0,
        uuid: "uuid",
        title: "title",
      ),
    );
    final provider = Provider.of<PlanProvider>(context, listen: false);
    planHoursData = provider.planHours;
    // SectorPlanModel sectorPlanModel = provider.sectorThemePlan.first;
    // planModel = PlanCreatedModel(
    //   date: DateTime.now(),
    //   duration: 1,
    //   navigation: widget.navigationType,
    //   sectorPlanModel: sectorPlanModel,
    //   video: null,
    // );
  }

  void handleDateChanged(DateTime? dateTime) {
    setState(() {
      selectedDate = dateTime;
    });
    planModel!.setDate(selectedDate!);
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<PlanProvider>(builder: (context, planProvider, _) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (planProvider.onEditingPlan && planProvider.selectedPlan != null) {
          setState(() {
            planModel = planProvider.selectedPlan;
          });
        }
      });
      return Column(
        children: [
          DateTimePicker(
            onDateTimeChanged: handleDateChanged,
            selectedDateTime: planModel?.date,
          ),
          const SizedBox(height: 15),
          LabelWithDropdown(
            isExpanded: false,
            dropdownList: planHoursData.map((model) => model.duration).toList(),
            hintText: "Choisissez le temps d'entrainement",
            labelText: "Temps",
            direction: Axis.vertical,
            autoSelectLastIndex: false,
            onChange: (index, labelIndex) {
              index = index + 1;
              setState(() {
                planModel!.setDuration(planHoursData[index]);
              });
            },
          ),
          const SizedBox(height: 16),
          Visibility(
            visible: planProvider.sectorThemePlan.isNotEmpty,
            child: LabelWithDropdown(
              isExpanded: false,
              dropdownList: planProvider.sectorThemePlan
                  .map((sector) => sector.title!)
                  .toList(),
              labelText: "Secteur",
              autoSelectLastIndex: false,
              direction: Axis.vertical,
              hintText: "Choisissez le secteur",
              onChange: (index, labelIndex) {
                setState(() {
                  planModel!.setSector(
                    planProvider.sectorThemePlan[index],
                  );
                  themePlanModel.clear();
                  themePlanModel.addAll(
                    planProvider.sectorThemePlan[index].theme!,
                  );
                });
              },
            ),
          ),
          const SizedBox(height: 16),
          Visibility(
            visible: themePlanModel.isNotEmpty,
            child: LabelWithDropdown(
              isExpanded: false,
              dropdownList: themePlanModel.map((theme) => theme.title).toList(),
              labelText: "Thème",
              direction: Axis.vertical,
              // hintText: "Choisissez le thème",
              onChange: (index, labelIndex) {
                setState(() {
                  planModel!.setTheme(
                    themePlanModel[index],
                  );
                });
              },
            ),
          ),
          const SizedBox(height: 16),
          Upload(
            menuImportData:
                planProvider.menuImportList.map((menu) => menu).toList(),
            onCallback: (video) {
              setState(() {
                planModel!.setVideo(video);
              });
            },
          ),
          Column(
            children: [
              const SizedBox(
                height: 16,
              ),
              CustomButton(
                backgroundColor: ColorsPallete.green60,
                borderColor: ColorsPallete.green60,
                text: Text(
                  widget.isAddingPlan!
                      ? "VALIDER MON ENTRAINEMENT"
                      : "ENREGISTRER LES MODIFICATIONS",
                  style: textTheme.labelLarge!.copyWith(
                      color: ColorsPallete.white, fontWeight: FontWeight.w700),
                ),
                onPressed: () {
                  planProvider.savePracticePlan(planModel!);
                },
              ),
            ],
          ),
          const SizedBox(
            height: 16,
          ),
          TextButton(
            child: Text(
              "Supprimer le thème de travail",
              style: textTheme.bodyMedium!.copyWith(
                color: ColorsPallete.red70,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
                decorationColor: ColorsPallete.red70,
              ),
            ),
            onPressed: () {},
          )
        ],
      );
    });
  }
}
