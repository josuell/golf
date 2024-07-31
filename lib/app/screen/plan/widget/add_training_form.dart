import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_created_model.dart';
import 'package:inside_golf_mobile/app/models/plan/sector_plan_model.dart';
import 'package:inside_golf_mobile/app/models/plan/theme_plan_model.dart';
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
  List<String> planHoursData = [];
  List<String> sectorTitle = [];
  List<String> themeTitle = ["spin"];

  List<String> days = ["Lundi", "Mardi"];
  List<String> hours = ["9h30", "10h30"];
  List<String> times = ["30min", "60min"];

  @override
  void initState() {
    super.initState();
    planModel = PlanCreatedModel(
      date: DateTime.now(),
      duration: 1,
      navigation: widget.navigationType,
      sectorPlanModel: SectorPlanModel(
        id: 0,
        uuid: "shih",
        title: "Aucun",
        theme: [],
      ),
    );
    SchedulerBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<PlanProvider>(context, listen: false);
      getAddPlanHours();
      getSectornTheme();
      getMenuImportList();
      setState(() {
        planModel = PlanCreatedModel(
          date: DateTime.now(),
          duration: 1,
          navigation: widget.navigationType,
          sectorPlanModel: provider.sectornThemePlan.first,
          video: null,
        );
      });
    });
  }

  getAddPlanHours() async {
    var provider = Provider.of<PlanProvider>(context, listen: false);
    await provider.getPlanHours();
    planHoursData = provider.planHours.map((model) => model.duration).toList();
  }

  getSectornTheme() async {
    var provider = Provider.of<PlanProvider>(context, listen: false);
    await provider.getSectornThemeData();
    sectorTitle =
        provider.sectornThemePlan.map((sector) => sector.title).toList();
  }

  getMenuImportList() async {
    var provider = Provider.of<PlanProvider>(context, listen: false);
    await provider.getMenuImportList();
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
          planHoursData.isNotEmpty
              ? LabelWithDropdown(
                  dropdownList: planHoursData,
                  labelText: "Temps",
                  direction: Axis.vertical,
                  onChange: (index, labelIndex) {
                    print('label temps: ${planHoursData[index]}');
                    index = index + 1;
                    setState(() {
                      planModel!.setDuration(planHoursData[index]);
                    });
                    print("index temps: $index");
                  },
                )
              : Container(),
          const SizedBox(height: 14),
          planProvider.sectornThemePlan.isNotEmpty
              ? LabelWithDropdown(
                  dropdownList: planProvider.sectornThemePlan
                      .map((sector) => sector.title)
                      .toList(),
                  labelText: "Secteur",
                  direction: Axis.vertical,
                  onChange: (index, labelIndex) {
                    setState(() {
                      planModel!.setSector(
                        planProvider.sectornThemePlan[index],
                      );
                      themePlanModel.clear();
                      themePlanModel
                          .addAll(planProvider.sectornThemePlan[index].theme);
                    });
                    print("sector:${planModel!.sectorPlanModel.theme}");
                  },
                )
              : Container(),
          const SizedBox(height: 16),
          Visibility(
            visible: themePlanModel.isNotEmpty,
            child: LabelWithDropdown(
              dropdownList: themePlanModel.map((theme) => theme.title).toList(),
              labelText: "Thème",
              direction: Axis.vertical,
              onChange: (index, labelIndex) {
                setState(() {
                  planModel!.setTheme(
                    themePlanModel[index],
                  );
                });
                print("theme uuid: ${themePlanModel[index].title}");
              },
            ),
          ),
          const SizedBox(height: 16),
          Upload(
            onHandleUpload: (value) {
              print(value);
            },
            menuImportData:
                planProvider.menuImportList.map((menu) => menu).toList(),
            onCallback: (video) {
              print(video);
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
              const SizedBox(
                height: 24,
              ),
              // GestureDetector(
              //   onTap: () {},
              //   child: Text(
              //     "Supprimer le thème de travail",
              //     style: textTheme.bodyMedium!.copyWith(
              //       color: ColorsPallete.red70,
              //       fontWeight: FontWeight.w700,
              //       decoration: TextDecoration.underline,
              //       decorationColor: ColorsPallete.red70,
              //     ),
              //   ),
              // ),
            ],
          )
        ],
      );
    });
  }
}
