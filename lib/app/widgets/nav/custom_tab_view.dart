import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_model.dart';

class CustomTabView extends StatefulWidget {
  final List<TabItem> items;
  final bool? tabIsStack;
  final Widget? stackContent;
  final double? stackHeight;
  final bool? scrollableWithTabBar;
  final int? index;
  final Function(int index)? onIndexChanged;
  const CustomTabView({
    super.key,
    required this.items,
    this.tabIsStack = false,
    this.stackContent,
    this.stackHeight,
    this.onIndexChanged,
    this.scrollableWithTabBar = false,
    this.index,
  });

  @override
  State<CustomTabView> createState() => _CustomTabViewState();
}

class _CustomTabViewState extends State<CustomTabView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: widget.items.length, vsync: this);

    if (widget.index != null) {
      setState(() {
        _tabController.index = widget.index!;
      });
    }
    _tabController.addListener(() {
      widget.onIndexChanged!(_tabController.index);
    });
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            Positioned.fill(
              child: TabBarView(
                controller: _tabController,
                children: widget.items.map((item) => item.widget).toList(),
              ),
            ),
            Positioned(
              top: 10,
              right: 16,
              left: 16,
              child: SafeArea(
                child: tabBar(
                  textTheme: textTheme,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget tabBar({required TextTheme textTheme}) {
    return Container(
      height: 52,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16), color: ColorsPallete.grey),
      child: TabBar(
        controller: _tabController,
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                blurRadius: 5,
                offset: const Offset(0, 4),
                spreadRadius: 0,
                color: Colors.black.withOpacity(0.06))
          ],
        ),
        unselectedLabelColor: ColorsPallete.grey70,
        labelColor: ColorsPallete.green60,
        labelStyle:
            textTheme.displaySmall!.copyWith(color: ColorsPallete.green60),
        tabAlignment: TabAlignment.fill,
        tabs: widget.items
            .map((item) => Text(
                  item.text.toUpperCase(),
                  textAlign: TextAlign.center,
                ))
            .toList(),
      ),
    );
  }
}
