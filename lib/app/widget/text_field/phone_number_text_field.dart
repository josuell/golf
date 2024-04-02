import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';

class PhoneNumberTextField extends StatefulWidget {
  final void Function(PhoneNumber value) onValueChanged;
  const PhoneNumberTextField({super.key, required this.onValueChanged});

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
    return IntlPhoneField(
      dropdownDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          width: 0.8,
          style: BorderStyle.solid,
          color: AppColors.grey,
        ),
      ),
      decoration: InputDecoration(
        labelText: word.phoneNumber,
        border: OutlineInputBorder(
          borderSide: const BorderSide(
            width: 0.8,
            style: BorderStyle.solid,
            color: AppColors.grey,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      initialCountryCode: isoCode,
      onChanged: (phone) {
        print(phone.completeNumber);
      },
    );
    // Column(
    //   crossAxisAlignment: CrossAxisAlignment.start,
    //   children: [
    //     Container(
    //       height: 45,
    //       clipBehavior: Clip.antiAlias,
    //       decoration: BoxDecoration(
    //         border: Border.all(
    //           width: 0.8,
    //           style: BorderStyle.solid,
    //           color: AppColors.grey,
    //         ),
    //         color: Colors.white,
    //         borderRadius: BorderRadius.circular(16),
    //       ),
    //       child: Container(
    //         margin: const EdgeInsets.only(left: 15),
    //         child: InternationalPhoneNumberInput(
    //           selectorConfig: const SelectorConfig(
    //             trailingSpace: false,
    //             selectorType: PhoneInputSelectorType.DIALOG,
    //             useEmoji: true,
    //             setSelectorButtonAsPrefixIcon: true,
    //           ),
    // inputBorder: OutlineInputBorder(
    //   borderSide: const BorderSide(
    //     width: 0.8,
    //     style: BorderStyle.solid,
    //     color: AppColors.grey,
    //   ),
    //   borderRadius: BorderRadius.circular(16),
    // ),
    //           autoValidateMode: AutovalidateMode.always,
    //           selectorTextStyle: const TextStyle(color: Colors.black),
    //           textFieldController: TextEditingController(),
    //           formatInput: true,
    //           maxLength: 13,
    //           initialValue: PhoneNumber(
    //             isoCode: isoCode,
    //           ),
    //           keyboardType: TextInputType.phone,
    //           errorMessage: "Numéro invalidé",
    //           inputDecoration: InputDecoration(
    //             border: InputBorder.none,
    //             hintText: "Entrer votre numéro",
    //             hintStyle: textTheme.displayMedium!.copyWith(
    //               color: AppColors.greyAccent,
    //             ),
    //             contentPadding: const EdgeInsets.only(bottom: 3, left: 10),
    //             isDense: true,
    //             filled: false,
    //           ),
    //           onInputChanged: (value) {
    //             isoCode = value.isoCode!;
    //             widget.onValueChanged(value);
    //           },
    //           validator: (value) {
    //             if (value!.isEmpty) {
    //               phoneNumberValidate = false;
    //               return null;
    //             }
    //             phoneNumberValidate = true;
    //             return null;
    //           },
    //         ),
    //       ),
    //     ),
    //     Padding(
    //       padding: const EdgeInsets.only(
    //         left: 12,
    //         right: 12,
    //         top: 8,
    //       ),
    //       child: Visibility(
    //         visible: !phoneNumberValidate,
    //         child: Text(
    //           word.caseEmptyError,
    //           style: TextStyle(
    //             color: Colors.red.shade800,
    //             fontSize: 12,
    //           ),
    //         ),
    //       ),
    //     ),
    //   ],
    // );
  }
}
