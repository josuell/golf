import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class Top10Screen extends StatelessWidget {
  const Top10Screen({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(title: word.top10),
            const SizedBox(
              height: 16,
            ),
            CustomTextField(
                hintText: word.programsHint,
                onChange: (value) {},
                validator: (validator) => null,
                prefixIcon: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                  padding: const EdgeInsets.all(5),
                  height: 38,
                  width: 38,
                  child: SvgPicture.asset(
                    AppIconAssets.searchIcon,
                    fit: BoxFit.contain,
                  ),
                )),
            const SizedBox(
              height: 16,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (_, index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 180,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: const VideoWidget(
                              videoId: "",
                              defaultImageUrl: "",
                              canDisplayToFullScreen: true,
                              isLocked: false,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "titre vidéos",
                                overflow: TextOverflow.clip,
                                style: textTheme.displayMedium!.copyWith(
                                  color: ColorsPallete.blue80,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            SvgPicture.asset(
                              AppIconAssets.browserIcon,
                              height: 15,
                              width: 17,
                              fit: BoxFit.cover,
                            ),
                            const SizedBox(
                              width: 8,
                            ),
                            Text(
                              "27:30 min",
                              style: textTheme.displayLarge!.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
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
                                    fontSize:
                                        MediaQuery.sizeOf(context).width / 35),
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
                                    fontSize:
                                        MediaQuery.sizeOf(context).width / 35),
                                backgroundColor: Colors.transparent,
                                onPressed: () {},
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
