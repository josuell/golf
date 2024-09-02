import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CustomAppBar extends StatefulWidget {
  final String title;
  final bool? isWhite;
  final void Function()? onPressed;
  final bool? autoPop;
  const CustomAppBar({
    super.key,
    required this.title,
    this.isWhite = false,
    this.onPressed,
    this.autoPop = true,
  });

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();
}

class _CustomAppBarState extends State<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      // margin: const EdgeInsets.only(top: 15),
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomBackButton(
            isWhite: widget.isWhite,
            onPressed: () {
              if (widget.onPressed != null) {
                widget.onPressed!();
              }
              if (widget.autoPop!) {
                Navigator.pop(context);
              }
            },
          ),
          const SizedBox(
            width: 7,
          ),
          Expanded(
            child: Text(
              
              widget.title,
              style: textTheme.titleSmall!.copyWith(
                color: widget.isWhite == false
                    ? ColorsPallete.blue80
                    : Colors.white,
                fontSize: 20,
              ),
              overflow: TextOverflow.clip,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(
            width: 45,
          )
        ],
      ),
    );
  }
}
