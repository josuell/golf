import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/constants/app_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/utils/text_field_utils.dart';

class CustomTextField extends StatefulWidget {
  final String? labelText;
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
  final Map<InputFormType, String>? Function(String?) validator;
  final void Function(String value) onChange;
  final void Function(String value)? onSubmit;
  final TextEditingController? controller;
  final int? maxLines;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormateurs;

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
    this.inputFormateurs,
    this.maxLength,
    this.labelText = "",
  }) : super(key: key);

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool passwordVisible = true;
  InputFormType inputFormType = InputFormType.normal;
  String errorMessage = "";
  Map<InputFormType, String>? validatorValue;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Visibility(
          visible: widget.labelText!.isNotEmpty,
          child: Text(
            widget.labelText!,
            style: textTheme.displayMedium!.copyWith(color: AppColors.darkBlue),
          ),
        ),
        const SizedBox(
          height: 5,
        ),
        TextFormField(
          controller: widget.controller,
          maxLines: widget.maxLines,
          scrollPhysics: const BouncingScrollPhysics(),
          validator: (value) {
            validatorValue = widget.validator(value);
            if (validatorValue != null) {
              setState(() {
                inputFormType = validatorValue!.keys.first;
                errorMessage = validatorValue!.values.first;
              });
            }
            return null;
          },
          onFieldSubmitted: (value) {
            if (widget.onSubmit != null) {
              widget.onSubmit!(value);
            }
          },
          onChanged: (value) => widget.onChange(value),
          keyboardType: widget.inputType ?? TextInputType.text,
          obscureText:
              widget.obscureText! ? passwordVisible : widget.obscureText!,
          enabled: widget.enableInput,
          style: textTheme.displayMedium!,
          inputFormatters: widget.inputFormateurs ?? [],
          cursorColor: AppColors.darkBlue,
          decoration: InputDecoration(
            suffixIcon: widget.obscureText!
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        passwordVisible = !passwordVisible;
                      });
                    },
                    icon: SizedBox(
                      height: 16,
                      width: 16,
                      child: passwordVisible
                          ? Image.asset(
                              AppAssets.eyeIcon,
                            )
                          : Image.asset(
                              AppAssets.eyeIcon,
                            ),
                    ),
                  )
                : (widget.suffixIcon),
            hintText: widget.hintText,
            hintStyle:
                textTheme.displayMedium!.copyWith(color: AppColors.greyAccent),
            border: OutlineInputBorder(
              borderSide: const BorderSide(
                width: 1,
                style: BorderStyle.solid,
                color: AppColors.lightGrey,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: 1,
                style: BorderStyle.solid,
                color: TextFieldUtils.inputFormColor(inputFormType),
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                width: 1,
                style: BorderStyle.solid,
                color: AppColors.lightGrey,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            error: inputFormType != InputFormType.normal
                ? Row(
                    children: [
                      Icon(
                        TextFieldUtils.inputFormIcon(inputFormType),
                        size: 12.8,
                        color: TextFieldUtils.inputFormColor(inputFormType),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Text(
                        errorMessage,
                        style: textTheme.displaySmall!.copyWith(
                          color: TextFieldUtils.inputFormColor(inputFormType),
                        ),
                      ),
                    ],
                  )
                : null,
            disabledBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                width: 1,
                style: BorderStyle.solid,
                color: AppColors.lightGrey,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                width: 1,
                style: BorderStyle.solid,
                color: AppColors.darkBlue,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            contentPadding: const EdgeInsets.all(16),
            isDense: true,
            filled: true,
            fillColor: Colors.white,
          ),
        ),
      ],
    );
  }
}
