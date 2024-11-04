import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/profil/coach_model.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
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
        return Container(
          margin: const EdgeInsets.only(right: 15),
          child: avatarWithBottomText(
            imageUrl: coach.imageUrl!,
            name: coach.firstname!,
            textTheme: textTheme,
          ),
        );
      },
    );
  }

  Widget avatarWithBottomText({
    required String imageUrl,
    required String name,
    required TextTheme textTheme,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 42,
          height: 42,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            border: Border.all(
              color: ColorsPallete.blue80,
              width: 2,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: CustomCachedImage(
              imageUrl: imageUrl,
            ),
          ),
        ),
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
