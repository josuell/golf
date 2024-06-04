import 'dart:io';

import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/features/auth/provider/auth_provider.dart';
import 'package:inside_golf_mobile/app/screen/navbar_main_screen.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/text_field_utils.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  final void Function() onResetPassword;
  const LoginScreen({
    super.key,
    required this.onResetPassword,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String email = "";
  String password = "";
  bool isLoading = false;

  bool emailFieldValidate = false;
  bool passwordFieldValidate = false;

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
                            word.wantConnect,
                            style: textTheme.titleSmall!.copyWith(
                              color: ColorsPallete.blue80,
                            ),
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Text(
                            word.connectInstruction,
                            style: textTheme.displayLarge!.copyWith(
                              color: ColorsPallete.blue80,
                            ),
                          ),
                          loginForm(word, textTheme),
                          const SizedBox(
                            height: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                )),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget loginForm(
    AppLocalizations word,
    TextTheme textTheme,
  ) {
    return Consumer<AuthProvider>(builder: (context, authProvider, _) {
      return Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTextField(
                labelText: word.id,
                hintText: word.enterEmail,
                inputType: TextInputType.emailAddress,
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
                  } else if (!EmailValidator.validate(value.trim())) {
                    return {
                      InputFormType.error: word.emailInvalid,
                    };
                  } else {
                    return {InputFormType.normal: ''};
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
                  } else if (value.isNotEmpty) {
                    return {
                      InputFormType.normal: '',
                    };
                  }
                  return null;
                },
                fieldValidatorStatus: (hasError) {
                  setState(() {
                    passwordFieldValidate = hasError;
                  });
                },
              ),
              const SizedBox(
                height: 5,
              ),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                  widget.onResetPassword();
                },
                child: Text(
                  word.forgotPassword,
                  style: textTheme.displaySmall!.copyWith(
                    color: ColorsPallete.blue80,
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextButton(
                text: word.validate,
                backgroundColor: ColorsPallete.green60,
                onPressed: () async {
                  bool isValidate = emailFieldValidate && passwordFieldValidate;
                  if (_formKey.currentState!.validate() && isValidate) {
                    signIn(authProvider);
                  }
                },
              ),
              const SizedBox(
                height: 28,
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 1,
                      color: ColorsPallete.blue80,
                    ),
                  ),
                  const SizedBox(
                    width: 16,
                  ),
                  Text(
                    word.or,
                    style: textTheme.displayLarge!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: ColorsPallete.blue80),
                  ),
                  const SizedBox(
                    width: 16,
                  ),
                  Expanded(
                    child: Container(
                      height: 1,
                      color: ColorsPallete.blue80,
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 28,
              ),
              IconTextButton(
                text: word.signInWithFacebook,
                backgroundColor: ColorsPallete.blueFacebook,
                icon: Image.asset(
                  AppImageAssets.facebook,
                ),
                onPressed: () {},
              ),
              const SizedBox(
                height: 12,
              ),
              IconTextButton(
                borderColor: ColorsPallete.blue80,
                text: word.signInWithGoogle,
                backgroundColor: Colors.white,
                foregroundColor: ColorsPallete.grey80,
                icon: Image.asset(
                  AppImageAssets.google,
                ),
                onPressed: () async {
                  try {
                    setState(() {
                      isLoading = true;
                    });
                    await authProvider.signingWithGoogle(context);
                    // ignore: use_build_context_synchronously
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => const NavbarMainScreen(),
                      ),
                    );
                  } catch (e) {
                    setState(() {
                      isLoading = false;
                    });
                    if (!e.toString().contains("Dissmiss")) {
                      errorDialog(authProvider.errorMessage);
                    }
                  }
                },
              ),
              const SizedBox(
                height: 12,
              ),
              Visibility(
                visible: Platform.isIOS,
                child: IconTextButton(
                  text: word.signInWithApple,
                  backgroundColor: Colors.black,
                  icon: Image.asset(
                    AppImageAssets.apple,
                  ),
                  onPressed: () async {
                    try {
                      setState(() {
                        isLoading = true;
                      });
                      await authProvider.sigingWithApple(context);
                      // ignore: use_build_context_synchronously
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => const NavbarMainScreen(),
                        ),
                      );
                    } catch (e) {
                      setState(() {
                        isLoading = false;
                      });
                      if (!e.toString().contains("canceled")) {
                        errorDialog(authProvider.errorMessage);
                      }
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  void signIn(AuthProvider authProvider) async {
    try {
      setState(() => isLoading = true);
      await authProvider.login(context, {'email': email, 'password': password});
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => const NavbarMainScreen(),
        ),
      );
    } catch (error) {
      setState(() {
        isLoading = false;
      });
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
