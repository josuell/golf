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
  final PlanTrainingType? selectedType;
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
  PlanTrainingType? selectedTypePlan = PlanTrainingType.practice;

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

    void hanldeTab(PlanTrainingType trainingType, int indexTabController) {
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
                        hanldeTab(
                            PlanTrainingType.practice,
                            PlanTrainingType.values
                                .indexOf(PlanTrainingType.practice));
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
                                fontWeight: (selectedTypePlan ==
                                        PlanTrainingType.practice)
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                fontSize: 11,
                              ),
                            ),
                            Expanded(
                              child: Radio<PlanTrainingType>(
                                value: PlanTrainingType.practice,
                                groupValue: selectedTypePlan,
                                activeColor: ColorsPallete.blue80,
                                onChanged: (value) {
                                  hanldeTab(
                                      PlanTrainingType.practice,
                                      PlanTrainingType.values
                                          .indexOf(PlanTrainingType.practice));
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
                        hanldeTab(
                            PlanTrainingType.parcours,
                            PlanTrainingType.values
                                .indexOf(PlanTrainingType.parcours));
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
                                fontWeight: (selectedTypePlan ==
                                        PlanTrainingType.parcours)
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                fontSize: 11,
                              ),
                            ),
                            Expanded(
                              child: Radio<PlanTrainingType>(
                                value: PlanTrainingType.parcours,
                                groupValue: selectedTypePlan,
                                activeColor: ColorsPallete.blue80,
                                onChanged: (value) {
                                  hanldeTab(
                                      PlanTrainingType.parcours,
                                      PlanTrainingType.values
                                          .indexOf(PlanTrainingType.parcours));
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
                        hanldeTab(
                            PlanTrainingType.physics,
                            PlanTrainingType.values
                                .indexOf(PlanTrainingType.physics));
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
                                fontWeight: (selectedTypePlan ==
                                        PlanTrainingType.physics)
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                fontSize: 11,
                              ),
                            ),
                            Expanded(
                              child: Radio<PlanTrainingType>(
                                value: PlanTrainingType.physics,
                                groupValue: selectedTypePlan,
                                activeColor: ColorsPallete.blue80,
                                onChanged: (value) {
                                  hanldeTab(
                                      PlanTrainingType.physics,
                                      PlanTrainingType.values
                                          .indexOf(PlanTrainingType.physics));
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
                        hanldeTab(
                            PlanTrainingType.other,
                            PlanTrainingType.values
                                .indexOf(PlanTrainingType.other));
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
                                    (selectedTypePlan == PlanTrainingType.other)
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                fontSize: 11,
                              ),
                            ),
                            Expanded(
                              child: Radio<PlanTrainingType>(
                                value: PlanTrainingType.other,
                                groupValue: selectedTypePlan,
                                activeColor: ColorsPallete.blue80,
                                onChanged: (value) {
                                  hanldeTab(
                                      PlanTrainingType.other,
                                      PlanTrainingType.values
                                          .indexOf(PlanTrainingType.other));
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
              physics: const NeverScrollableScrollPhysics(),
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
