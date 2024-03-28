import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';

class CustomTextField extends StatefulWidget {
  final String hintText;
  final double? size;
  final double? iconSize;
  final bool? showPrefixIcon;
  final Widget? suffixIcon;
  final Color? hintColor;
  final Color? textColor;
  final Color? backgroundColor;
  final TextInputType? inputType;
  final TextInputAction? inputAction;
  final bool? obscureText;
  final bool? enableInput;
  final String? Function(String?) validator;
  final void Function(String value) onChange;
  final void Function(String value)? onSubmit;
  final TextEditingController? controller;
  final int? maxLines;

  const CustomTextField({
    Key? key,
    required this.hintText,
    this.hintColor,
    this.textColor = Colors.black,
    this.backgroundColor = Colors.white,
    this.size,
    this.inputType,
    this.obscureText = false,
    required this.onChange,
    this.suffixIcon,
    this.enableInput = true,
    required this.validator,
    this.controller,
    this.iconSize,
    this.showPrefixIcon = true,
    this.onSubmit,
    this.inputAction,
    this.maxLines = 1,
  }) : super(key: key);

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool passwordVisible = true;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return TextFormField(
      controller: widget.controller,
      maxLines: widget.maxLines,
      scrollPhysics: const BouncingScrollPhysics(),
      validator: (value) {
        return widget.validator(value);
      },
      onFieldSubmitted: (value) {
        if (widget.onSubmit != null) {
          widget.onSubmit!(value);
        }
      },
      onChanged: (value) => widget.onChange(value),
      keyboardType: widget.inputType ?? TextInputType.text,
      obscureText: widget.obscureText! ? passwordVisible : widget.obscureText!,
      enabled: widget.enableInput,
      style: textTheme.displayMedium!,
      decoration: InputDecoration(
        suffixIcon: widget.obscureText!
            ? IconButton(
                onPressed: () {
                  setState(() {
                    passwordVisible = !passwordVisible;
                  });
                },
                icon: passwordVisible
                    ? Image.asset(
                        AppAssets.eyeIcon,
                      )
                    : Image.asset(
                        AppAssets.eyeIcon,
                      ))
            : (widget.suffixIcon),
        hintText: widget.hintText,
        hintStyle:
            textTheme.displayMedium!.copyWith(color: AppColors.greyAccent),
        border: OutlineInputBorder(
          borderSide: const BorderSide(
              width: 0.8,
              style: BorderStyle.solid,
              color: AppColors.greyAccent),
          borderRadius: BorderRadius.circular(16),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
              width: 0.8, style: BorderStyle.solid, color: Colors.red),
          borderRadius: BorderRadius.circular(16),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
              width: 0.8,
              style: BorderStyle.solid,
              color: AppColors.greyAccent),
          borderRadius: BorderRadius.circular(16),
        ),
        contentPadding: const EdgeInsets.all(14),
        isDense: true,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
