import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';

class TextFieldUtils {
  static Color inputFormColor(InputFormType type) {
    switch (type) {
      case InputFormType.error:
        return AppColors.red;
      case InputFormType.warning:
        return AppColors.gold;
      case InputFormType.success:
        return AppColors.green;
      case InputFormType.normal:
        return AppColors.green;
    }
  }

  static IconData inputFormIcon(InputFormType type) {
    switch (type) {
      case InputFormType.error:
        return FontAwesomeIcons.circleExclamation;
      case InputFormType.warning:
        return FontAwesomeIcons.circleExclamation;
      case InputFormType.success:
        return FontAwesomeIcons.solidCircleCheck;
      case InputFormType.normal:
        return FontAwesomeIcons.solidCircleCheck;
    }
  }
}

enum InputFormType { normal, error, warning, success }
