import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_model.dart';

class CustomTabView extends StatefulWidget {
  final TabController controller;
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
    required this.controller,
  });

  @override
  State<CustomTabView> createState() => _CustomTabViewState();
}

class _CustomTabViewState extends State<CustomTabView> {
  @override
  void initState() {
    super.initState();
    if (widget.index != null) {
      setState(() {
        widget.controller.index = widget.index!;
      });
    }
    widget.controller.addListener(() {
      widget.onIndexChanged!(widget.controller.index);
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
                controller: widget.controller,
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
        controller: widget.controller,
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
              color: Colors.black.withOpacity(0.06),
            )
          ],
        ),
        unselectedLabelColor: ColorsPallete.grey70,
        labelColor: ColorsPallete.green60,
        labelStyle: textTheme.displaySmall!.copyWith(
          fontSize: 11,
          color: ColorsPallete.green60,
          fontWeight: FontWeight.bold,
        ),
        tabAlignment: TabAlignment.fill,
        tabs: widget.items
            .map(
              (item) => Text(
                item.text.toUpperCase(),
                textAlign: TextAlign.center,
              ),
            )
            .toList(),
      ),
    );
  }
}
