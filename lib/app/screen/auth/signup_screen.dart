import 'dart:async';

import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/screen/navbar_main_screen.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/features/auth/provider/auth_provider.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/text_field_utils.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/phone_number_text_field.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  late DateTime date;
  final _formKey = GlobalKey<FormState>();

  TextEditingController dateInputController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastnameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  String countryCode = '';
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  bool emailFieldValidate = false;
  bool firstNameFieldValidate = false;
  bool nameFieldValidate = false;
  bool phoneNumberFieldValidate = false;
  bool passwordFieldValidate = false;
  bool confirmPassowrdFieldValidate = false;
  bool dateFieldValidate = false;

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;

    return Consumer<AuthProvider>(builder: (context, authProvider, _) {
      return LoaderWrapper(
        isLoading: authProvider.isLoading,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(word.createMyAccount, style: textTheme.titleSmall!),
                const SizedBox(
                  height: 8,
                ),
                Text(word.createAccountInfo, style: textTheme.displayLarge!),
                signupForm(word, textTheme),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  word.createAccountInstruction,
                  textAlign: TextAlign.center,
                  style: textTheme.displaySmall!,
                ),
                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Future<List<DateTime?>?> datePicker(
      AppLocalizations word, TextTheme textTheme) async {
    List<DateTime?>? dateSelected = await showCalendarDatePicker2Dialog(
      context: context,
      dialogBackgroundColor: Colors.white,
      config: CalendarDatePicker2WithActionButtonsConfig(
        calendarType: CalendarDatePicker2Type.single,
        centerAlignModePicker: true,
        selectedDayHighlightColor: ColorsPallete.blue80,
        selectedRangeHighlightColor: ColorsPallete.blue80,
        todayTextStyle: textTheme.displayMedium!.copyWith(
          color: ColorsPallete.blue80,
          fontWeight: FontWeight.bold,
        ),
        controlsTextStyle: textTheme.titleSmall!.copyWith(
          color: ColorsPallete.blue80,
          fontWeight: FontWeight.bold,
        ),
        weekdayLabelTextStyle: textTheme.displayMedium!.copyWith(
          color: ColorsPallete.blue80,
          fontWeight: FontWeight.bold,
        ),
        cancelButton: Text(
          word.cancel,
          style: textTheme.displayMedium!.copyWith(
            color: ColorsPallete.blue80,
            fontWeight: FontWeight.bold,
          ),
        ),
        okButton: Padding(
          padding: const EdgeInsets.only(left: 30, right: 30),
          child: Text(
            "OK",
            style: textTheme.displayMedium!.copyWith(
              color: ColorsPallete.blue80,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        buttonPadding: const EdgeInsets.symmetric(horizontal: 5),
      ),
      dialogSize: const Size(325, 400),
      borderRadius: BorderRadius.circular(30),
    );
    return dateSelected;
  }

  Widget signupForm(AppLocalizations word, TextTheme textTheme) {
    return SingleChildScrollView(
      child: Consumer<AuthProvider>(builder: (context, authProvider, _) {
        return Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: firstNameController,
                        labelText: word.firstName,
                        hintText: word.yourFirstName,
                        onChange: (value) {
                          setState(() {
                            firstNameController.text = value;
                          });
                        },
                        validator: (value) {
                          if (value!.isEmpty) {
                            return {
                              InputFormType.error: word.caseEmptyError,
                            };
                          } else {
                            return {
                              InputFormType.normal: "",
                            };
                          }
                        },
                        fieldValidatorStatus: (hasError) {
                          setState(() {
                            firstNameFieldValidate = hasError;
                          });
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
                        onChange: (value) {
                          setState(() {
                            lastnameController.text = value;
                          });
                        },
                        validator: (value) {
                          if (value!.isEmpty) {
                            return {
                              InputFormType.error: word.caseEmptyError,
                            };
                          } else {
                            return {InputFormType.normal: ""};
                          }
                        },
                        fieldValidatorStatus: (hasError) {
                          setState(() {
                            nameFieldValidate = hasError;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                GestureDetector(
                  onTap: () async {
                    List<DateTime?>? datePicked =
                        await datePicker(word, textTheme);

                    setState(() {
                      String formattedDateString =
                          DateFormat("yyyy/MM/dd", "fr_FR")
                              .format(datePicked![0]!);
                      dateInputController.text = formattedDateString;
                      print('here ${dateInputController.text}');
                    });
                  },
                  child: CustomTextField(
                    labelText: "Date",
                    controller: dateInputController,
                    hintText: "DD/MM/YYYY",
                    enableInput: false,
                    onChange: (value) {
                      setState(() {
                        dateInputController.text = value;
                      });
                    },
                    validator: (value) {
                      if (value!.isEmpty) {
                        return {
                          InputFormType.error: word.caseEmptyError,
                        };
                      } else {
                        return {
                          InputFormType.normal: "",
                        };
                      }
                    },
                    fieldValidatorStatus: (hasError) {
                      setState(() {
                        dateFieldValidate = hasError;
                      });
                    },
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                CustomTextField(
                  labelText: "E-mail",
                  inputType: TextInputType.emailAddress,
                  hintText: word.enterEmail,
                  onChange: (value) {
                    setState(() {
                      emailController.text = value;
                    });
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return {
                        InputFormType.error: word.caseEmptyError,
                      };
                    } else if (!EmailValidator.validate(value)) {
                      return {
                        InputFormType.error: word.emailInvalid,
                      };
                    } else {
                      return {
                        InputFormType.normal: "",
                      };
                    }
                  },
                  fieldValidatorStatus: (hasError) {
                    setState(() {
                      emailFieldValidate = hasError;
                    });
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                PhoneNumberTextField(
                  onValueChanged: (value) {
                    setState(() {
                      phoneController.text = countryCode + value;
                    });
                  },
                  onCountryCodeChange: (value) {
                    setState(
                      () => countryCode = value.name!,
                    );
                  },
                  fieldValidatorStatus: (hasError) {
                    setState(() {
                      phoneNumberFieldValidate = hasError;
                    });
                  },
                ),
                const SizedBox(
                  height: 10,
                ),
                CustomTextField(
                  labelText: word.password,
                  hintText: word.password,
                  obscureText: true,
                  onChange: (value) {
                    setState(() {
                      passwordController.text = value;
                    });
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return {
                        InputFormType.error: word.caseEmptyError,
                      };
                    } else if (value.length < 8) {
                      return {
                        InputFormType.warning: word.lowPasswordSecurity,
                      };
                    } else {
                      return {
                        InputFormType.normal: '',
                      };
                    }
                  },
                  fieldValidatorStatus: (hasError) {
                    setState(() {
                      passwordFieldValidate = hasError;
                    });
                  },
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  word.passwordRequirement,
                  style: textTheme.displaySmall!
                      .copyWith(color: ColorsPallete.blue80),
                ),
                const SizedBox(
                  height: 20,
                ),
                CustomTextField(
                  controller: confirmPasswordController,
                  labelText: word.confirmPassword,
                  hintText: word.confirmPassword,
                  obscureText: true,
                  onChange: (value) {},
                  validator: (value) {
                    if (value!.isEmpty) {
                      return {
                        InputFormType.error: word.caseEmptyError,
                      };
                    } else if (passwordController.text != value) {
                      return {
                        InputFormType.error: word.passwordNotMatch,
                      };
                    } else if (value == confirmPasswordController.text) {
                      return {
                        InputFormType.success: word.passwordMatch,
                      };
                    } else {
                      return {InputFormType.normal: ''};
                    }
                  },
                  fieldValidatorStatus: (hasError) {
                    setState(() {
                      confirmPassowrdFieldValidate = hasError;
                    });
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                CustomTextButton(
                    text: word.registered,
                    backgroundColor: ColorsPallete.green60,
                    onPressed: () async {
                      bool isValidate = emailFieldValidate &&
                          nameFieldValidate &&
                          firstNameFieldValidate &&
                          dateFieldValidate &&
                          passwordFieldValidate &&
                          confirmPassowrdFieldValidate &&
                          phoneNumberFieldValidate;
                      if (_formKey.currentState!.validate() && isValidate) {
                        await register(word, authProvider);
                      }
                    }),
              ],
            ),
          ),
        );
      }),
    );
  }

  Future<void> register(
      AppLocalizations word, AuthProvider authProvider) async {
    try {
      await authProvider.register(context, {
        'email': emailController.text,
        'password': passwordController.text,
        'firstname': firstNameController.text,
        'lastname': lastnameController.text,
        'phone': phoneController.text,
        'birthdate': dateInputController.text
      });
      // ignore: use_build_context_synchronously
      Navigator.of(context).pop();
      successDialog(
        word.userCreatedSuccess,
        onCallback: () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => const NavbarMainScreen(),
            ),
          );
        },
      );
    } catch (error) {
      errorDialog(authProvider.errorMessage);
    }
  }

  void successDialog(String message, {void Function()? onCallback}) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(
          canPop: true,
          child: MessageDialog(
            text: message,
            dialogType: DialogType.success,
            primaryButtonAction: onCallback,
          ),
        );
      },
    );
  }

  void errorDialog(String message) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(
          canPop: true,
          child: MessageDialog(
            text: message,
            dialogType: DialogType.error,
          ),
        );
      },
    );
  }
}
