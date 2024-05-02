import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';

class CustomAppBar extends StatelessWidget implements PreferredSize {
  final Widget title;
  const CustomAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        children: [
          const CustomBackButton(),
          Center(
            child: title,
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
