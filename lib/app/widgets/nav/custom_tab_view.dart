import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_item.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_model.dart';

class CustomTabView extends StatefulWidget {
  final List<TabItem> items;
  const CustomTabView({super.key, required this.items});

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
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(18),
          child: Container(
            padding: const EdgeInsets.all(8),
            height: 49,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: ColorsPallete.grey),
            child: TabBar(
                controller: _tabController,
                dividerColor: Colors.transparent,
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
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
                labelStyle: textTheme.displaySmall!
                    .copyWith(color: ColorsPallete.green60),
                tabs: widget.items
                    .map((item) => Text(item.text.toUpperCase()))
                    .toList()),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: widget.items.map((item) => item.widget).toList(),
          ),
        )
      ],
    );
  }
}
