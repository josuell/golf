import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import 'common.dart';

class DialogUtils {
  static String dialogIconPath(DialogType dialogType) {
    switch (dialogType) {
      case DialogType.error:
        return AppIconAssets.errorIcon;
      case DialogType.success:
        return AppIconAssets.circleCheckIcon;
      case DialogType.info:
        return AppIconAssets.questionIcon;
      default:
        return AppIconAssets.questionIcon;
    }
  }

  static Color dialogColor(DialogType dialogType) {
    switch (dialogType) {
      case DialogType.error:
        return ColorsPallete.red70;
      case DialogType.success:
        return ColorsPallete.green60;
      case DialogType.info:
        return ColorsPallete.blue80;

      default:
        return ColorsPallete.green60;
    }
  }

  static void snackBar(
    BuildContext context, {
    required String message,
    final Color? backgroundColor = ColorsPallete.red70,
    final Color? forgroundColor = Colors.white,
    final DialogType? dialogType = DialogType.error,
  }) {
    Flushbar(
      message: message,
      messageSize: 14,
      maxWidth: MediaQuery.of(context).size.width - 15,
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      backgroundColor: dialogColor(dialogType!),
      borderRadius: BorderRadius.circular(10),
      duration: const Duration(seconds: 3),
      animationDuration: const Duration(milliseconds: 500),
    ).show(context);
  }

  static void showMessageDialog(
    BuildContext context, {
    required String text,
    final String? primaryButtonText,
    final String? secondaryButtonText = "",
    final String? tertiaryButtonText = "",
    final Color? tertiaryTextColor,
    final Color? tertiaryBorderColor,
    final void Function(BuildContext context)? primaryButtonAction,
    final void Function(BuildContext context)? secondaryButtonAction,
    final void Function(BuildContext context)? tertiaryButtonAction,
    final bool? primaryButtonIsVisible = true,
    final bool? addCancelButton = false,
    final bool? autoCloseOnPrimaryButtonClicked = true,
    final bool? autoCloseOnSencondButtonClicked = true,
    final bool? autoCloseOnTertiaryButtonClicked = true,
    final Color? primaryButtonColor,
    final Color? secondaryButtonColor = ColorsPallete.red70,
    final Color? tertiaryButtonColor = ColorsPallete.blue80,
    final DialogType? dialogType = DialogType.success,
    final Widget? customIcon,
    final bool? barrierDismissible = false,
  }) {
    bool ignoring = false;
    showGeneralDialog(
      context: context,
      transitionDuration: const Duration(milliseconds: 700),
      barrierDismissible: barrierDismissible!,
      barrierLabel: "Bonjour",
      transitionBuilder: (ctx, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: Tween<double>(begin: 0.0, end: 1.0).animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.elasticOut,
            ),
          ),
          child: AlertDialog(
            icon: SizedBox(
              height: 120,
              width: 120,
              child: (dialogType! == DialogType.custom && customIcon != null) ? customIcon : Image.asset(dialogIconPath(dialogType)),
            ),
            insetPadding: const EdgeInsets.symmetric(horizontal: 16),
            content: AnnotatedRegion<SystemUiOverlayStyle>(
              value: SystemUiOverlayStyle.dark,
              child: MediaQuery(
                  data: MediaQuery.of(context).copyWith(
                    textScaler: const TextScaler.linear(.95),
                  ),
                  child: SizedBox(
                    height: 100,
                    child: Center(
                      child: Text(
                        text,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          color: ColorsPallete.blue80,
                          fontWeight: FontWeight.bold,
                          height: 1,
                        ),
                      ),
                    ),
                  )),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 30),
            actions: [
              Column(
                children: [
                  Visibility(
                    visible: primaryButtonIsVisible!,
                    child: SizedBox(
                      width: double.maxFinite,
                      child: IgnorePointer(
                        ignoring: ignoring,
                        child: AnnotatedRegion<SystemUiOverlayStyle>(
                          value: SystemUiOverlayStyle.dark,
                          child: MediaQuery(
                              data: MediaQuery.of(context).copyWith(
                                textScaler: const TextScaler.linear(.95),
                              ),
                              child: CustomTextButton(
                                text: primaryButtonText ?? "OK",
                                backgroundColor: primaryButtonColor ?? dialogColor(dialogType),
                                onPressed: () {
                                  ignoring = true;
                                  if (primaryButtonAction != null) {
                                    primaryButtonAction(ctx);
                                  }
                                  if (autoCloseOnPrimaryButtonClicked!) {
                                    Navigator.of(ctx).pop();
                                  }
                                },
                              )),
                        ),
                      ),
                    ),
                  ),
                  Visibility(
                    visible: tertiaryButtonText!.isNotEmpty,
                    child: Container(
                      margin: const EdgeInsets.only(top: 15),
                      child: IgnorePointer(
                        ignoring: ignoring,
                        child: AnnotatedRegion<SystemUiOverlayStyle>(
                          value: SystemUiOverlayStyle.dark,
                          child: MediaQuery(
                              data: MediaQuery.of(context).copyWith(
                                textScaler: const TextScaler.linear(.95),
                              ),
                              child: CustomTextButton(
                                tertiaryBorderColor: tertiaryBorderColor,
                                foregroundColor: tertiaryTextColor,
                                text: tertiaryButtonText,
                                backgroundColor: tertiaryButtonColor,
                                onPressed: () {
                                  ignoring = true;
                                  if (tertiaryButtonAction != null) {
                                    tertiaryButtonAction(ctx);
                                  }
                                  if (autoCloseOnTertiaryButtonClicked!) {
                                    Navigator.of(ctx).pop();
                                  }
                                },
                              )),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Visibility(
                    visible: secondaryButtonText!.isNotEmpty || addCancelButton!,
                    child: IgnorePointer(
                      ignoring: ignoring,
                      child: AnnotatedRegion<SystemUiOverlayStyle>(
                        value: SystemUiOverlayStyle.dark,
                        child: MediaQuery(
                            data: MediaQuery.of(context).copyWith(
                              textScaler: const TextScaler.linear(.95),
                            ),
                            child: CustomTextButton(
                              text: addCancelButton! ? AppLocalizations.of(context)!.cancel : secondaryButtonText,
                              backgroundColor: secondaryButtonColor,
                              onPressed: () {
                                ignoring = true;
                                if (secondaryButtonAction != null) {
                                  secondaryButtonAction(ctx);
                                }
                                if (autoCloseOnSencondButtonClicked!) {
                                  Navigator.of(ctx).pop();
                                }
                              },
                            )),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
      pageBuilder: (context, animation, secondaryAnimation) => Container(),
    );
  }
}
