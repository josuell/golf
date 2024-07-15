import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class TabNav extends StatefulWidget {
  final List<Widget> tabBarViewContent;
  final Color? backgroundColor;
  final Color? selectedColor;
  const TabNav({
    super.key,
    required this.tabBarViewContent,
    this.backgroundColor = ColorsPallete.blue10,
    this.selectedColor = ColorsPallete.white,
  });

  @override
  State<TabNav> createState() => _TabNavState();
}

class _TabNavState extends State<TabNav> with SingleTickerProviderStateMixin {
  late TabController tabController;
  int index = 0;

  @override
  void initState() {
    tabController = TabController(length: 4, vsync: this);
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
    tabController.dispose();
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
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          color: widget.backgroundColor,
          child: Column(
            children: [
              SizedBox(child: widget.tabBarViewContent[index]),
            ],
          ),
        ),
      ],
    );
  }
}
