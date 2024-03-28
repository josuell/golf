import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widget/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/app/widget/text_field/phone_number_text_field.dart';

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
            Text(word.createMyAccount, style: textTheme.titleSmall!),
            Text(word.createAccountInfo, style: textTheme.displayLarge!),
            signupForm(word),
          ],
        ),
      ),
    );
  }

  Widget signupForm(AppLocalizations word) {
    return Form(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextField(
            hintText: "DD/MM/YYYY",
            enableInput: false,
            onChange: (value) {},
            validator: (value) {
              return null;
            },
          ),
          const SizedBox(
            height: 16,
          ),
          CustomTextField(
            hintText: word.enterEmail,
            onChange: (value) {},
            validator: (value) {
              return null;
            },
          ),
          const SizedBox(
            height: 16,
          ),
          CustomTextField(
            hintText: word.password,
            onChange: (value) {},
            validator: (value) {
              return null;
            },
          ),
          const SizedBox(
            height: 16,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: CustomTextField(
                  hintText: word.yourFirstName,
                  onChange: (value) {},
                  validator: (value) {
                    return null;
                  },
                ),
              ),
              const SizedBox(
                width: 16,
              ),
              Expanded(
                child: CustomTextField(
                  hintText: word.yourName,
                  onChange: (value) {},
                  validator: (value) {
                    return null;
                  },
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 16,
          ),
          PhoneNumberTextField(onValueChanged: (value) {
            print(value.completeNumber);
          })
        ],
      ),
    );
  }
}
