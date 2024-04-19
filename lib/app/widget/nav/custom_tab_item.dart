import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/widget/nav/custom_tab_model.dart';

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
          color: AppColors.grey,
        ),
        child: Text(
          item.text,
          style: const TextStyle(
              color: AppColors.grey60,
              fontWeight: FontWeight.bold,
              fontSize: 12.8),
        ),
      ),
    );
  }
}
