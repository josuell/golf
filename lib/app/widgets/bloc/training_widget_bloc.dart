import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';

class TrainingWidgetBloc extends StatelessWidget {
  final String title;
  final String? buttonText;
  final void Function() onButtonPressed;
  final double? height;
  final bool? isDarker;
  final Widget content;
  const TrainingWidgetBloc({
    super.key,
    required this.title,
    this.buttonText,
    this.height = 300,
    this.isDarker = true,
    required this.content,
    required this.onButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      width: MediaQuery.of(context).size.width,
      height: height,
      color: isDarker! ? ColorsPallete.blue80 : Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleSmall!.copyWith(
                        fontSize: 20,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 114,
                    child: CustomTextButton(
                      height: 32,
                      text: buttonText ?? word.see,
                      backgroundColor:
                          isDarker! ? ColorsPallete.blue : Colors.white,
                      foregroundColor: ColorsPallete.green60,
                      onPressed: () => onButtonPressed(),
                    ),
                  )
                ],
              ),
            ),
            Expanded(
              child: content,
            ),
          ],
        ),
      ),
    );
  }
}
