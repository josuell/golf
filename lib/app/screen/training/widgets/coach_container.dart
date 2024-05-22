import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/custom_circle_avatar.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CoachContainer extends StatelessWidget {
  final List<String> coaches;
  const CoachContainer({super.key, required this.coaches});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        children: List.generate(
            coaches.length,
            (index) => avatarWithBottomText(
                imageUrl: coaches[index], name: "name", textTheme: textTheme)));
  }

  Widget avatarWithBottomText({
    required String imageUrl,
    required String name,
    required TextTheme textTheme,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomCircleAvatar(
            fromUrl: true,
            imageUrl: imageUrl,
            borderColor: ColorsPallete.blue80),
        Text(
          name,
          style: textTheme.displayMedium!.copyWith(fontWeight: FontWeight.bold),
        )
      ],
    );
  }
}
