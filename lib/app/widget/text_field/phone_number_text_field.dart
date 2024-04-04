import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widget/text_field/custom_text_field.dart';

class PhoneNumberTextField extends StatefulWidget {
  final void Function(String value) onValueChanged;
  final String? Function(String? value) validator;
  const PhoneNumberTextField(
      {super.key, required this.onValueChanged, required this.validator});

  @override
  State<PhoneNumberTextField> createState() => _PhoneNumberTextFieldState();
}

class _PhoneNumberTextFieldState extends State<PhoneNumberTextField> {
  bool phoneNumberValidate = true;
  String isoCode = "FR";

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Téléphone"),
        Row(
          children: [
            Expanded(
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.lightGrey,
                    width: 0.8,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                ),
                child: const Padding(
                  padding: const EdgeInsets.only(left: 16, right: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        FontAwesomeIcons.chevronDown,
                        size: 16,
                        color: AppColors.darkBlue,
                      ),
                      CountryCodePicker(
                        onChanged: print,
                        initialSelection: 'FR',
                        flagWidth: 35,
                        showCountryOnly: false,
                        alignLeft: false,
                        padding: const EdgeInsets.all(0),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(
              width: 16,
            ),
            Expanded(
              child: CustomTextField(
                hintText: word.phoneNumber,
                maxLength: 15,
                inputType: TextInputType.phone,
                onChange: (value) => widget.onValueChanged(value),
                validator: (value) {
                  if (value!.isEmpty) {
                    setState(() {
                      phoneNumberValidate = false;
                    });
                    return null;
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        Visibility(
          visible: !phoneNumberValidate,
          child: Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(
              word.caseEmptyError,
              style: textTheme.displaySmall!
                  .copyWith(color: Colors.red[900], fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }
}
