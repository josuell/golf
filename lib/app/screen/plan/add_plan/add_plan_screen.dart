import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_created_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/plan_added_list.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/date_time_picker.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/plan_added_card.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/tab_nav.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/upload.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AddPlanScreen extends StatefulWidget {
  final String navigationType;
  final bool isEditing;
  final int? editingIndex;

  const AddPlanScreen(
      {super.key,
      this.navigationType = '',
      this.isEditing = false,
      this.editingIndex});

  @override
  State<AddPlanScreen> createState() => _AddPlanScreenState();
}

class _AddPlanScreenState extends State<AddPlanScreen>
    with SingleTickerProviderStateMixin {
  TabController? tabController;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  List<String> planHoursData = [];
  List<String> sectorTitle = [];
  List<String> themeTitle = ["spin"];

  List<String> days = ["Lundi", "Mardi"];
  List<String> hours = ["9h30", "10h30"];
  List<String> times = ["30min", "60min"];

  late List<PlanCreatedModel> plan;

  @override
  void initState() {
    super.initState();

    final provider = Provider.of<PlanProvider>(context, listen: false);
    tabController = TabController(length: 3, vsync: this);

    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      if (widget.isEditing) {
        provider.setEditingPlan(widget.editingIndex!);
      }
      getAddPlanHours();
      getSectornTheme();
      getMenuImportList();
    });
  }

  @override
  void dispose() {
    super.dispose();
    tabController?.dispose();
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
    var provider = Provider.of<PlanProvider>(context, listen: false);
    setState(() {
      selectedDate = dateTime;
    });
    provider.updateSelectedDate(selectedDate!);
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;

    print("isediting? ${widget.isEditing}");

    return Consumer<PlanProvider>(
      builder: (context, planProvider, child) {
        return LoaderWrapper(
          isLoading: planProvider.isLoading,
          child: Scaffold(
            body: SafeArea(
              child: Stack(
                children: [
                  Column(
                    children: [
                      CustomAppBar(title: word.addTraining),
                      Expanded(
                        child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 24),
                                TabNav(
                                  isAddingPlan: !widget.isEditing,
                                  onSaveChanges: () {
                                    planProvider.savePlan();
                                    Navigator.of(context).pushReplacement(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                PlanAddedList()));
                                  },
                                  onAddPlan: () {
                                    planProvider.savePlan();
                                    Navigator.of(context).pushReplacement(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                PlanAddedList()));
                                  },
                                  onDeletePlan: () {},
                                  tabBarViewContent: [
                                    Column(
                                      children: [
                                        DateTimePicker(
                                          onDateTimeChanged: handleDateChanged,
                                        ),
                                        const SizedBox(height: 15),
                                        planHoursData.isNotEmpty
                                            ? LabelWithDropdown(
                                                dropdownList: planHoursData,
                                                labelText: "Temps",
                                                direction: Axis.vertical,
                                                onChange: (index, labelIndex) {
                                                  print(
                                                      'label temps: ${planHoursData[index]}');
                                                  index = index + 1;
                                                  planProvider
                                                      .updateSelectedDuration(
                                                          index,
                                                          planHoursData[index]);
                                                  print("index temps: $index");
                                                },
                                              )
                                            : Container(),
                                        const SizedBox(height: 14),
                                        planProvider.sectornThemePlan.isNotEmpty
                                            ? LabelWithDropdown(
                                                dropdownList: planProvider
                                                    .sectornThemePlan
                                                    .map((sector) =>
                                                        sector.title)
                                                    .toList(),
                                                labelText: "Secteur",
                                                direction: Axis.vertical,
                                                onChange: (index, labelIndex) {
                                                  planProvider
                                                      .updateThemes(index);

                                                  planProvider
                                                      .updateSelectedSector(
                                                          planProvider
                                                              .sectornThemePlan[
                                                                  index]
                                                              .uuid,
                                                          planProvider
                                                              .sectornThemePlan[
                                                                  index]
                                                              .title);
                                                  print(
                                                      "sector title: ${planProvider.sectornThemePlan[index].title}");
                                                },
                                              )
                                            : Container(),
                                        const SizedBox(height: 16),
                                        planProvider.themes.isNotEmpty
                                            ? LabelWithDropdown(
                                                dropdownList: planProvider
                                                    .themes
                                                    .map((theme) => theme.title)
                                                    .toList(),
                                                labelText: "Thème",
                                                direction: Axis.vertical,
                                                onChange: (index, labelIndex) {
                                                  planProvider
                                                      .updateSelectedTheme(
                                                          planProvider
                                                              .themes[index]
                                                              .uuid,
                                                          planProvider
                                                              .themes[index]
                                                              .title);
                                                  print(
                                                      "theme uuid: ${planProvider.themes[index].title}");
                                                },
                                              )
                                            : Container(),
                                        const SizedBox(height: 16),
                                        Upload(
                                          onHandleUpload: (value) {
                                            print(value);
                                          },
                                          menuImportData: planProvider
                                              .menuImportList
                                              .map((menu) => menu)
                                              .toList(),
                                        )
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        LabelWithDropdown(
                                          dropdownList: List.generate(
                                              days.length, (i) => days[i]),
                                          labelText: "Jour",
                                          direction: Axis.vertical,
                                          onChange: (index, labelIndex) {},
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        LabelWithDropdown(
                                          dropdownList: List.generate(
                                              days.length, (i) => days[i]),
                                          labelText: "Jour",
                                          direction: Axis.vertical,
                                          onChange: (index, labelIndex) {},
                                        ),
                                      ],
                                    ),
                                    Column(
                                      children: [
                                        LabelWithDropdown(
                                          dropdownList: List.generate(
                                              days.length, (i) => days[i]),
                                          labelText: "Jour",
                                          direction: Axis.vertical,
                                          onChange: (index, labelIndex) {},
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            )),
                      )
                    ],
                  ),
                  Positioned(
                      bottom: 6,
                      left: 15,
                      right: 15,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 24),
                        decoration: BoxDecoration(
                            color: ColorsPallete.white,
                            borderRadius: BorderRadius.circular(8)),
                        child: CustomButton(
                            backgroundColor: ColorsPallete.green60,
                            borderColor: ColorsPallete.green60,
                            text: Text(
                              "VALIDER MON PLANNING",
                              style: textTheme.labelLarge!.copyWith(
                                  color: ColorsPallete.white,
                                  fontWeight: FontWeight.w700),
                            ),
                            onPressed: () {
                              planProvider.createPlan();
                            }),
                      ))
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
