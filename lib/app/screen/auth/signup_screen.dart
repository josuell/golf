import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:dio/dio.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/features/auth/provider/auth_provider.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/utils/text_field_utils.dart';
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
  String email = "";
  String password = "";
  String firstName = "";
  String name = "";
  String phoneNumber = "";
  final _formKey = GlobalKey<FormState>();

  TextEditingController dateInputController = TextEditingController();
  TextEditingController emailControllerTxt = TextEditingController();
  TextEditingController firstNameControllerTxt = TextEditingController();
  TextEditingController lastnameControllerTxt = TextEditingController();
  TextEditingController phonControllerTxt = TextEditingController();
  String countryCode = '';
  TextEditingController passwordControllerTxt = TextEditingController();
  TextEditingController confirmPasswordControllerTxt = TextEditingController();
  bool passwordNotSimilar = false;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;

    return Consumer<AuthProvider>(builder: (context, auth, _) {
      return LoaderWrapper(
        isLoading: isLoading,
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

  Widget signupForm(AppLocalizations word, TextTheme textTheme) {
    AuthProvider authProvider =
        Provider.of<AuthProvider>(context, listen: false);
    bool fieldHasError = true;

    register() async {
      if (_formKey.currentState!.validate()) {
        if (fieldHasError) {
          return;
        }
        try {
          setState(() => isLoading = true);
          await authProvider.register(context, {
            'email': emailControllerTxt.text,
            'password': passwordControllerTxt.text,
            'firstname': firstNameControllerTxt.text,
            'lastname': lastnameControllerTxt.text,
            'phone': phonControllerTxt.text,
            'birthdate': dateInputController.text
          });
          // ignore: use_build_context_synchronously
          Navigator.of(context).pop();
          successDialog(word.userCreatedSuccess);
        } catch (error) {
          errorDialog("User not created");
        } finally {
          setState(
            () => isLoading = false,
          );
        }
      }
    }

    return SingleChildScrollView(
      child: Form(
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
                      controller: firstNameControllerTxt,
                      labelText: word.firstName,
                      hintText: word.yourFirstName,
                      onChange: (value) {
                        setState(() {
                          firstNameControllerTxt.text = value;
                        });
                      },
                      validator: (value) {
                        if (value!.isEmpty) {
                          setState(() => fieldHasError = true);
                          return {
                            InputFormType.error: word.caseEmptyError,
                          };
                        } else {
                          setState(() => fieldHasError = false);
                          return {
                            InputFormType.normal: "",
                          };
                        }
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
                          lastnameControllerTxt.text = value;
                        });
                      },
                      validator: (value) {
                        if (value!.isEmpty) {
                          setState(() => fieldHasError = true);
                          return {
                            InputFormType.error: word.caseEmptyError,
                          };
                        } else {
                          setState(() => fieldHasError = false);
                          return {InputFormType.normal: ""};
                        }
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
                      setState(() => fieldHasError = true);
                      return {
                        InputFormType.error: word.caseEmptyError,
                      };
                    } else {
                      setState(() => fieldHasError = false);
                      return {
                        InputFormType.normal: "",
                      };
                    }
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
                    emailControllerTxt.text = value;
                  });
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    setState(() => fieldHasError = true);
                    return {
                      InputFormType.error: word.caseEmptyError,
                    };
                  } else if (!EmailValidator.validate(value)) {
                    setState(() => fieldHasError = true);
                    return {
                      InputFormType.error: word.emailInvalid,
                    };
                  } else {
                    setState(() => fieldHasError = false);
                    return {
                      InputFormType.normal: "",
                    };
                  }
                },
              ),
              const SizedBox(
                height: 20,
              ),
              PhoneNumberTextField(
                onValueChanged: (value) {
                  setState(() {
                    phonControllerTxt.text = countryCode + value;
                  });
                },
                onCountryCodeChange: (value) {
                  setState(() => countryCode = value as String);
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
                    password = value;
                    passwordControllerTxt.text = value;
                  });
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    setState(() => fieldHasError = true);
                    return {
                      InputFormType.error: word.caseEmptyError,
                    };
                  } else if (value.length < 8) {
                    setState(() => fieldHasError = true);
                    return {
                      InputFormType.warning: word.lowPasswordSecurity,
                    };
                  } else {
                    setState(() => fieldHasError = false);
                    return {
                      InputFormType.normal: '',
                    };
                  }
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
                controller: confirmPasswordControllerTxt,
                labelText: word.confirmPassword,
                hintText: word.confirmPassword,
                obscureText: true,
                onChange: (value) {},
                validator: (value) {
                  if (value!.isEmpty) {
                    setState(() => fieldHasError = true);
                    return {
                      InputFormType.error: word.caseEmptyError,
                    };
                  } else if (passwordControllerTxt.text != value) {
                    setState(() => fieldHasError = true);
                    return {
                      InputFormType.error: word.passwordNotMatch,
                    };
                  } else if (value != confirmPasswordControllerTxt.text) {
                    setState(() => fieldHasError = false);
                    return {
                      InputFormType.success: word.passwordMatch,
                    };
                  } else {
                    return {InputFormType.normal: ''};
                  }
                },
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextButton(
                  text: word.registered,
                  backgroundColor: ColorsPallete.green60,
                  onPressed: () async {
                    register();
                  }),
            ],
          ),
        ),
      ),
    );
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

  void successDialog(String message) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(
          canPop: true,
          child: MessageDialog(
            text: message,
            dialogType: DialogType.success,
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
