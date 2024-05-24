import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';

class CustomAppBar extends StatelessWidget implements PreferredSize {
  final String title;
  const CustomAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const CustomBackButton(),
          Expanded(
            child: Center(
              child: Text(
                title,
                style: textTheme.titleSmall,
                overflow: TextOverflow.clip,
                textAlign: TextAlign.center,
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  // TODO: implement child
  Widget get child => throw UnimplementedError();

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
