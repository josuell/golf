import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

enum PlanType { practice, parcours, physique, autre }

class TabNav extends StatefulWidget {
  final List<Widget> tabBarViewContent;
  final bool? isAddingPlan;
  final void Function()? onAddPlan;
  final void Function()? onDeletePlan;
  final void Function()? onSaveChanges;

  const TabNav({
    super.key,
    required this.tabBarViewContent,
    this.isAddingPlan = true,
    this.onDeletePlan,
    this.onAddPlan,
    this.onSaveChanges, // Add this parameter
  });

  @override
  State<TabNav> createState() => _TabNavState();
}

class _TabNavState extends State<TabNav> with SingleTickerProviderStateMixin {
  String navigationType = "";
  late TabController tabController;
  PlanType? selectedTypePlan = PlanType.practice;

  @override
  void initState() {
    tabController = TabController(length: 4, vsync: this);
    tabController.addListener(handleTab);
    super.initState();
    navigationHandler();
  }

  @override
  void dispose() {
    tabController.removeListener(handleTab);
    tabController.dispose();
    super.dispose();
  }

  void handleTab() {
    setState(() {
      selectedTypePlan = PlanType.values[tabController.index];
    });
    navigationHandler();
  }

  void navigationHandler() {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      switch (selectedTypePlan) {
        case PlanType.practice:
          navigationType = "PRACTICE";
          break;
        case PlanType.parcours:
          navigationType = "PARCOURS";
          break;
        case PlanType.physique:
          navigationType = "PHYSIQUE";
          break;
        case PlanType.autre:
          navigationType = "AUTRE";
          break;
        default:
          navigationType = "PRACTICE";
      }
    });
  }

  void onAddHandler() {
    if (widget.isAddingPlan!) {
      if (widget.onAddPlan != null) {
        widget.onAddPlan!();
      }
    } else {
      if (widget.onAddPlan != null) {
        widget.onSaveChanges!();
      }
    }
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
                indicator: widget.isAddingPlan!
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
          child: Column(
            children: [
              const SizedBox(height: 16),
              SizedBox(
                height: MediaQuery.of(context).size.height / 2 + 150,
                child: TabBarView(
                  controller: tabController,
                  children: widget.tabBarViewContent.map((content) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: content,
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
