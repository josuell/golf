import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class SuccessfulStatusTag extends StatelessWidget {
  final double? height;
  final double? width;
  final bool? isSuccessFul;
  final TrainingSuccessfulStatus trainingSuccessfulStatus;
  final String? text;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;

  const SuccessfulStatusTag({
    super.key,
    this.height,
    this.width,
    this.isSuccessFul,
    required this.trainingSuccessfulStatus,
    this.text = "",
    this.textStyle,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      height: 56,
      padding: padding ??
          const EdgeInsets.symmetric(
            vertical: 8,
            horizontal: 0,
          ),
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: trainingSuccessfulStatus.statusColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            trainingSuccessfulStatus.statusIcon,
            color: Colors.white,
            size: 35,
          ),
          const SizedBox(
            width: 5,
          ),
          Text(
            text!.isNotEmpty ? text! : statusString(word),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textStyle ??
                textTheme.displayLarge!.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }

  String statusString(AppLocalizations word) {
    switch (trainingSuccessfulStatus) {
      case TrainingSuccessfulStatus.success:
        return word.successful;
      case TrainingSuccessfulStatus.failed:
        return word.failed;
      case TrainingSuccessfulStatus.uncompleted:
        return word.uncompleted;
      default:
        return word.uncompleted;
    }
  }
}
