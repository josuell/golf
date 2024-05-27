import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training_model.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class IssueDetailsScreen extends StatelessWidget {
  final IssueModel issue;
  const IssueDetailsScreen({
    super.key,
    required this.issue,
  });

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            word.programs,
            style: textTheme.titleMedium,
          ),
        ),
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: CustomBackButton(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 266,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const VideoWidget(
                    videoId: "",
                    defaultImageUrl: "",
                    canDisplayToFullScreen: false,
                  ),
                  Positioned.fill(
                      child: Center(
                          child: IconButton(
                    icon: const Icon(
                      FontAwesomeIcons.play,
                      size: 66,
                      color: Colors.white,
                    ),
                    onPressed: () {},
                  )))
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "titre customisable",
                    style: textTheme.displayLarge!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: ColorsPallete.blue80),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    "Regarder les vidéos courtes pour régler un problèmes bien ciblé dans votre jeu.",
                    style: textTheme.displayMedium,
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  Column(
                    children: List.generate(
                        10,
                        (index) => Container(
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              child: correctionContainer(
                                context: context,
                                word: word,
                                textTheme: textTheme,
                              ),
                            )),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget correctionContainer(
      {required AppLocalizations word,
      required TextTheme textTheme,
      bool canPlay = true,
      required BuildContext context}) {
    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
          color: ColorsPallete.blue80, borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: SizedBox(
                  width: 104,
                  height: 104,
                  child: Stack(fit: StackFit.expand, children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: CustomCachedImage(
                        imageUrl: "",
                        onErrorWidget: Image.asset(
                          AppImageAssets.correction,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned.fill(
                        child: canPlay
                            ? Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color:
                                        ColorsPallete.blue80.withOpacity(.6)),
                                child: Center(
                                  child:
                                      SvgPicture.asset(AppIconAssets.lockIcon2),
                                ),
                              )
                            : Center(
                                child: IconButton(
                                  icon: const Icon(
                                    FontAwesomeIcons.play,
                                    size: 55,
                                    color: Colors.white,
                                  ),
                                  onPressed: () {},
                                ),
                              )),
                  ]),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "correction titre",
                    style: textTheme.displayLarge!.copyWith(
                        fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: List.generate(
                        2,
                        (index) => Text(
                              "correction texte",
                              style: textTheme.displaySmall!
                                  .copyWith(color: Colors.white),
                            )),
                  )
                ],
              )
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Expanded(
                child: IconTextButton(
                  height: 26,
                  backgroundColor: Colors.transparent,
                  icon: Image.asset(
                    AppIconAssets.calendarIcon,
                    fit: BoxFit.cover,
                    width: 12,
                    height: 12,
                  ),
                  isUpperCase: false,
                  isExpanded: false,
                  textAlign: TextAlign.start,
                  alignment: MainAxisAlignment.start,
                  text: word.addToMyPlan,
                  style: textTheme.displaySmall!.copyWith(
                      fontSize: MediaQuery.sizeOf(context).width / 35),
                  onPressed: () {},
                  padding: EdgeInsets.zero,
                ),
              ),
              Expanded(
                child: IconTextButton(
                  height: 26,
                  icon: const Icon(
                    FontAwesomeIcons.star,
                    color: ColorsPallete.yellow80,
                    size: 12,
                  ),
                  padding: EdgeInsets.zero,
                  isUpperCase: false,
                  isExpanded: false,
                  textAlign: TextAlign.start,
                  alignment: MainAxisAlignment.end,
                  text: word.addToFavorites,
                  style: textTheme.displaySmall!.copyWith(
                      fontSize: MediaQuery.sizeOf(context).width / 35),
                  backgroundColor: Colors.transparent,
                  onPressed: () {},
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
