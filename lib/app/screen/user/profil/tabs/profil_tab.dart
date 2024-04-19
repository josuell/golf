import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widget/button/icon_text_button.dart';

class ProfilTab extends StatefulWidget {
  const ProfilTab({super.key});

  @override
  State<ProfilTab> createState() => _ProfilTabState();
}

class _ProfilTabState extends State<ProfilTab> {
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          word!.profil,
          style: textTheme.titleMedium,
        ),
        SizedBox(
          width: MediaQuery.of(context).size.width,
          height: 238,
          child: Stack(
            children: [
              Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    AppImageAssets.photo,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            end: Alignment.bottomCenter,
                            begin: Alignment.topCenter,
                            colors: [
                          Colors.transparent,
                          Colors.white.withOpacity(.9)
                        ])),
                  )
                ],
              ),
              Positioned(
                bottom: 0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Thomas Dupond",
                      style: textTheme.titleSmall,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      "${word.membership} 12/05/2022",
                      style: textTheme.labelMedium,
                    )
                  ],
                ),
              )
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: const EdgeInsets.only(right: 20),
              child: Column(
                children: [
                  Text(
                    "5",
                    style: textTheme.titleSmall,
                  ),
                  Text(
                    "HCP",
                    style: textTheme.labelMedium,
                  )
                ],
              ),
            ),
            Container(
              height: 40,
              width: 1,
              color: AppColors.grey20,
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Text(
                    "24",
                    style: textTheme.titleSmall,
                  ),
                  Text(
                    "Training",
                    style: textTheme.labelMedium,
                  )
                ],
              ),
            ),
            Container(
              height: 40,
              width: 1,
              color: AppColors.grey20,
            ),
            Container(
              margin: const EdgeInsets.only(left: 20),
              child: Column(
                children: [
                  Text(
                    "4h45",
                    style: textTheme.titleSmall,
                  ),
                  Text(
                    "Temps total",
                    style: textTheme.labelMedium,
                  )
                ],
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: IconTextButton(
            text: word.favorites,
            onPressed: () {},
            icon: const Icon(
              Icons.star,
              color: AppColors.orange60,
            ),
            backgroundColor: AppColors.blue80,
          ),
        )
      ],
    );
  }
}
