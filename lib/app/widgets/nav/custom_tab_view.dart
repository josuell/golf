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
  final double? marginTop;
  final Widget? topWidget;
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
    this.marginTop = 0,
    this.topWidget,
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
      if (widget.onIndexChanged != null) {
        widget.onIndexChanged!(widget.controller.index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            Positioned(
              top: widget.marginTop,
              right: 0,
              left: 0,
              bottom: 0,
              child: Column(
                children: [
                  widget.topWidget != null ? widget.topWidget! : const SizedBox(),
                  Expanded(
                    child: TabBarView(
                      controller: widget.controller,
                      children: widget.items.map((item) => item.widget).toList(),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 16,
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
        borderRadius: BorderRadius.circular(16),
        color: ColorsPallete.gray,
      ),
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
        unselectedLabelColor: ColorsPallete.gray70,
        labelColor: ColorsPallete.green60,
        labelStyle: textTheme.displaySmall!.copyWith(
          fontSize: 11,
          color: ColorsPallete.green60,
          fontWeight: FontWeight.bold,
        ),
        tabAlignment: TabAlignment.fill,
        tabs: widget.items
            .map(
              (item) => SizedBox(
                width: double.maxFinite,
                height: double.maxFinite,
                child: Center(
                  child: Text(
                    item.text.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
