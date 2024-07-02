import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class TabNav extends StatefulWidget {
  final List<Widget> tabBarViewContent;

  const TabNav({super.key, required this.tabBarViewContent});

  @override
  State<TabNav> createState() => _TabNavState();
}

class _TabNavState extends State<TabNav> with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    tabController = TabController(length: 4, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: const BoxDecoration(
                color: ColorsPallete.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
              ),
              child: TabBar(
                controller: tabController,
                indicator: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),
                  color: ColorsPallete.blue10,
                ),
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
                            style: textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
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
                            ),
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
                            ),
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
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              color: ColorsPallete.blue10,
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  SizedBox(
                    height: MediaQuery.of(context).size.height - 250,
                    child: TabBarView(
                      controller: tabController,
                      children: widget.tabBarViewContent.map((widget) {
                        return SingleChildScrollView(
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 8),
                            child: widget,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
