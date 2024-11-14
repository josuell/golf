import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/text_field_utils.dart';

class ExpandedTextField extends StatefulWidget {
  final String labelText;
  final String hintText;
  final double? size;
  final Color? hintColor;
  final String? initialValue;
  final Color? textColor;
  final Color? backgroundColor;
  final TextInputType? inputType;
  final TextInputAction? inputAction;
  final TextStyle? labelStyle;
  final TextStyle? textStyle;
  final bool? obscureText;
  final bool? enableInput;
  final Widget? suffixIcon;
  final void Function(String value)? onChange;
  final void Function(String value)? onSubmit;
  final TextEditingController? controller;
  final List<TextInputFormatter>? inputFormateurs;
  final EdgeInsets? contentPadding;
  final double? height;
  final Color? dividerColor;
  final bool? addDivider;
  final bool? isEditableMode;

  const ExpandedTextField({
    Key? key,
    required this.labelText,
    required this.hintText,
    this.hintColor,
    this.textColor = ColorsPallete.blue80,
    this.backgroundColor = Colors.white,
    this.size,
    this.inputType,
    this.obscureText = false,
    this.onChange,
    this.enableInput = true,
    this.controller,
    this.onSubmit,
    this.inputAction,
    this.inputFormateurs,
    this.contentPadding = const EdgeInsets.all(16),
    this.suffixIcon,
    this.height = 50,
    this.dividerColor,
    this.addDivider = true,
    this.isEditableMode = false,
    this.initialValue = "",
    this.labelStyle,
    this.textStyle,
  }) : super(key: key);

  @override
  State<ExpandedTextField> createState() => _ExpandedTextFieldState();
}

class _ExpandedTextFieldState extends State<ExpandedTextField> {
  bool passwordVisible = true;
  InputFormType inputFormType = InputFormType.normal;
  String errorMessage = "";
  Map<InputFormType, String>? validatorValue;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return SizedBox(
      height: widget.height,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    widget.labelText,
                    style: widget.labelStyle ?? textTheme.displayMedium,
                  ),
                ),
                Expanded(
                  child: !widget.isEditableMode!
                      ? Text(
                          widget.initialValue!,
                          textAlign: TextAlign.end,
                          style: widget.textStyle ?? textTheme.displayMedium,
                        )
                      : TextFormField(
                          controller: widget.controller,
                          textAlign: TextAlign.end,
                          initialValue: widget.initialValue,
                          onFieldSubmitted: (value) {
                            if (widget.onSubmit != null) {
                              widget.onSubmit!(value);
                            }
                          },
                          onChanged: (value) {
                            if (widget.onChange != null) {
                              widget.onChange!(value);
                            }
                          },
                          keyboardType: widget.inputType ?? TextInputType.text,
                          obscureText: widget.obscureText! ? passwordVisible : widget.obscureText!,
                          enabled: widget.enableInput,
                          style: widget.textStyle ?? textTheme.displayMedium,
                          inputFormatters: widget.inputFormateurs ?? [],
                          cursorColor: ColorsPallete.blue80,
                          decoration: InputDecoration(
                            border: InputBorder.none,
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
                                              AppIconAssets.eyeSlashIcon,
                                            )
                                          : Image.asset(
                                              AppIconAssets.eyeIcon,
                                            ),
                                    ),
                                  )
                                : (widget.suffixIcon),
                            hintText: widget.hintText,
                            hintStyle: textTheme.displayMedium!.copyWith(
                              color: widget.hintColor ?? ColorsPallete.gray70,
                              fontSize: 12,
                            ),
                          ),
                        ),
                ),
              ],
            ),
          ),
          Visibility(
            visible: widget.addDivider!,
            child: Divider(
              color: widget.dividerColor ?? ColorsPallete.gray30,
              height: 1,
            ),
          )
        ],
      ),
    );
  }
}
