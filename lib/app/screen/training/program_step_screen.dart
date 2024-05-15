import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/coach_container.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class ProgramStepScreen extends StatefulWidget {
  const ProgramStepScreen({super.key});

  @override
  State<ProgramStepScreen> createState() => _ProgramStepScreenState();
}

class _ProgramStepScreenState extends State<ProgramStepScreen> {
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Expanded(
        child: SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 177,
            child: Stack(
              alignment: Alignment.center,
              children: [
                const CustomCachedImage(imageUrl: ""),
                Positioned.fill(
                    child: Center(
                  child: Container(
                    padding: const EdgeInsets.only(top: 30),
                    width: MediaQuery.of(context).size.width,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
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
                              "Plan étape 1",
                              style: textTheme.titleSmall!
                                  .copyWith(color: Colors.white),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Comment jouer 90 coups en 6 semaines d’entrainements ! ",
                  overflow: TextOverflow.clip,
                  style: textTheme.displayMedium!
                      .copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: ColorsPallete.blue),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Expanded(
                              child: CoachContainer(
                            coaches: ["url1", "url2"],
                          )),
                          verticalDivider(),
                          Text(
                            "Leçons : 5",
                            style: textTheme.displayLarge!.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          verticalDivider(),
                          SvgPicture.asset(
                            AppIconAssets.browserIcon,
                            height: 15,
                            width: 17,
                            fit: BoxFit.cover,
                          ),
                          Text(
                            "45 mins",
                            style: textTheme.displayLarge!.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(word.realize, style: textTheme.displayLarge),
                          Expanded(
                              child: LinearPercentIndicator(
                            lineHeight: 15,
                            barRadius: const Radius.circular(8),
                            progressColor: ColorsPallete.orange60,
                            fillColor: Colors.white,
                          )),
                          Text(word.realize2, style: textTheme.displayLarge),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    ));
  }

  Widget verticalDivider() {
    return Container(
      height: 20,
      width: 1,
      color: ColorsPallete.blue80,
    );
  }

  Widget lessonContainer(
      {required TextTheme textTheme, required AppLocalizations word}) {
    return Row(
      children: [
        SizedBox(
          width: 104,
          height: 104,
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: const CustomCachedImage(
                  imageUrl: "",
                ),
              ),
              Positioned.fill(
                child: Visibility(
                  visible: true,
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: ColorsPallete.blue80.withOpacity(.6)),
                    child: Center(
                      child: SvgPicture.asset(AppIconAssets.lockIcon2),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Compétences de l'étape 1",
              style: textTheme.displayMedium!
                  .copyWith(fontWeight: FontWeight.bold),
              overflow: TextOverflow.clip,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CheckboxListTile(
                    title: Text(word.view),
                    activeColor: ColorsPallete.green60,
                    value: false,
                    onChanged: null),
                CheckboxListTile(
                    title: Text(word.view),
                    activeColor: ColorsPallete.green60,
                    value: false,
                    onChanged: null),
              ],
            ),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: Row(
                      children: [
                        const Icon(
                          FontAwesomeIcons.plus,
                          color: ColorsPallete.grey50,
                          size: 12,
                        ),
                        Text(
                          word.addToFavorites,
                          style: textTheme.displayMedium!
                              .copyWith(color: ColorsPallete.grey60),
                        )
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Row(
                      children: [
                        const Icon(
                          FontAwesomeIcons.star,
                          color: ColorsPallete.yellow80,
                          size: 12,
                        ),
                        Text(
                          word.addToFavorites,
                          style: textTheme.displayMedium!
                              .copyWith(color: ColorsPallete.grey60),
                        )
                      ],
                    ),
                  )
                ],
              ),
            )
          ],
        )
      ],
    );
  }
}
