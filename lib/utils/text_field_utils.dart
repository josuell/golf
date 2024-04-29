import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class TextFieldUtils {
  static RegExp passwordRegExp =
      RegExp(r"^(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}$");

  static Color inputFormColor(InputFormType type) {
    switch (type) {
      case InputFormType.error:
        return ColorsPallete.red40;
      case InputFormType.warning:
        return ColorsPallete.orange60;
      case InputFormType.success:
        return ColorsPallete.green60;
      case InputFormType.normal:
        return ColorsPallete.green60;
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
