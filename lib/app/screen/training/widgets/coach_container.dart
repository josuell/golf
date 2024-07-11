import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/profil/coach_model.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/custom_circle_avatar.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CoachContainer extends StatelessWidget {
  final List<CoachModel> coaches;
  const CoachContainer({super.key, required this.coaches});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: coaches.length,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        final coach = coaches[index];
        return avatarWithBottomText(
          imageUrl: coach.imageUrl!,
          name: coach.lastname!,
          textTheme: textTheme,
        );
      },
    );
    // return GridView.count(
    //   crossAxisCount: 2,
    //   shrinkWrap: true,
    //   padding: EdgeInsets.zero,
    //   childAspectRatio: .5,
    //   children: List.generate(
    //     coaches.length,
    //     (index) => avatarWithBottomText(
    //       imageUrl: coaches[index].imageUrl!,
    //       name: coaches[index].fullname!,
    //       textTheme: textTheme,
    //     ),
    //   ),
    // );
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
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: textTheme.displayMedium!.copyWith(fontWeight: FontWeight.bold),
        )
      ],
    );
  }
}
