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

    return TextField(
        decoration: InputDecoration(
      filled: true,
      fillColor: ColorsPallete.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      hintText: widget.hintText,
      hintStyle: const TextStyle(
        color: ColorsPallete.blue80,
        fontSize: 12.8,
      ),
      enabledBorder: outlineInputBorder,
      focusedBorder: outlineInputBorder,
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 16, right: 2),
        child: SvgPicture.asset(AppIconAssets.searchIcon),
      ),
    ));
  }
}
