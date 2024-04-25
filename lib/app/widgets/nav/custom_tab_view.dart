import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_item.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_model.dart';

class CustomTabView extends StatefulWidget {
  final List<TabItem> items;
  final bool? tabIsStack;
  final Widget? stackContent;
  final double? stackHeight;
  final Function(int index)? onIndexChanged;
  const CustomTabView({
    super.key,
    required this.items,
    this.tabIsStack = false,
    this.stackContent,
    this.stackHeight,
    this.onIndexChanged,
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
    _tabController.addListener(() {
      widget.onIndexChanged!(_tabController.index);
    });
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        top: !widget.tabIsStack!,
        child: Column(
          children: [
            widget.tabIsStack == true
                ? SizedBox(
                    height: widget.stackHeight,
                    child: Stack(
                      children: [
                        SizedBox(
                            height: widget.stackHeight,
                            child: widget.stackContent!),
                        tabBar(textTheme: textTheme)
                      ],
                    ),
                  )
                : tabBar(textTheme: textTheme),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: widget.items.map((item) => item.widget).toList(),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget tabBar({required TextTheme textTheme}) {
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: 18, vertical: widget.tabIsStack == true ? 40 : 18),
      child: Container(
        padding: const EdgeInsets.all(8),
        height: 49,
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
                ]),
            unselectedLabelColor: ColorsPallete.grey70,
            labelColor: ColorsPallete.green60,
            labelStyle:
                textTheme.displaySmall!.copyWith(color: ColorsPallete.green60),
            tabs: widget.items
                .map((item) => Text(item.text.toUpperCase()))
                .toList()),
      ),
    );
  }
}
