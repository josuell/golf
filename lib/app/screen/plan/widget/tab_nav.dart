import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:provider/provider.dart';

enum PlanType { practice, parcours, physique, autre }

class TabNav extends StatefulWidget {
  final List<Widget> tabBarViewContent;
  bool isAddingPlan;
  final void Function() onDeletePlan;
  
  TabNav(
      {super.key,
      required this.tabBarViewContent,
      this.isAddingPlan = true,
      required this.onDeletePlan});

  @override
  State<TabNav> createState() => _TabNavState();
}

class _TabNavState extends State<TabNav> with SingleTickerProviderStateMixin {
  String navigationType = "";
  late TabController tabController;
  PlanType? selectedTypePlan = PlanType.practice;
  int index = 0;
  // PlanType parcoursType = PlanType.parcours;
  // PlanType physiqueType = PlanType.physique;
  // PlanType autreType = PlanType.autre;

  @override
  void initState() {
    tabController = TabController(length: 4, vsync: this);
    tabController.addListener(handleTab);
    super.initState();

    tabController.addListener(() {
      setState(() {
        index = tabController.index;
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    tabController.removeListener(handleTab);
    tabController.dispose();
  }

  void handleTab() {
    setState(() {
      selectedTypePlan = PlanType.values[tabController.index];
    });
    navigationHandler();
  }

  void navigationHandler() {
    switch (selectedTypePlan) {
      case PlanType.practice:
        navigationType = "PRACTICE";
        break;
      //implement rest cases
      // case PlanType.parcours:
      //   navigationType = "PARCOURS";
      //   break;
      default:
        navigationType = "PRACTICE";
    }
    var provider = Provider.of<PlanProvider>(context, listen: false);
    provider.updateSelectedNavigation(navigationType);
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Container(
          decoration: const BoxDecoration(
            color: ColorsPallete.blue10,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.only(left: 8.0, top: 16.0, bottom: 16.0),
                child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text("Choisir votre secteur de jeu",
                        style: textTheme.bodyLarge?.copyWith(
                            color: ColorsPallete.blue80,
                            fontWeight: FontWeight.w700))),
              ),
              TabBar(
                controller: tabController,
                indicator: widget.isAddingPlan
                    ? const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                        color: ColorsPallete.blue10,
                      )
                    : const BoxDecoration(),
                indicatorSize: TabBarIndicatorSize.tab,
                tabs: [
                  Tab(
                    height: 110,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            height: 40,
                            AppIconAssets.practiceIcon,
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Text(
                            "Practice",
                            style: textTheme.labelSmall?.copyWith(
                                fontWeight: FontWeight.w800, fontSize: 11),
                          ),
                          Expanded(
                            child: Radio<PlanType>(
                                value: PlanType.practice,
                                groupValue: selectedTypePlan,
                                onChanged: (value) {
                                  setState(() {
                                    selectedTypePlan = value!;
                                    tabController.index =
                                        PlanType.values.indexOf(value);
                                  });
                                  print("value radio $selectedTypePlan");
                                }),
                          )
                        ],
                      ),
                    ),
                  ),
                  Tab(
                    height: 110,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            height: 40,
                            AppIconAssets.parcourIcon,
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Text(
                            "Parcours",
                            style: textTheme.labelLarge?.copyWith(
                                overflow: TextOverflow.ellipsis,
                                fontWeight: FontWeight.w800,
                                fontSize: 11),
                          ),
                          Expanded(
                            child: Radio(
                                value: PlanType.parcours,
                                groupValue: selectedTypePlan,
                                onChanged: (value) {
                                  setState(() {
                                    selectedTypePlan = value!;
                                    tabController.index =
                                        PlanType.values.indexOf(value);
                                  });
                                }),
                          )
                        ],
                      ),
                    ),
                  ),
                  Tab(
                    height: 110,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            height: 40,
                            AppIconAssets.physicIcon,
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Text(
                            "Physique",
                            style: textTheme.labelLarge?.copyWith(
                                overflow: TextOverflow.ellipsis,
                                fontWeight: FontWeight.w800,
                                fontSize: 11),
                          ),
                          Expanded(
                            child: Radio(
                                value: PlanType.physique,
                                groupValue: selectedTypePlan,
                                onChanged: (value) {
                                  setState(() {
                                    selectedTypePlan = value!;
                                    tabController.index =
                                        PlanType.values.indexOf(value);
                                  });
                                  print("value radio $value");
                                }),
                          )
                        ],
                      ),
                    ),
                  ),
                  Tab(
                    height: 110,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 11, bottom: 16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            height: 40,
                            AppIconAssets.others,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Text(
                            "Autres",
                            style: textTheme.labelLarge?.copyWith(
                                overflow: TextOverflow.ellipsis,
                                fontWeight: FontWeight.w800,
                                fontSize: 11),
                          ),
                          Expanded(
                            child: Radio(
                                value: PlanType.autre,
                                groupValue: selectedTypePlan,
                                onChanged: (value) {
                                  setState(() {
                                    selectedTypePlan = value!;
                                    tabController.index =
                                        PlanType.values.indexOf(value);
                                  });
                                  print("value radio $value");
                                }),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          decoration: const BoxDecoration(
              color: ColorsPallete.blue10,
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10))),
          // color: ColorsPallete.blue10,
          child: Column(
            children: [
              const SizedBox(height: 16),
              SizedBox(
                height: MediaQuery.of(context).size.height / 2,
                child: TabBarView(
                  controller: tabController,
                  children: widget.tabBarViewContent.map((widget) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: SingleChildScrollView(
                          child: Column(
                        children: [
                          widget,
                          const SizedBox(
                            height: 16,
                          ),
                          CustomButton(
                              backgroundColor: ColorsPallete.green60,
                              borderColor: ColorsPallete.green60,
                              text: Text(
                                "VALIDER MON ENTRAINEMENT",
                                style: textTheme.labelLarge!.copyWith(
                                    color: ColorsPallete.white,
                                    fontWeight: FontWeight.w700),
                              ),
                              onPressed: () {
                                // planProvider.createPlan();
                              }),
                          const SizedBox(
                            height: 24,
                          ),
                          GestureDetector(
                            onTap: () {},
                            child: Text(
                              "Supprimer le thème de travail",
                              style: textTheme.bodyMedium!.copyWith(
                                color: ColorsPallete.red70,
                                fontWeight: FontWeight.w700,
                                decoration: TextDecoration.underline,
                                decorationColor: ColorsPallete.red70,
                              ),
                            ),
                          ),
                        ],
                      )),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
