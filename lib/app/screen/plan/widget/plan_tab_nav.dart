import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class PlanTabNav extends StatefulWidget {
  final List<Widget> tabBarViewContent;
  final bool? isAddingPlan;
  final double? height;
  final TrainingType? selectedType;
  final bool? showSectorTitle;
  final EdgeInsetsGeometry? contentPadding;
  final void Function(TabController controller)? onInitialized;

  const PlanTabNav({
    super.key,
    required this.tabBarViewContent,
    this.isAddingPlan = true,
    this.onInitialized,
    this.height = 680,
    this.selectedType,
    this.showSectorTitle = true,
    this.contentPadding = const EdgeInsets.symmetric(horizontal: 8),
  });

  @override
  State<PlanTabNav> createState() => _PlanTabNavState();
}

class _PlanTabNavState extends State<PlanTabNav>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  TrainingType? selectedTypePlan = TrainingType.practice;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
    if (widget.selectedType != null) {
      selectedTypePlan = widget.selectedType;
    }
    widget.onInitialized!(tabController);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;

    void hanldeTab(TrainingType trainingType, int indexTabController) {
      setState(() {
        selectedTypePlan = trainingType;
        tabController.index = indexTabController;
      });
    }

    return Container(
      decoration: BoxDecoration(
        color: ColorsPallete.blue,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Visibility(
                visible: widget.showSectorTitle!,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Text(
                    word.chooseSectorGame,
                    style: textTheme.bodyLarge?.copyWith(
                      color: ColorsPallete.blue80,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              TabBar(
                controller: tabController,
                padding: EdgeInsets.zero,
                labelPadding: EdgeInsets.zero,
                indicator: widget.isAddingPlan!
                    ? const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                        color: ColorsPallete.blue,
                      )
                    : const BoxDecoration(),
                indicatorSize: TabBarIndicatorSize.label,
                dividerColor: Colors.transparent,
                tabs: [
                  Tab(
                    height: 110,
                    child: InkWell(
                      onTap: () {
                        hanldeTab(TrainingType.practice,TrainingType.values.indexOf(TrainingType.practice));
                      },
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
                              word.practice,
                              style: textTheme.displaySmall?.copyWith(
                                overflow: TextOverflow.ellipsis,
                                fontWeight:
                                    (selectedTypePlan == TrainingType.practice)
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                fontSize: 11,
                              ),
                            ),
                            Expanded(
                              child: Radio<TrainingType>(
                                value: TrainingType.practice,
                                groupValue: selectedTypePlan,
                                activeColor: ColorsPallete.blue80,
                                onChanged: (value) {
                                   hanldeTab(
                                      TrainingType.practice,
                                      TrainingType.values
                                          .indexOf(TrainingType.practice));
                                },
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  Tab(
                    height: 110,
                    child: InkWell(
                      onTap: () {
                        hanldeTab(TrainingType.parcours, TrainingType.values
                              .indexOf(TrainingType.parcours));
                      },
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
                              word.course,
                              style: textTheme.labelLarge?.copyWith(
                                overflow: TextOverflow.ellipsis,
                                fontWeight:
                                    (selectedTypePlan == TrainingType.parcours)
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                fontSize: 11,
                              ),
                            ),
                            Expanded(
                              child: Radio<TrainingType>(
                                value: TrainingType.parcours,
                                groupValue: selectedTypePlan,
                                activeColor: ColorsPallete.blue80,
                                onChanged: (value) {
                                  hanldeTab(
                                      TrainingType.parcours,
                                      TrainingType.values
                                          .indexOf(TrainingType.parcours));
                                },
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  Tab(
                    height: 110,
                    child: InkWell(
                      onTap: () {
                        hanldeTab(TrainingType.physics, TrainingType.values.indexOf(TrainingType.physics));
                   
                      },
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
                              word.physical,
                              style: textTheme.labelLarge?.copyWith(
                                overflow: TextOverflow.ellipsis,
                                fontWeight:
                                    (selectedTypePlan == TrainingType.physics)
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                fontSize: 11,
                              ),
                            ),
                            Expanded(
                              child: Radio<TrainingType>(
                                value: TrainingType.physics,
                                groupValue: selectedTypePlan,
                                activeColor: ColorsPallete.blue80,
                                onChanged: (value) {
                                  hanldeTab(
                                      TrainingType.physics,
                                      TrainingType.values
                                          .indexOf(TrainingType.physics));
                                },
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  Tab(
                    height: 110,
                    child: InkWell(
                      onTap: () {
                        hanldeTab( TrainingType.other, TrainingType.values.indexOf(TrainingType.other));
                        
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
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
                              word.others,
                              style: textTheme.labelLarge?.copyWith(
                                overflow: TextOverflow.ellipsis,
                                fontWeight:
                                    (selectedTypePlan == TrainingType.other)
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                fontSize: 11,
                              ),
                            ),
                            Expanded(
                              child: Radio<TrainingType>(
                                value: TrainingType.other,
                                groupValue: selectedTypePlan,
                                activeColor: ColorsPallete.blue80,
                                onChanged: (value) {
                                    hanldeTab(
                                      TrainingType.other,
                                      TrainingType.values
                                          .indexOf(TrainingType.other));
                                },
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: widget.height,
            child: TabBarView(
              controller: tabController,
              children: widget.tabBarViewContent.map((content) {
                return Padding(
                  padding: widget.contentPadding!,
                  child: content,
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
