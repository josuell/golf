import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
// import 'package:inside_golf_mobile/assets/icons/search_icon.svg';

class SearchTextField extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;

  const SearchTextField({
    super.key,
    required this.hintText,
    this.controller,
  });

  @override
  State<SearchTextField> createState() => _SearchTextFieldState();
}

class _SearchTextFieldState extends State<SearchTextField> {
  @override
  Widget build(BuildContext context) {
    bool isFocused = false;

    return Container(
      width: double.maxFinite,
      height: 50,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color:
                isFocused == true ? ColorsPallete.blue80 : ColorsPallete.gray10,
            width: 1,
          )),
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AppIconAssets.searchIcon,
            width: 24,
            height: 24,
            fit: BoxFit.cover,
          ),
          const SizedBox(
            width: 2,
          ),
          Expanded(
            child: TextFormField(
              controller: widget.controller,
              onTap: () {
                setState(() {
                  isFocused = true;
                });
              },
              decoration: InputDecoration(
                border: InputBorder.none,
                errorBorder: InputBorder.none,
                hintText: widget.hintText,
                hintStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
                      color: ColorsPallete.blue80,
                    ),
                labelStyle: Theme.of(context).textTheme.displayMedium!.copyWith(
                      color: ColorsPallete.blue80,
                    ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
