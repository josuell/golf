import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widget/avatar/custom_circle_avatar.dart';
import 'package:inside_golf_mobile/app/widget/button/custom_text_button.dart';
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
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              word.profil,
              style: textTheme.titleMedium,
            ),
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
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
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
                          style: textTheme.labelLarge,
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  Column(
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
                  const Spacer(),
                  Container(
                    height: 40,
                    width: 1,
                    color: AppColors.grey20,
                  ),
                  const Spacer(),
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
                  const Spacer(),
                  Container(
                    height: 40,
                    width: 1,
                    color: AppColors.grey20,
                  ),
                  const Spacer(),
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
                  const Spacer()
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
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    informationRow(context, textTheme, word.age, "42 ans"),
                    informationRow(context, textTheme, word.city, "Paris"),
                    informationRow(
                        context, textTheme, word.phone, "06.77.85.43.21"),
                    informationRow(context, textTheme, word.country, "France"),
                    informationRow(context, textTheme, word.email,
                        "thomasdupond@gmail.com"),
                    informationRow(
                        context, textTheme, word.password, "*********"),
                    informationRow(
                        context, textTheme, word.subscription, "Premium"),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child:
                    CustomTextButton(text: word.updateInfo, onPressed: () {}),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: CustomTextButton(
                  text: word.logout,
                  onPressed: () {},
                  backgroundColor: AppColors.blue80,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: GestureDetector(
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    height: 59,
                    decoration: BoxDecoration(
                        color: AppColors.blue,
                        borderRadius: BorderRadius.circular(16)),
                    child: Row(
                      children: [
                        avatarsContainer(4),
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                height: double.maxFinite,
                                width: 2,
                                color: AppColors.blue80,
                              ),
                              const Spacer(),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    word.inviteFriends,
                                    style: textTheme.titleSmall!
                                        .copyWith(fontSize: 18),
                                  ),
                                  Text(
                                    word.inviteFriends2,
                                    style: textTheme.labelLarge,
                                  )
                                ],
                              ),
                              const Spacer(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            ]),
          ),
        ],
      ),
    );
  }

  Widget informationRow(BuildContext context, TextTheme theme,
      String textToDisplay, String value) {
    return SizedBox(
      height: 54,
      child: Column(
        children: [
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                textToDisplay,
                style: theme.labelLarge,
              ),
              Text(
                value,
                style: theme.labelLarge,
              )
            ],
          ),
          const Spacer(),
          const Divider(
            color: AppColors.grey30,
            height: 1,
          )
        ],
      ),
    );
  }

  Widget avatarsContainer(int totalItems) {
    return Expanded(
      child: Center(
        child: SizedBox(
          // color: Colors.black,
          height: 43,
          width: (totalItems * 30),
          // padding: const EdgeInsets.all(4),
          child: Stack(
            alignment: Alignment.center,
            children: List.generate(4, (index) => userAvatarWidget(index)),
          ),
        ),
      ),
    );
  }

  Widget userAvatarWidget(int index) {
    // double offsetX = (index - totalItems ~/ 2) * 20.0;
    return Positioned(
      left: index == 0 ? 0 : index * 25,
      child: Container(
        width: 43,
        height: 43,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100), color: AppColors.blue),
        child: Padding(
            padding: const EdgeInsets.all(3),
            child: CustomCircleAvatar(
              image: Image.asset(
                AppImageAssets.photo,
                fit: BoxFit.cover,
              ),
            )),
      ),
    );
  }
}
