import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class AddPlan extends StatefulWidget {
  const AddPlan({super.key});

  @override
  State<AddPlan> createState() => _AddPlanState();
}

class _AddPlanState extends State<AddPlan> {
  @override
  Widget build(BuildContext context) {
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        "Thèmes d'entrainements",
                        style: textTheme.titleSmall!
                            .copyWith(color: ColorsPallete.blue80),
                      )),
                  const SizedBox(
                    height: 24,
                  ),
                  LabelWithDropdown(
                      dropdownList: List.generate(days.length, (i) => days[i]),
                      labelText: "Jour",
                      direction: Axis.vertical,
                      onChange: (index, labelIndex) {}),
                  const SizedBox(
                    height: 15,
                  ),
                  LabelWithDropdown(
                      dropdownList:
                          List.generate(hours.length, (i) => hours[i]),
                      labelText: "Heure",
                      direction: Axis.vertical,
                      onChange: (index, labelIndex) {}),
                  const SizedBox(
                    height: 15,
                  ),
                  LabelWithDropdown(
                      dropdownList:
                          List.generate(times.length, (i) => times[i]),
                      labelText: "Temps",
                      direction: Axis.vertical,
                      onChange: (index, labelIndex) {}),
                      const DefaultTabController(length: 3, child: Row(
                        children: [
                          TabBar(
                            tabs: [
                              Tab(
                                text: "a",
                              ),
                              Tab(
                                text: "b",
                              ),
                              Tab(
                                text: "c",
                              )
                            ],
                          ),
                        ],
                      ))
                  // DefaultTabController(
                  //   length: 3,
                  //   child: TabBar(
                  //     tabs: [
                  //       Tab(
                  //         text: "a",
                  //       ),
                  //       Tab(
                  //         text: "b",
                  //       ),
                  //       Tab(
                  //         text: "c",
                  //       )
                  //     ],
                  //   ),
                  // ),
                  // TabBarView(children: [
                  //   Text('data'),
                  //   Text('data'),
                  //   Text('data'),
                  // ])
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
