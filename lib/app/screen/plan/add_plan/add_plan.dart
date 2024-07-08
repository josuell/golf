import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/add_plan_provider.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/date_time_picker.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/tab_nav.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/upload.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:provider/provider.dart';

class AddPlan extends StatefulWidget {
  const AddPlan({super.key});

  @override
  State<AddPlan> createState() => _AddPlanState();
}

class _AddPlanState extends State<AddPlan> with SingleTickerProviderStateMixin {
  TabController? tabController;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  List<String> planHoursData = [];
  List<String> sectorTitle = [];
  List<String> themeTitle = ["spin"];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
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
    var provider = Provider.of<AddPlanProvider>(context, listen: false);
    await provider.getPlanHours();
    planHoursData = provider.planHours.map((model) => model.duration).toList();
  }

  getSectornTheme() async {
    var provider = Provider.of<AddPlanProvider>(context, listen: false);
    await provider.getSectornThemeData();
    sectorTitle =
        provider.sectornThemePlan.map((sector) => sector.title).toList();
    print("sector title: ${provider.sectornThemePlan}");
  }

  getMenuImportList() async {
    var provider = Provider.of<AddPlanProvider>(context, listen: false);
    await provider.getMenuImportList();
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    List<String> days = ["Lundi", "Mardi"];
    List<String> hours = ["9h30", "10h30"];
    List<String> times = ["30min", "60min"];

    void handleDateChanged(DateTime? date) {
      setState(() {
        selectedDate = date;
      });
      print("Selected date: $selectedDate");
    }

    void handleTimeChanged(TimeOfDay? time) {
      setState(() {
        selectedTime = time;
      });
      print("Selected time: $selectedTime");
    }

    return Consumer<AddPlanProvider>(
      builder: (context, addPlanProvider, child) {
        return LoaderWrapper(
          isLoading: addPlanProvider.isLoading,
          child: Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  const CustomAppBar(title: "Ajouter un entrainement"),
                  const SizedBox(height: 32),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                "Thèmes d'entrainements",
                                style: textTheme.titleSmall!.copyWith(
                                  color: ColorsPallete.blue80,
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                            DateTimePicker(
                              onDateChanged: handleDateChanged,
                              onTimeChanged: handleTimeChanged,
                            ),
                            const SizedBox(height: 15),
                            planHoursData.isNotEmpty
                                ? LabelWithDropdown(
                                    dropdownList: planHoursData,
                                    labelText: "Temps",
                                    direction: Axis.vertical,
                                    onChange: (index, labelIndex) {},
                                  )
                                : Container(),
                            const SizedBox(height: 24),
                            TabNav(
                              tabBarViewContent: [
                                Column(
                                  children: [
                                    addPlanProvider.sectornThemePlan.isNotEmpty
                                        ? LabelWithDropdown(
                                            dropdownList: addPlanProvider
                                                .sectornThemePlan
                                                .map((sector) => sector.title)
                                                .toList(),
                                            labelText: "Secteur",
                                            direction: Axis.vertical,
                                            onChange: (index, labelIndex) {
                                              addPlanProvider
                                                  .updateThemes(index);
                                            },
                                          )
                                        : Container(),
                                    const SizedBox(height: 16),
                                    addPlanProvider.themes.isNotEmpty
                                        ? LabelWithDropdown(
                                            dropdownList: addPlanProvider.themes
                                                .map((theme) => theme.title)
                                                .toList(),
                                            labelText: "Thème",
                                            direction: Axis.vertical,
                                            onChange: (index, labelIndex) {},
                                          )
                                        : Container(),
                                    const SizedBox(height: 16),
                                    Upload(
                                      onHandleUpload: (value) {
                                        print(value);
                                      },
                                      menuImportData: addPlanProvider
                                          .menuImportList
                                          .map((menu) => menu.title)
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
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
