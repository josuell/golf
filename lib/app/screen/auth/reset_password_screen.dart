import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/auth/provider/auth_provider.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/utils/text_field_utils.dart';
import 'package:provider/provider.dart';

class ResetPasswordScreen extends StatefulWidget {
  final bool isEmailScreen;
  final String? token;
  const ResetPasswordScreen({
    super.key,
    required this.isEmailScreen,
    this.token = "",
  });

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formEmailKey = GlobalKey<FormState>();
  final _formPasswordKey = GlobalKey<FormState>();
  String password = "";
  String email = "";

  String confirmPassword = "";
  TextEditingController confirmPasswordController = TextEditingController();

  bool isEmailFieldValidate = false;
  bool isPasswordFieldValidate = false;
  bool isConfirmPasswordFieldValidate = false;

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<AuthProvider>(builder: (context, authProvider, _) {
      return IgnorePointer(
        ignoring: authProvider.isLoading,
        child: AnimatedPadding(
          padding: MediaQuery.of(context).viewInsets,
          duration: const Duration(milliseconds: 300),
          curve: Curves.decelerate,
          child: Container(
            color: Colors.white,
            height: MediaQuery.of(context).size.height - 100,
            child: Column(
              children: [
                Container(
                  width: 140,
                  height: 2,
                  margin: const EdgeInsets.only(top: 30),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: ColorsPallete.blue80,
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Expanded(
                  child: LoaderWrapper(
                    isLoading: authProvider.isLoading,
                    child: SingleChildScrollView(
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
                            Visibility(
                              visible: widget.isEmailScreen,
                              child: Text(
                                word.resetPasswordInstruction,
                                style: textTheme.displayLarge!,
                              ),
                            ),
                            Visibility(
                              visible: !widget.isEmailScreen,
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text:
                                          word.createYourNewPasswordInstruction,
                                      style: textTheme.displayLarge,
                                    ),
                                    TextSpan(
                                      text: word.newPasswordInstruction,
                                      style: textTheme.displayLarge!.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            widget.isEmailScreen
                                ? sendMailForm(word, textTheme, authProvider)
                                : resetPasswordForm(
                                    word, textTheme, authProvider),
                            const SizedBox(
                              height: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget sendMailForm(
      AppLocalizations word, TextTheme textTheme, AuthProvider authProvider) {
    return SingleChildScrollView(
      child: Form(
        key: _formEmailKey,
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
                onChange: (value) {
                  setState(() {
                    email = value;
                  });
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    return {InputFormType.error: word.caseEmptyError};
                  } else if (!EmailValidator.validate(value)) {
                    return {InputFormType.error: word.emailInvalid};
                  } else {
                    return {InputFormType.normal: ''};
                  }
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
                onPressed: () async {
                  if (_formEmailKey.currentState!.validate() &&
                      isEmailFieldValidate) {
                    await authProvider
                        .sendMailToResetPassword(context, {
                          "email": email,
                        })
                        .then(
                          (value) => successDialog(
                            word.emailSendedSuccess,
                            onCallback: () {
                              Future.delayed(const Duration(milliseconds: 700),
                                  () {
                                Navigator.of(context).pop();
                              });
                            },
                          ),
                        )
                        .onError(
                          (error, stackTrace) => errorDialog(
                            authProvider.errorMessage,
                          ),
                        );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget resetPasswordForm(
    AppLocalizations word,
    TextTheme textTheme,
    AuthProvider authProvider,
  ) {
    return SingleChildScrollView(
      child: Form(
        key: _formPasswordKey,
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
                    if (confirmPasswordController.text.isNotEmpty) {
                      confirmPasswordController.clear();
                      isConfirmPasswordFieldValidate = false;
                    }
                  });
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    return {
                      InputFormType.error: word.caseEmptyError,
                    };
                  } else if (value.length < 8) {
                    return {
                      InputFormType.error: "",
                    };
                  } else if (!TextFieldUtils.passwordRegExp.hasMatch(value)) {
                    return {
                      InputFormType.error: "",
                    };
                  }
                  return {
                    InputFormType.normal: '',
                  };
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
                controller: confirmPasswordController,
                obscureText: true,
                onChange: (value) {
                  setState(() {
                    confirmPasswordController.text = value;
                  });
                },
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
                onPressed: () async {
                  bool isFormFieldValidate =
                      isPasswordFieldValidate && isConfirmPasswordFieldValidate;
                  if (_formPasswordKey.currentState!.validate() &&
                      isFormFieldValidate) {
                    await authProvider
                        .resetPassword(
                          context,
                          data: {"password": password},
                          token: widget.token!,
                        )
                        .then(
                          (value) => successDialog(
                            word.resetNewPasswordSuccess,
                            onCallback: () {
                              Future.delayed(const Duration(milliseconds: 700),
                                  () {
                                Navigator.of(context).pop();
                              });
                            },
                          ),
                        )
                        .onError(
                          (error, stackTrace) => errorDialog(
                            authProvider.errorMessage,
                          ),
                        );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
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
