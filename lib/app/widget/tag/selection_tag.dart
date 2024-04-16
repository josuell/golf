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
  bool isSelected = false;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: () {
        setState(() {
          isSelected = !isSelected;
        });
      },
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.blue80 : AppColors.grey,
          ),
          color: isSelected ? AppColors.grey : Colors.white,
        ),
        child: Center(
          child: Text(
            widget.text,
            style: textTheme.displayMedium!.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.blue80,
            ),
          ),
        ),
      ),
    );
  }
}
