import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/auth/provider/auth_provider.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:inside_golf_mobile/utils/text_field_utils.dart';
import 'package:provider/provider.dart';

class ResetPasswordScreen extends StatefulWidget {
  final bool isEmailScreen;
  final String? token;
  final bool? isChangingPassword;
  const ResetPasswordScreen({
    super.key,
    required this.isEmailScreen,
    this.token = "",
    this.isChangingPassword = false,
  });

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formEmailKey = GlobalKey<FormState>();
  final _formPasswordKey = GlobalKey<FormState>();
  String actualPassword = "";
  String password = "";
  String email = "";

  String confirmPassword = "";
  TextEditingController confirmPasswordController = TextEditingController();

  bool isEmailFieldValidate = false;
  bool isPasswordFieldValidate = false;
  bool isConfirmPasswordFieldValidate = false;
  bool isActualPasswordFieldValidate = false;

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: const TextScaler.linear(.95),
      ),
      child: Consumer<AuthProvider>(builder: (context, authProvider, _) {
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
                                titleText(word),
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
                                        text: word.createYourNewPasswordInstruction,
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
                              widget.isEmailScreen ? sendMailForm(word, textTheme, authProvider) : resetPasswordForm(word, textTheme, authProvider),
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
      }),
    );
  }

  Widget sendMailForm(AppLocalizations word, TextTheme textTheme, AuthProvider authProvider) {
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
                  if (_formEmailKey.currentState!.validate() && isEmailFieldValidate) {
                    await authProvider
                        .sendMailToResetPassword(context, {
                          "email": email,
                        })
                        .then(
                          (value) => successDialog(
                            word.emailPasswordSendedSuccess,
                            onCallback: () {
                              Future.delayed(const Duration(milliseconds: 700), () {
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
              Visibility(
                visible: widget.isChangingPassword!,
                child: CustomTextField(
                  labelText: word.yourActualPassword,
                  hintText: word.yourActualPassword,
                  obscureText: true,
                  showInfoIcon: true,
                  onChange: (value) {
                    setState(() {
                      actualPassword = value;
                      confirmPasswordController.clear();
                      isConfirmPasswordFieldValidate = false;
                    });
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return {
                        InputFormType.error: word.caseEmptyError,
                      };
                    }
                    return {
                      InputFormType.normal: '',
                    };
                  },
                  fieldValidatorStatus: (hasError) {
                    setState(() {
                      isActualPasswordFieldValidate = hasError;
                    });
                  },
                ),
              ),
              const SizedBox(
                height: 20,
              ),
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
                  bool isFormFieldValidate = widget.isChangingPassword!
                      ? (isPasswordFieldValidate && isConfirmPasswordFieldValidate && isActualPasswordFieldValidate)
                      : (isPasswordFieldValidate && isConfirmPasswordFieldValidate);
                  if (_formPasswordKey.currentState!.validate() && isFormFieldValidate) {
                    if (widget.isChangingPassword!) {
                      await authProvider
                          .changePassword(
                            context,
                            data: {
                              "current_password": actualPassword,
                              "new_password": password,
                              "confirm_password": confirmPasswordController.text,
                            },
                          )
                          .then(
                            (value) => successDialog(
                              word.resetNewPasswordSuccess,
                              onCallback: () {
                                Future.delayed(const Duration(milliseconds: 700), () {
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
                    } else {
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
                                Future.delayed(const Duration(milliseconds: 700), () {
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
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  String titleText(AppLocalizations word) {
    if (widget.isEmailScreen) {
      return word.resetMyPassword;
    } else {
      if (widget.isChangingPassword!) {
        return word.changeMyPassword;
      } else {
        return word.createYourNewPassword;
      }
    }
  }

  void successDialog(String message, {void Function()? onCallback}) {
    DialogUtils.showMessageDialog(
      context,
      text: message,
      dialogType: DialogType.success,
      primaryButtonAction: (ctx) {
        if (onCallback != null) {
          onCallback();
        }
      },
    );
  }

  void errorDialog(String message) {
    DialogUtils.showMessageDialog(
      context,
      text: message,
      dialogType: DialogType.error,
    );
  }
}
