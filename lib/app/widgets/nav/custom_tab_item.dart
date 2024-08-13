import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_model.dart';

class CustomTab extends StatelessWidget {
  final TabItem item;
  const CustomTab({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Tab(
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: ColorsPallete.grey,
        ),
        child: Text(
          item.text,
          style: const TextStyle(
            color: ColorsPallete.grey60,
            fontWeight: FontWeight.bold,
            fontSize: 12.8,
          ),
        ),
      ),
    );
  }
}
