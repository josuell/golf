import 'package:flutter/material.dart';
import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class ExpandedPhoneNumberTextField extends StatefulWidget {
  final void Function(String countryCode) onCountryCodeChanged;
  final void Function(String value) onValueChanged;
  final void Function(bool hasError)? fieldValidatorStatus;
  final String? initialValue;
  final double? height;
  final Color? dividerColor;
  final bool? addDivider;

  const ExpandedPhoneNumberTextField({
    super.key,
    required this.onValueChanged,
    this.fieldValidatorStatus,
    required this.onCountryCodeChanged,
    this.initialValue,
    this.height = 50,
    this.dividerColor,
    this.addDivider = true,
  });

  @override
  State<ExpandedPhoneNumberTextField> createState() => _ExpandedPhoneNumberTextFieldState();
}

class _ExpandedPhoneNumberTextFieldState extends State<ExpandedPhoneNumberTextField> {
  bool phoneNumberValidate = true;
  String isoCode = "FR";
  String dialCode = "+33";
  List<LibPhonenumberTextFormatter> allPhonenumberTextFormatter = [];
  late LibPhonenumberTextFormatter nationalFormat;
  TextEditingController controler = TextEditingController();

  @override
  void initState() {
    super.initState();
    allPhonenumberTextFormatter = phoneNumberTextFormat();
    phonenumberTextFormatter();
    if (widget.initialValue != null) {
      controler.text = widget.initialValue!;
    }
  }

  void phonenumberTextFormatter({String? nationalCode}) {
    String code = nationalCode ?? isoCode;
    for (var element in allPhonenumberTextFormatter) {
      if (element.country.countryCode == code) {
        setState(() {
          nationalFormat = element;
        });
      }
    }
  }

  List<LibPhonenumberTextFormatter> phoneNumberTextFormat() {
    List<LibPhonenumberTextFormatter> list = [];
    List<CountryWithPhoneCode> countries = [];
    for (var i = 0; i < CountryManager().countries.length; i++) {
      countries.add(CountryManager().countries.elementAt(i));
    }
    for (var index = 0; index < countries.length; index++) {
      try {
        list.add(LibPhonenumberTextFormatter(
          country: countries[index],
          phoneNumberFormat: PhoneNumberFormat.international,
        ));
      } catch (e) {
        print("error");
      }
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return SizedBox(
      height: widget.height,
      child: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    word.phone,
                    style: textTheme.displayMedium!.copyWith(color: ColorsPallete.blue80),
                  ),
                ),
                Expanded(
                  child: TextFormField(
                    controller: controler,
                    textAlign: TextAlign.end,
                    keyboardType: TextInputType.phone,
                    style: textTheme.displayMedium,
                    inputFormatters: [nationalFormat],
                    onChanged: (value) => widget.onValueChanged(dialCode + value),
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                // const SizedBox(
                //   height: 10,
                // ),
                // Visibility(
                //   visible: !phoneNumberValidate,
                //   child: Padding(
                //     padding: const EdgeInsets.only(left: 15),
                //     child: Row(
                //       children: [
                //         Icon(
                //           TextFieldUtils.inputFormIcon(InputFormType.error),
                //           size: 12.8,
                //           color: TextFieldUtils.inputFormColor(InputFormType.error),
                //         ),
                //         const SizedBox(
                //           width: 8,
                //         ),
                //         Text(
                //           word.caseEmptyError,
                //           style: textTheme.displaySmall!.copyWith(
                //             color: ColorsPallete.red40,
                //           ),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
          Visibility(
            visible: widget.addDivider!,
            child: Divider(
              color: widget.dividerColor ?? ColorsPallete.gray30,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }
}
