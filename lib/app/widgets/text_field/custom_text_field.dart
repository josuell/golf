import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/text_field_utils.dart';

class CustomTextField extends StatefulWidget {
  final String? labelText;
  final bool? showInfoIcon;
  final String hintText;
  final String? tooltipMessage;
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
  final bool? activateErrorBorder;
  final Map<InputFormType, String>? Function(String?) validator;
  final void Function(String value) onChange;
  final void Function(String value)? onSubmit;
  final void Function(bool hasError)? fieldValidatorStatus;
  final TextEditingController? controller;
  final int? maxLines;
  final int? maxLength;
  final List<TextInputFormatter>? inputFormateurs;
  final Widget? prefixIcon;
  final EdgeInsets? contentPadding;

  const CustomTextField({
    Key? key,
    required this.hintText,
    this.hintColor,
    this.textColor = ColorsPallete.blue80,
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
    this.showInfoIcon = false,
    this.tooltipMessage = "",
    this.fieldValidatorStatus,
    this.prefixIcon,
    this.activateErrorBorder = false,
    this.contentPadding = const EdgeInsets.all(16),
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
          visible: widget.labelText!.isNotEmpty || widget.showInfoIcon!,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Visibility(
                visible: widget.labelText!.isNotEmpty,
                child: Expanded(
                  child: Text(
                    widget.labelText!,
                    style: textTheme.displayMedium!
                        .copyWith(color: ColorsPallete.blue80),
                  ),
                ),
              ),
              Visibility(
                visible:
                    widget.showInfoIcon! && widget.tooltipMessage!.isNotEmpty,
                child: Tooltip(
                  message: widget.tooltipMessage,
                  triggerMode: TooltipTriggerMode.tap,
                  child: const SizedBox(
                    width: 20,
                    child: Icon(
                      FontAwesomeIcons.circleQuestion,
                      size: 12.8,
                      color: ColorsPallete.blue80,
                    ),
                  ),
                ),
              ),
            ],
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
            validator(value!);
            return null;
          },
          onFieldSubmitted: (value) {
            if (widget.onSubmit != null) {
              widget.onSubmit!(value);
            }
          },
          onChanged: (value) {
            widget.onChange(value);
            validator(value);
          },
          keyboardType: widget.inputType ?? TextInputType.text,
          obscureText:
              widget.obscureText! ? passwordVisible : widget.obscureText!,
          enabled: widget.enableInput,
          style: textTheme.displayMedium!.copyWith(
            color: ColorsPallete.blue80,
          ),
          inputFormatters: widget.inputFormateurs ?? [],
          cursorColor: ColorsPallete.blue80,
          decoration: InputDecoration(
            prefixIcon: widget.prefixIcon,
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
              color: widget.hintColor ?? ColorsPallete.grey70,
              fontSize: 12,
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide(
                width: 1,
                style: BorderStyle.solid,
                color: TextFieldUtils.inputFormColor(inputFormType),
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
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: 2,
                style: BorderStyle.solid,
                color: TextFieldUtils.inputFormColor(inputFormType),
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: 1,
                style: BorderStyle.solid,
                color: TextFieldUtils.inputFormColor(inputFormType),
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            error: ((inputFormType != InputFormType.normal) &&
                    !widget.activateErrorBorder!)
                ? Visibility(
                    visible: errorMessage.isNotEmpty,
                    child: Row(
                      children: [
                        Icon(
                          TextFieldUtils.inputFormIcon(inputFormType),
                          size: 12.8,
                          color: TextFieldUtils.inputFormColor(
                              widget.activateErrorBorder!
                                  ? InputFormType.error
                                  : inputFormType),
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        Expanded(
                          child: Text(
                            errorMessage,
                            style: textTheme.displaySmall!.copyWith(
                              color: TextFieldUtils.inputFormColor(
                                  widget.activateErrorBorder!
                                      ? InputFormType.error
                                      : inputFormType),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : null,
            disabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                width: 1,
                style: BorderStyle.solid,
                color: TextFieldUtils.inputFormColor(InputFormType.normal),
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                width: 1,
                style: BorderStyle.solid,
                color: ColorsPallete.blue80,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            contentPadding: widget.contentPadding ?? const EdgeInsets.all(16),
            isDense: true,
            filled: true,
            fillColor: Colors.white,
          ),
        ),
      ],
    );
  }

  void validator(String value) {
    validatorValue = widget.validator(value);
    if (validatorValue != null) {
      setState(() {
        inputFormType = validatorValue!.keys.first;
        errorMessage = validatorValue!.values.first;
      });
      if ((inputFormType == InputFormType.error) ||
          (inputFormType == InputFormType.warning)) {
        if (widget.fieldValidatorStatus != null) {
          widget.fieldValidatorStatus!(false);
        }
      } else {
        if (widget.fieldValidatorStatus != null) {
          widget.fieldValidatorStatus!(true);
        }
      }
    } else {
      if (widget.fieldValidatorStatus != null) {
        widget.fieldValidatorStatus!(true);
      }
    }
  }
}
