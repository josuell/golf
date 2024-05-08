import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/text_field_utils.dart';

class FullNameTextField extends StatefulWidget {
  final void Function(String value) onFirstNameChanged;
  final void Function(String value) onNameChanged;
  final void Function(bool hasError)? fieldValidatorStatus;

  const FullNameTextField({
    super.key,
    required this.onFirstNameChanged,
    required this.onNameChanged,
    this.fieldValidatorStatus,
  });

  @override
  State<FullNameTextField> createState() => _FullNameTextFieldState();
}

class _FullNameTextFieldState extends State<FullNameTextField> {
  bool firstNameFieldValidate = true;
  bool nameFieldValidate = true;

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: CustomTextField(
                labelText: word.firstName,
                hintText: word.yourFirstName,
                onChange: (value) => widget.onFirstNameChanged(value),
                validator: (value) {
                  if (value!.isEmpty) {
                    setState(() {
                      firstNameFieldValidate = false;
                    });
                    return {
                      InputFormType.error: "",
                    };
                  } else {
                    setState(() {
                      firstNameFieldValidate = true;
                    });
                    return {
                      InputFormType.normal: "",
                    };
                  }
                },
                fieldValidatorStatus: (hasError) {
                  widget.fieldValidatorStatus!(
                      firstNameFieldValidate && nameFieldValidate);
                },
              ),
            ),
            const SizedBox(
              width: 16,
            ),
            Expanded(
              child: CustomTextField(
                labelText: word.name,
                hintText: word.yourName,
                onChange: (value) => widget.onNameChanged(value),
                validator: (value) {
                  if (value!.isEmpty) {
                    setState(() {
                      nameFieldValidate = false;
                    });
                    return {
                      InputFormType.error: "",
                    };
                  } else {
                    setState(() {
                      nameFieldValidate = true;
                    });
                    return {InputFormType.normal: ""};
                  }
                },
                fieldValidatorStatus: (hasError) {
                  widget.fieldValidatorStatus!(
                      firstNameFieldValidate && nameFieldValidate);
                },
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Visibility(
          visible: !firstNameFieldValidate || !nameFieldValidate,
          child: Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Row(
              children: [
                Icon(
                  TextFieldUtils.inputFormIcon(InputFormType.error),
                  size: 12.8,
                  color: TextFieldUtils.inputFormColor(InputFormType.error),
                ),
                const SizedBox(
                  width: 8,
                ),
                Text(
                  word.caseEmptyError,
                  style: textTheme.displaySmall!.copyWith(
                    color: ColorsPallete.red40,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
