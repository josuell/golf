import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/screen/training/prgram/complete_program_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_text_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_column_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class ProgramInfoScreen extends StatefulWidget {
  const ProgramInfoScreen({super.key});

  @override
  State<ProgramInfoScreen> createState() => _ProgramInfoScreenState();
}

class _ProgramInfoScreenState extends State<ProgramInfoScreen> {
  int? maxLines = 6;
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(bottom: 100),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: 294,
                      width: double.maxFinite,
                      child: Stack(
                          alignment: Alignment.center,
                          // fit: StackFit.expand,
                          children: [
                            Image.asset(
                              AppImageAssets.photo2,
                              fit: BoxFit.cover,
                              height: double.maxFinite,
                              width: double.maxFinite,
                            ),
                            IconButton(
                                onPressed: () {},
                                icon: const Icon(
                                  FontAwesomeIcons.play,
                                  color: Colors.white,
                                  size: 77,
                                )),
                            Positioned(
                                top: 0,
                                child: Container(
                                  padding: const EdgeInsets.only(top: 30),
                                  width: MediaQuery.of(context).size.width,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: CustomBackButton(
                                          isTransparent: true,
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Expanded(
                                        child: Center(
                                          child: Text(
                                            "Objectif 90",
                                            style: textTheme.titleSmall!
                                                .copyWith(color: Colors.white),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ))
                          ]),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "Bienvenue dans Objectif 90",
                                  overflow: TextOverflow.clip,
                                  style: textTheme.titleSmall!.copyWith(
                                      fontSize: 24,
                                      overflow: TextOverflow.clip),
                                ),
                              ),
                              const SizedBox(
                                width: 20,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomColumnButton(
                                      leading: SvgPicture.asset(
                                        AppIconAssets.blueCalendarIcon,
                                        height: 35,
                                        width: 35,
                                        fit: BoxFit.cover,
                                      ),
                                      text: Text(word.finished,
                                          style: textTheme.displayMedium!
                                              .copyWith(
                                                  color: ColorsPallete.blue80,
                                                  fontSize: 10,
                                                  fontWeight:
                                                      FontWeight.bold))),
                                  const SizedBox(
                                    width: 20,
                                  ),
                                  CustomColumnButton(
                                      leading: SvgPicture.asset(
                                        AppIconAssets.shareIcon,
                                        height: 35,
                                        width: 35,
                                        fit: BoxFit.cover,
                                      ),
                                      text: Text(word.share,
                                          style: textTheme.displayMedium!
                                              .copyWith(
                                                  color: ColorsPallete.blue80,
                                                  fontSize: 10,
                                                  fontWeight:
                                                      FontWeight.bold))),
                                ],
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            "Avec cette formation d'entrainement sur 6 ÉTAPES, vous allez découvrir comment passer enfin le cap des 90 coups et devenir un joueur bogey player's, 18 hcp ! \n\nSuivez 6 NIVEAUX à votre RYTHME pour valider les objectifs les uns après les autres et jouer enfin les 90 coups !",
                            style: textTheme.displaySmall!.copyWith(
                                color: ColorsPallete.blue80,
                                fontWeight: FontWeight.bold),
                            maxLines: maxLines,
                            overflow: TextOverflow.clip,
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          GestureDetector(
                            onTap: () {
                              if (maxLines == null) {
                                setState(() {
                                  maxLines = 6;
                                });
                              } else {
                                setState(() {
                                  maxLines = null;
                                });
                              }
                            },
                            child: Text(
                              maxLines == null ? word.seeLess : word.seeMore,
                              style: textTheme.displayMedium!.copyWith(
                                  decoration: TextDecoration.underline,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                                color: ColorsPallete.blue80,
                                borderRadius: BorderRadius.circular(16)),
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  word.informations.toUpperCase(),
                                  style: textTheme.titleSmall!.copyWith(
                                    color: Colors.white,
                                    fontSize: 20,
                                  ),
                                ),
                                ExpandedTextsBloc(
                                    addDivider: false,
                                    leading: Text(
                                      word.goal,
                                      style: textTheme.displayMedium!.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    ending: Text(
                                      "Scoring",
                                      style: textTheme.displayMedium!.copyWith(
                                        color: ColorsPallete.grey10,
                                        fontSize: 14,
                                      ),
                                    )),
                                ExpandedTextsBloc(
                                    addDivider: false,
                                    leading: Text(
                                      word.level,
                                      style: textTheme.displayMedium!.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    ending: Text(
                                      "Semi-confirmé",
                                      style: textTheme.displayMedium!.copyWith(
                                        color: ColorsPallete.grey10,
                                        fontSize: 14,
                                      ),
                                    )),
                                ExpandedTextsBloc(
                                    addDivider: false,
                                    leading: Text(
                                      word.duration,
                                      style: textTheme.displayMedium!.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    ending: Text(
                                      "30 minutes",
                                      style: textTheme.displayMedium!.copyWith(
                                        color: ColorsPallete.grey10,
                                        fontSize: 14,
                                      ),
                                    )),
                                Text(
                                  word.needs,
                                  style: textTheme.displayMedium!.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Column(
                                  children: List.generate(
                                      5,
                                      (index) => Text(
                                            "- besoin n°$index",
                                            style: textTheme.displayMedium!
                                                .copyWith(
                                              color: ColorsPallete.grey10,
                                              fontSize: 12,
                                            ),
                                          )),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            Container(
              height: 192,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(.18),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: const Offset(0, -8))
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomTextButton(
                        text: word.viewFullProgram,
                        onPressed: () => pushWithNavBar(context,
                                MaterialPageRoute(builder: (_) {
                              return const CompleteProgram();
                            }))),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomTextButton(
                        text: word.buyProgram,
                        backgroundColor: ColorsPallete.blue80,
                        onPressed: () => pushWithNavBar(context,
                                MaterialPageRoute(builder: (_) {
                              return const CompleteProgram();
                            })))
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
