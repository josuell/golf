import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
// import 'package:inside_golf_mobile/assets/icons/search_icon.svg';

class SearchTextField extends StatefulWidget {
  final String hintText;

  const SearchTextField({super.key, required this.hintText});

  @override
  State<SearchTextField> createState() => _SearchTextFieldState();
}

class _SearchTextFieldState extends State<SearchTextField> {
  @override
  Widget build(BuildContext context) {
    // TextTheme textTheme = Theme.of(context).textTheme;
    BorderRadius borderRadius = BorderRadius.circular(26.0);
    BorderSide borderSide = const BorderSide(
      color: ColorsPallete.grey10,
    );
    OutlineInputBorder outlineInputBorder =
        OutlineInputBorder(borderRadius: borderRadius, borderSide: borderSide);

    return Container(
      width: double.maxFinite,
      height: 38,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: ColorsPallete.grey10,
            width: 1,
          )),
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 7,
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            AppIconAssets.searchIcon,
            width: 24,
            height: 24,
            fit: BoxFit.cover,
          )
        ],
      ),
    );
  }
}
