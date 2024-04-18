import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/widget/nav/custom_tab_item.dart';
import 'package:inside_golf_mobile/app/widget/nav/custom_tab_model.dart';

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
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16), color: AppColors.grey70),
          child: TabBar(
              controller: _tabController,
              dividerColor: Colors.transparent,
              indicatorSize: TabBarIndicatorSize.tab,
              tabs: widget.items.map((item) => CustomTab(item: item)).toList()),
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
