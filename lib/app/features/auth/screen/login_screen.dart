import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/features/auth/provider/auth_provider.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/utils/text_field_utils.dart';
import 'package:inside_golf_mobile/app/widget/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widget/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widget/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widget/text_field/custom_text_field.dart';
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
  int i = 0;
  TextEditingController emailControllerTxt = TextEditingController();
  TextEditingController passwordControllerTxt = TextEditingController();
  bool isLoading = false;

  @override
  void dispose() {
    emailControllerTxt.dispose();
    passwordControllerTxt.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return LoaderWrapper(
      isLoading: isLoading,
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(word.wantConnect, style: textTheme.titleSmall!),
              const SizedBox(height: 8,),
              Text(word.connectInstruction, style: textTheme.displayLarge!),
              loginForm(word, textTheme),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget loginForm(AppLocalizations word, TextTheme textTheme) {
    AuthProvider authProvider =
        Provider.of<AuthProvider>(context, listen: false);
    bool fieldHasError = false;

    signIn() async {
      if (_formKey.currentState!.validate()) {
        if (fieldHasError) {
          return;
        }
        try {
          setState(() => isLoading = true);
          await authProvider.login(context, {
            'email': emailControllerTxt.text,
            'password': passwordControllerTxt.text
          });
        } finally {
          setState(() => isLoading = false);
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
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTextField(
                controller: emailControllerTxt,
                labelText: word.id,
                hintText: word.enterEmail,
                onChange: (value) {
                  emailControllerTxt.text = value;
                },
                validator: (value) {
                  if (value!.isEmpty) {
                    setState(() => fieldHasError = true);
                    return {
                      InputFormType.error: word.caseEmptyError,
                    };
                  } else if (!EmailValidator.validate(value.trim())) {
                    setState(() => fieldHasError = true);
                    return {
                      InputFormType.error: word.emailInvalid,
                    };
                  } else {
                    setState(() => fieldHasError = false);
                    return {InputFormType.normal: ''};
                  }
                },
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextField(
                controller: passwordControllerTxt,
                labelText: word.password,
                hintText: word.password,
                obscureText: true,
                onChange: (value) {
                  passwordControllerTxt.text = value;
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
                      InputFormType.warning: word.fieldNotEnougthLength,
                    };
                  } else if (value.length >= 8) {
                    setState(() => fieldHasError = false);
                    return {
                      InputFormType.normal: '',
                    };
                  }
                  return null;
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
                    color: AppColors.blue80,
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextButton(
                text: word.validate,
                backgroundColor: AppColors.green60,
                onPressed: () async {
                  signIn();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
