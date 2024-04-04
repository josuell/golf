import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widget/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widget/text_field/custom_text_field.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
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
            Text(word.wantConnect, style: textTheme.titleSmall!),
            Text(word.connectInstruction, style: textTheme.displayLarge!),
            resetPasswordForm(word, textTheme),
            const SizedBox(
              height: 20,
            ),
          ],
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
                hintText: word.enterEmail,
                onChange: (value) {},
                validator: (value) {
                  if (value!.isEmpty) {
                    return word.caseEmptyError;
                  } else if (!EmailValidator.validate(value)) {
                    return word.emailInvalid;
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextField(
                hintText: word.password,
                obscureText: true,
                onChange: (value) {},
                validator: (value) {
                  if (value!.isEmpty) {
                    return word.caseEmptyError;
                  } else if (value.length < 8) {
                    return word.lowPasswordSecurity;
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
                  showModalBottomSheet(
                      context: context,
                      builder: (_) {
                        return Container(
                          child: Center(child: Text("Bonjour")),
                        );
                      });
                },
                child: Text(
                  word.forgotPassword,
                  style: textTheme.displaySmall!.copyWith(
                    color: AppColors.darkBlue,
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextButton(
                text: word.connect,
                backgroundColor: AppColors.green,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    print("Mety");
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
