import 'package:autoscale_tabbarview/autoscale_tabbarview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class DynamicTabNav extends StatefulWidget {
  final List<Widget?> tabBarViewContent;
  final Color? backgroundColor;
  final Color? selectedColor;
  final bool? showPractice;
  final bool? showParcours;
  final bool? showPhysic;
  final bool? showOthers;
  final int? tabSelected;
  final void Function(int index)? onTap;

  const DynamicTabNav({
    super.key,
    required this.tabBarViewContent,
    this.backgroundColor = ColorsPallete.blue10,
    this.selectedColor = ColorsPallete.white,
    this.showPractice = true,
    this.showParcours = true,
    this.showPhysic = true,
    this.showOthers = true,
    this.tabSelected = 0,
    this.onTap,
  });

  @override
  State<DynamicTabNav> createState() => _DynamicTabNavState();
}

class _DynamicTabNavState extends State<DynamicTabNav> with SingleTickerProviderStateMixin {
  late TabController tabController;
  List<Widget> tabs = [];
  double borderRadius = 10;

  @override
  void initState() {
    tabController = TabController(length: tabLength(), vsync: this);
    super.initState();
  }

  int tabLength() {
    int length = 0;
    if (widget.showPractice!) {
      length++;
    }
    if (widget.showParcours!) {
      length++;
    }
    if (widget.showPhysic!) {
      length++;
    }
    if (widget.showOthers!) {
      length++;
    }
    return length;
  }

  void tabVisible(AppLocalizations word) {
    tabs = [];
    if (widget.showPractice!) {
      tabs.add(tabWidget(
        imageUrl: AppIconAssets.practiceIcon,
        title: word.practice,
      ));
    }
    if (widget.showParcours!) {
      tabs.add(tabWidget(
        imageUrl: AppIconAssets.parcourIcon,
        title: word.course,
      ));
    }
    if (widget.showPhysic!) {
      tabs.add(tabWidget(
        imageUrl: AppIconAssets.physicIcon,
        title: word.physical,
      ));
    }
    if (widget.showOthers!) {
      tabs.add(Tab(
        height: 75,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                height: 32,
                AppIconAssets.others,
                fit: BoxFit.cover,
              ),
              const SizedBox(
                height: 4,
              ),
              Text(
                word.mental,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      fontSize: 11,
                    ),
              ),
            ],
          ),
        ),
      ));
    }
  }

  Widget tabWidget({
    required String imageUrl,
    required String title,
  }) {
    return Tab(
      height: 75,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              height: 32,
              imageUrl,
            ),
            const SizedBox(
              height: 4,
            ),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 11,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;

    tabVisible(word);

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(borderRadius),
              topRight: Radius.circular(borderRadius),
            ),
          ),
          child: TabBar(
            controller: tabController,
            indicator: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(borderRadius),
                topRight: Radius.circular(borderRadius),
              ),
              color: widget.selectedColor,
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            dividerColor: Colors.transparent,
            onTap: widget.onTap,
            tabs: tabs,
          ),
        ),
        AutoScaleTabBarView(
          controller: tabController,
          physics: const NeverScrollableScrollPhysics(),
          children: List.generate(widget.tabBarViewContent.length, (index) {
            int sizeTab = widget.tabBarViewContent.length;
            return Container(
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: (index == 0 || index == sizeTab - 1) ? widget.selectedColor : widget.backgroundColor,
                  borderRadius: BorderRadius.only(
                    topLeft: (sizeTab == 1)
                        ? Radius.zero
                        : (index == sizeTab - 1)
                            ? Radius.circular(borderRadius)
                            : Radius.zero,
                    topRight: (sizeTab == 1)
                        ? Radius.zero
                        : (index == 0)
                            ? Radius.circular(borderRadius)
                            : Radius.zero,
                    bottomLeft: Radius.circular(borderRadius), // ajustez le rayon selon votre préférence
                    bottomRight: Radius.circular(borderRadius),
                  ),
                  // border: const Border.symmetric(horizontal: BorderSide(width: 1)),
                ),
                child: widget.tabBarViewContent[index]!);
          }),
        ),
      ],
    );
  }
}
