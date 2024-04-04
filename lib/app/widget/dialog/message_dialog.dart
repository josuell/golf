import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/widget/button/custom_text_button.dart';

class MessageDialog extends StatefulWidget {
  final String text;
  final String? buttonText;
  const MessageDialog({
    super.key,
    required this.text,
    this.buttonText,
  });

  @override
  State<MessageDialog> createState() => _MessageDialogState();
}

class _MessageDialogState extends State<MessageDialog> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return AlertDialog(
      scrollable: true,
      icon: SizedBox(
        height: 120,
        width: 120,
        child: Image.asset(AppAssets.checkIcon),
      ),
      content: SizedBox(
        height: 100,
        child: Center(
          child: Text(
            widget.text,
            textAlign: TextAlign.center,
            style: textTheme.titleSmall!.copyWith(
              fontSize: 20,
              color: AppColors.darkBlue,
            ),
          ),
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 30),
      actions: [
        SizedBox(
          width: MediaQuery.of(context).size.width,
          child: CustomTextButton(
            text: widget.buttonText ?? "OK",
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ),
      ],
    );
  }
}
