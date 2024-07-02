import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/tab_nav.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class AddPlan extends StatefulWidget {
  const AddPlan({super.key});

  @override
  State<AddPlan> createState() => _AddPlanState();
}

class _AddPlanState extends State<AddPlan> with SingleTickerProviderStateMixin {
  TabController? tabController;

  @override
  void initState() {
    tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    tabController?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    FilePickerResult? result;
    TextTheme textTheme = Theme.of(context).textTheme;
    List<String> days = ["Lundi", "Mardi"];
    List<String> hours = ["9h30", "10h30"];
    List<String> times = ["30min", "60min"];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const CustomAppBar(title: "Ajouter un entrainement"),
            const SizedBox(
              height: 32,
            ),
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
                          style: textTheme.titleSmall!
                              .copyWith(color: ColorsPallete.blue80),
                        ),
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      LabelWithDropdown(
                        dropdownList:
                            List.generate(days.length, (i) => days[i]),
                        labelText: "Jour",
                        direction: Axis.vertical,
                        onChange: (index, labelIndex) {},
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      LabelWithDropdown(
                        dropdownList:
                            List.generate(hours.length, (i) => hours[i]),
                        labelText: "Heure",
                        direction: Axis.vertical,
                        onChange: (index, labelIndex) {},
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      LabelWithDropdown(
                        dropdownList:
                            List.generate(times.length, (i) => times[i]),
                        labelText: "Temps",
                        direction: Axis.vertical,
                        onChange: (index, labelIndex) {},
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      Container(
                        constraints: BoxConstraints(
                          maxHeight: MediaQuery.of(context).size.height,
                        ),
                        child: TabNav(
                          tabBarViewContent: [
                            Column(
                              children: [
                                LabelWithDropdown(
                                  dropdownList: List.generate(
                                      days.length, (i) => days[i]),
                                  labelText: "Secteur",
                                  direction: Axis.vertical,
                                  onChange: (index, labelIndex) {},
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                LabelWithDropdown(
                                  dropdownList: List.generate(
                                      days.length, (i) => days[i]),
                                  labelText: "Thème",
                                  direction: Axis.vertical,
                                  onChange: (index, labelIndex) {},
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                Container(
                                  decoration: BoxDecoration(
                                      color: ColorsPallete.blue80,
                                      borderRadius: BorderRadius.circular(16)),
                                  child: Padding(
                                    padding: const EdgeInsets.all(40.0),
                                    child: Column(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.all(
                                              8), // Adjust the padding as needed
                                          decoration: const BoxDecoration(
                                            color:
                                                Colors.green, // Background color
                                            shape:
                                                BoxShape.circle, // Circular shape
                                          ),
                                          child: const Icon(
                                            Icons.add,
                                            color: Colors.black, // Icon color
                                          ),
                                        ),
                                        Text(
                                          "Importer une vidéo",
                                          style: textTheme.labelLarge?.copyWith(
                                              color: ColorsPallete.white),
                                        )
                                      ],
                                    ),
                                  ),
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
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
