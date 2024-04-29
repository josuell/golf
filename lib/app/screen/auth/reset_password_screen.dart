import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/utils/text_field_utils.dart';

class ResetPasswordScreen extends StatefulWidget {
  final bool isEmailScreen;
  const ResetPasswordScreen({
    super.key,
    required this.isEmailScreen,
  });

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  String password = "";
  bool isEmailFieldValidate = false;
  bool isPasswordFieldValidate = false;
  bool isConfirmPasswordFieldValidate = false;

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.isEmailScreen
                  ? word.resetMyPassword
                  : word.createYourNewPassword,
              style: textTheme.titleSmall!,
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
                widget.isEmailScreen
                    ? word.resetPasswordInstruction
                    : word.createYourNewPasswordInstruction,
                style: textTheme.displayLarge!),
            widget.isEmailScreen
                ? sendMailForm(word, textTheme)
                : resetPasswordForm(word, textTheme),
            const SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget sendMailForm(AppLocalizations word, TextTheme textTheme) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTextField(
                labelText: word.renterYourEmail,
                hintText: word.enterEmail,
                inputType: TextInputType.emailAddress,
                onChange: (value) {},
                validator: (value) {
                  if (value!.isEmpty) {
                    return {InputFormType.error: word.caseEmptyError};
                  } else if (!EmailValidator.validate(value)) {
                    return {InputFormType.error: word.emailInvalid};
                  }
                  return null;
                },
                fieldValidatorStatus: (hasError) {
                  setState(() {
                    isEmailFieldValidate = hasError;
                  });
                },
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextButton(
                text: word.validate,
                backgroundColor: ColorsPallete.green60,
                onPressed: () {
                  if (_formKey.currentState!.validate() &&
                      isEmailFieldValidate) {
                    Navigator.of(context).pop();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget resetPasswordForm(AppLocalizations word, TextTheme textTheme) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTextField(
                labelText: word.renterYourPassword,
                hintText: word.renterYourPassword,
                obscureText: true,
                showInfoIcon: true,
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
                  } else if (!EmailValidator.validate(value)) {
                    return {
                      InputFormType.warning: word.emailInvalid,
                    };
                  }
                  return null;
                },
                fieldValidatorStatus: (hasError) {
                  setState(() {
                    isPasswordFieldValidate = hasError;
                  });
                },
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextField(
                labelText: word.confirmNewPassword,
                hintText: word.confirmNewPassword,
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
                fieldValidatorStatus: (hasError) {
                  setState(() {
                    isConfirmPasswordFieldValidate = hasError;
                  });
                },
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextButton(
                text: word.validate,
                backgroundColor: ColorsPallete.green60,
                onPressed: () {
                  bool isFormFieldValidate =
                      isPasswordFieldValidate && isConfirmPasswordFieldValidate;
                  if (_formKey.currentState!.validate() &&
                      isFormFieldValidate) {
                    Navigator.of(context).pop();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
