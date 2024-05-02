import 'package:flutter/material.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../widgets/button/custom_text_button.dart';

class Layout extends StatefulWidget {
  final String title;
  final String buttonText;
  final Widget cardContent;
  final bool isBackgroundDark;
  final double? widthCard;
  final double? heigthCard;

  const Layout(
      {super.key,
      required this.title,
      required this.buttonText,
      required this.cardContent,
      this.isBackgroundDark = true,
      this.widthCard,
      this.heigthCard});

  @override
  State<Layout> createState() => _LayoutState();
}

class _LayoutState extends State<Layout> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
          color: widget.isBackgroundDark
              ? ColorsPallete.blue80
              : ColorsPallete.white),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            const SizedBox(
              height: 24.0,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.title,
                  style: textTheme.headlineSmall!.copyWith(
                      color: !widget.isBackgroundDark
                          ? ColorsPallete.blue80
                          : ColorsPallete.white,
                      fontWeight: FontWeight.w700),
                ),
                const SizedBox(
                  width: 24,
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width / 3,
                  child: CustomTextButton(
                    text: widget.buttonText,
                    onPressed: () {},
                    backgroundColor: !widget.isBackgroundDark
                        ? ColorsPallete.blue
                        : ColorsPallete.white,
                    foregroundColor: ColorsPallete.green60,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 21,
            ),
            SizedBox(
                width:
                    widget.widthCard ?? MediaQuery.of(context).size.width / 0.5,
                height: widget.heigthCard ??
                    MediaQuery.of(context).size.height / 3.5,
                child: widget.cardContent),
            const SizedBox(
              height: 21,
            ),
          ],
        ),
      ),
    );
  }
}
