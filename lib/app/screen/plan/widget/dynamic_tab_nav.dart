import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/tabbar_view_content.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class DynamicTabNav extends StatefulWidget {
  final List<TabbarViewContent> tabBarViewContent;
  final Color? backgroundColor;
  final Color? selectedColor;
  final bool? showPractice;
  final bool? showParcours;
  final bool? showPhysic;
  final bool? showOthers;

  const DynamicTabNav({
    super.key,
    required this.tabBarViewContent,
    this.backgroundColor = ColorsPallete.blue10,
    this.selectedColor = ColorsPallete.white,
    this.showPractice = true,
    this.showParcours = true,
    this.showPhysic = true,
    this.showOthers = true,
  });

  @override
  State<DynamicTabNav> createState() => _DynamicTabNavState();
}

class _DynamicTabNavState extends State<DynamicTabNav>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  int index = 0;
  late List<TabbarViewContent> views;

  @override
  void initState() {
    views = widget.tabBarViewContent.where((view) => view.isVisible!).toList();
    tabController = TabController(length: views.length, vsync: this);
    super.initState();

    tabController.addListener(() {
      setState(() {
        index = tabController.index;
      });
    });
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
          ),
          child: TabBar(
            controller: tabController,
            indicator: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
              color: widget.selectedColor,
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            dividerColor: Colors.transparent,
            tabs: List.generate(
              views.length,
              (index) {
                final view = views[index];
                return Tab(
                  height: 75,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          height: 32,
                          AppIconAssets.practiceIcon,
                        ),
                        const SizedBox(
                          height: 4,
                        ),
                        Text(
                          view.title,
                          style: textTheme.displaySmall?.copyWith(
                              fontWeight: FontWeight.w800, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        Container(
          color: widget.backgroundColor,
          child: views[index],
        ),
      ],
    );
  }
}
