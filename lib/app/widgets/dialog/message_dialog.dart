import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';

class MessageDialog extends StatefulWidget {
  final String text;
  final String? primaryButtonText;
  final String? secondaryButtonText;
  final String? tertiaryButtonText;
  final void Function()? primaryButtonAction;
  final void Function()? secondaryButtonAction;
  final void Function()? tertiaryButtonAction;
  final bool? primaryButtonIsVisible;
  final bool? addCancelButton;
  final bool? autoCloseOnPrimaryButtonClicked;
  final bool? autoCloseOnSencondButtonClicked;
  final bool? autoCloseOnTertiaryButtonClicked;
  final Color? primaryButtonColor;
  final Color? secondaryButtonColor;
  final Color? tertiaryButtonColor;
  final DialogType? dialogType;
  final Widget? customIcon;
  const MessageDialog({
    super.key,
    required this.text,
    this.primaryButtonText,
    this.secondaryButtonText = "",
    this.primaryButtonAction,
    this.secondaryButtonAction,
    this.addCancelButton = false,
    this.autoCloseOnPrimaryButtonClicked = true,
    this.autoCloseOnSencondButtonClicked = true,
    this.primaryButtonColor,
    this.secondaryButtonColor = ColorsPallete.red70,
    this.dialogType = DialogType.success,
    this.customIcon,
    this.primaryButtonIsVisible = true,
    this.tertiaryButtonText = "",
    this.tertiaryButtonAction,
    this.autoCloseOnTertiaryButtonClicked = true,
    this.tertiaryButtonColor = ColorsPallete.blue80,
  });

  @override
  State<MessageDialog> createState() => _MessageDialogState();
}

class _MessageDialogState extends State<MessageDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Center(
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AlertDialog(
          icon: SizedBox(
            height: 120,
            width: 120,
            child: (widget.dialogType! == DialogType.custom &&
                    widget.customIcon != null)
                ? widget.customIcon
                : Image.asset(dialogIconPath()),
          ),
          insetPadding: const EdgeInsets.symmetric(horizontal: 16),
          content: SizedBox(
            height: 100,
            child: Center(
              child: Text(
                widget.text,
                textAlign: TextAlign.center,
                style: textTheme.titleSmall!.copyWith(
                  fontSize: 20,
                  color: ColorsPallete.blue80,
                ),
              ),
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 30),
          actions: [
            Column(
              children: [
                Visibility(
                  visible: widget.primaryButtonIsVisible!,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: CustomTextButton(
                      text: widget.primaryButtonText ?? "OK",
                      backgroundColor:
                          widget.primaryButtonColor ?? dialogColor(),
                      onPressed: () {
                        _controller.reverse();
                        if (widget.primaryButtonAction != null) {
                          widget.primaryButtonAction!();
                        }
                        if (widget.autoCloseOnPrimaryButtonClicked!) {
                          Future.delayed(const Duration(milliseconds: 700), () {
                            Navigator.of(context).pop();
                          });
                        }
                      },
                    ),
                  ),
                ),
                Visibility(
                  visible: widget.tertiaryButtonText!.isNotEmpty,
                  child: Container(
                    margin: const EdgeInsets.only(top: 15),
                    child: CustomTextButton(
                      text: widget.tertiaryButtonText ?? "",
                      backgroundColor: widget.tertiaryButtonColor,
                      onPressed: () {
                        _controller.reverse();
                        if (widget.tertiaryButtonAction != null) {
                          widget.tertiaryButtonAction!();
                        }
                        if (widget.autoCloseOnTertiaryButtonClicked!) {
                          Future.delayed(const Duration(milliseconds: 700), () {
                            Navigator.of(context).pop();
                          });
                        }
                      },
                    ),
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                Visibility(
                  visible: widget.secondaryButtonText!.isNotEmpty ||
                      widget.addCancelButton!,
                  child: CustomTextButton(
                    text: widget.addCancelButton!
                        ? AppLocalizations.of(context)!.cancel
                        : widget.secondaryButtonText ?? "",
                    backgroundColor: widget.secondaryButtonColor,
                    onPressed: () {
                      _controller.reverse();
                      if (widget.secondaryButtonAction != null) {
                        widget.secondaryButtonAction!();
                      }
                      if (widget.autoCloseOnSencondButtonClicked!) {
                        Future.delayed(const Duration(milliseconds: 700), () {
                          Navigator.of(context).pop();
                        });
                      }
                    },
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  String dialogIconPath() {
    switch (widget.dialogType) {
      case DialogType.error:
        return AppIconAssets.errorIcon;
      case DialogType.success:
        return AppIconAssets.checkIcon;
      case DialogType.info:
        return AppIconAssets.questionIcon;

      default:
        return AppIconAssets.questionIcon;
    }
  }

  Color dialogColor() {
    switch (widget.dialogType) {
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
}

enum DialogType { error, info, success, custom }
