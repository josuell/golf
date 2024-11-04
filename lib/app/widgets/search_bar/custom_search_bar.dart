import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: CustomTextField(
        hintColor: ColorsPallete.blue80,
        hintText: word.programsHint,
        onChange: (value) {
          // setState(() {
          //   searchCustomCategory(value);
          // });
        },
        validator: (validator) => null,
        prefixIcon: Container(
          margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
          padding: const EdgeInsets.all(5),
          height: 38,
          width: 38,
          child: SvgPicture.asset(
            AppIconAssets.searchIcon,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
