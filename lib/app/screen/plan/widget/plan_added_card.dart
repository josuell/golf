import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class PlanAddedCard extends StatelessWidget {
  final String navigationType;

  const PlanAddedCard({super.key, required this.navigationType});

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    TextStyle textStyle = Theme.of(context)
        .textTheme
        .labelMedium!
        .copyWith(color: ColorsPallete.blue80, fontWeight: FontWeight.bold);

    String getNavigationIcon() {
      switch (navigationType) {
        case 'PRACTICE':
          return AppIconAssets.practiceIcon;
        // case 'game':
        //   return AppIconAssets.gameIcon;
        // case 'training':
        //   return AppIconAssets.trainingIcon;
        default:
          return AppIconAssets.practiceIcon;
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        margin: const EdgeInsets.only(top: 24),
        decoration: const BoxDecoration(
            color: ColorsPallete.blue,
            borderRadius: BorderRadius.all(Radius.circular(8.0))),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 19, horizontal: 18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
                  SvgPicture.asset(
                    height: 50,
                    getNavigationIcon(),
                    fit: BoxFit.cover,
                  ),
                  Text(
                    "Practice",
                    style: textTheme.bodyLarge!.copyWith(
                        color: ColorsPallete.blue80,
                        fontWeight: FontWeight.w700),
                  )
                ],
              ),
              const SizedBox(
                width: 15.42,
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  AppImageAssets.step,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Lundi : 9h 30", style: textStyle),
                  Text('Secteur : Putting', style: textStyle),
                  Text('Thème : Contact', style: textStyle),
                  Text('Temps : 30 min', style: textStyle)
                ],
              ),
              const SizedBox(
                width: 12,
              ),
              Expanded(
                child: Column(
                  children: [
                    SvgPicture.asset(
                      height: 40,
                      AppIconAssets.editIcon,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    SvgPicture.asset(
                      height: 40,
                      AppIconAssets.deleteIcon,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
