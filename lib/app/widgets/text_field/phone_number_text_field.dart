import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/text_field_utils.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';

class PhoneNumberTextField extends StatefulWidget {
  final void Function(String countryCode) onCountryCodeChanged;
  final void Function(String value) onValueChanged;
  final void Function(bool hasError)? fieldValidatorStatus;
  final String? initialValue;

  const PhoneNumberTextField({
    super.key,
    required this.onValueChanged,
    this.fieldValidatorStatus,
    required this.onCountryCodeChanged,
    this.initialValue,
  });

  @override
  State<PhoneNumberTextField> createState() => _PhoneNumberTextFieldState();
}

class _PhoneNumberTextFieldState extends State<PhoneNumberTextField> {
  bool phoneNumberValidate = true;
  String isoCode = "FR";
  String dialCode = "+33";
  List<LibPhonenumberTextFormatter> allPhonenumberTextFormatter = [];
  late LibPhonenumberTextFormatter nationalFormat;
  TextEditingController controller = TextEditingController();

  void parseInitialValue() {
    PhoneNumber phoneNumber = PhoneNumber.parse(widget.initialValue!);
    isoCode = phoneNumber.isoCode.name;
    dialCode = "+${phoneNumber.countryCode}";
    controller.text = phoneNumber.formatNsn();
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialValue != null) {
      parseInitialValue();
    }
    allPhonenumberTextFormatter = phoneNumberTextFormat();
    phonenumberTextFormatter();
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          word.phone,
          style: textTheme.displayMedium!.copyWith(color: ColorsPallete.blue80),
        ),
        Row(
          children: [
            Expanded(
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: phoneNumberValidate ? ColorsPallete.gray : ColorsPallete.red40,
                    width: 0.8,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.only(left: 16, right: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Icon(
                        FontAwesomeIcons.chevronDown,
                        size: 16,
                        color: ColorsPallete.blue80,
                      ),
                      CountryCodePicker(
                        onChanged: (countryCode) {
                          setState(() {
                            dialCode = countryCode.dialCode!;
                            isoCode = countryCode.code ?? "FR";
                          });
                          phonenumberTextFormatter(
                            nationalCode: countryCode.code,
                          );
                          controller.clear();
                          widget.onCountryCodeChanged(isoCode);
                        },
                        initialSelection: isoCode,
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
                controller: controller,
                hintText: word.phoneNumber,
                maxLength: 15,
                inputType: TextInputType.phone,
                inputFormateurs: [
                  // LengthLimitingTextInputFormatter(10),
                  nationalFormat
                ],
                onChange: (value) => widget.onValueChanged(dialCode + value),
                validator: (value) {
                  if (value!.isEmpty) {
                    setState(() {
                      phoneNumberValidate = false;
                    });
                    return {
                      InputFormType.error: "",
                    };
                  } else {
                    setState(() {
                      phoneNumberValidate = true;
                    });
                    return {
                      InputFormType.normal: "",
                    };
                  }
                },
                fieldValidatorStatus: (hasError) {
                  widget.fieldValidatorStatus!(hasError);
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
