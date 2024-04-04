import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';

class SelectionTag extends StatefulWidget {
  final String text;
  const SelectionTag({
    super.key,
    required this.text,
  });

  @override
  State<SelectionTag> createState() => _SelectionTagState();
}

class _SelectionTagState extends State<SelectionTag> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Chip(
      label: Text(
        widget.text,
        style: textTheme.displayMedium!.copyWith(
          fontWeight: FontWeight.bold,
          color: AppColors.darkBlue,
        ),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      side: const BorderSide(
        color: AppColors.lightGrey,
      ),
      backgroundColor: AppColors.darkBlue,
    );
  }
}
