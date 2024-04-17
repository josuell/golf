import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/features/auth/provider/auth_provider.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_screen.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/utils/text_field_utils.dart';
import 'package:inside_golf_mobile/app/widget/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widget/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widget/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/app/widget/text_field/phone_number_text_field.dart';
import 'package:intl/intl.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController dateInputController = TextEditingController();
  late DateTime date;
  String email = "";
  String password = "";
  String firstName = "";
  String name = "";
  String phoneNumber = "";
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      child: Consumer<AuthAppProvider>(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(word.createMyAccount, style: textTheme.titleSmall!),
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
  }

  Widget signupForm(AppLocalizations word, TextTheme textTheme) {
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
                      labelText: word.firstName,
                      hintText: word.yourFirstName,
                      onChange: (value) {
                        setState(() {
                          firstName = value;
                        });
                      },
                      validator: (value) {
                        if (value!.isEmpty) {
                          return {
                            InputFormType.error: word.caseEmptyError,
                          };
                        }
                        return null;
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
                          name = value;
                        });
                      },
                      validator: (value) {
                        if (value!.isEmpty) {
                          return {
                            InputFormType.error: word.caseEmptyError,
                          };
                        }
                        return null;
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
                        DateFormat("dd/MM/yyyy", "fr_FR")
                            .format(datePicked![0]!);
                    dateInputController.text = formattedDateString;
                  });
                },
                child: CustomTextField(
                  labelText: "Date",
                  controller: dateInputController,
                  hintText: "DD/MM/YYYY",
                  enableInput: false,
                  onChange: (value) {},
                  validator: (value) {
                    if (value!.isEmpty) {
                      return {
                        InputFormType.error: word.caseEmptyError,
                      };
                    }
                    return null;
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
                    email = value;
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
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 20,
              ),
              PhoneNumberTextField(
                onValueChanged: (value) {
                  setState(() {
                    phoneNumber = value;
                  });
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    return word.caseEmptyError;
                  }
                  return null;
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
                  });
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    return {
                      InputFormType.error: word.caseEmptyError,
                    };
                  } else if (!TextFieldUtils.passwordRegExp.hasMatch(value)) {
                    return {
                      InputFormType.warning: word.lowPasswordSecurity,
                    };
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                word.passwordRequirement,
                style:
                    textTheme.displaySmall!.copyWith(color: AppColors.blue80),
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextField(
                labelText: word.confirmPassword,
                hintText: word.confirmPassword,
                obscureText: true,
                onChange: (value) {},
                validator: (value) {
                  if (value!.isEmpty) {
                    return {
                      InputFormType.error: word.caseEmptyError,
                    };
                  } else if (value != password) {
                    return {
                      InputFormType.error: word.passwordNotMatch,
                    };
                  } else if (value == password) {
                    return {
                      InputFormType.success: word.passwordMatch,
                    };
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextButton(
                  text: word.registered,
                  backgroundColor: AppColors.green60,
                  onPressed: () {
                    // if (_formKey.currentState!.validate()) {
                    Navigator.of(context).pop();
                    showQuestionDialog(word);
                  }
                  // },
                  ),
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
        selectedDayHighlightColor: AppColors.blue80,
        selectedRangeHighlightColor: AppColors.blue80,
        todayTextStyle: textTheme.displayMedium!.copyWith(
          color: AppColors.blue80,
          fontWeight: FontWeight.bold,
        ),
        controlsTextStyle: textTheme.titleSmall!.copyWith(
          color: AppColors.blue80,
          fontWeight: FontWeight.bold,
        ),
        weekdayLabelTextStyle: textTheme.displayMedium!.copyWith(
          color: AppColors.blue80,
          fontWeight: FontWeight.bold,
        ),
        cancelButton: Text(
          word.cancel,
          style: textTheme.displayMedium!.copyWith(
            color: AppColors.blue80,
            fontWeight: FontWeight.bold,
          ),
        ),
        okButton: Padding(
          padding: const EdgeInsets.only(left: 30, right: 30),
          child: Text(
            "OK",
            style: textTheme.displayMedium!.copyWith(
              color: AppColors.blue80,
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

  void showQuestionDialog(AppLocalizations word) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(
          canPop: true,
          child: MessageDialog(
            text: word.userCreatedSuccess,
            dialogType: DialogType.error,
          ),
        );
      },
    );
  }
}
