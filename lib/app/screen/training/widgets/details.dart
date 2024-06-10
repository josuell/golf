import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';

class Details extends StatelessWidget {
  final String detailsTitle;
  final String videoUrl;
  final String thumbnail;
  final String uuid;
  final String subTitle;
  final int solutionsLength;

  const Details(
      {super.key,
      required this.detailsTitle,
      required this.videoUrl,
      required this.thumbnail,
      required this.uuid,
      required this.subTitle,
      required this.solutionsLength});

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;

    return LoaderWrapper(
      isLoading: false,
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              CustomAppBar(title: detailsTitle),
              const SizedBox(
                height: 24,
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {},
                  color: Colors.white,
                  backgroundColor: ColorsPallete.green60,
                  displacement: 0,
                  edgeOffset: 10,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        VideoWidget(
                          videoId: FormatStringUtils.parseVimeoUrlToID(
                              videoUrl ?? ""),
                          defaultImageUrl: thumbnail ?? "",
                          canDisplayToFullScreen: false,
                          videoUuid: uuid ?? "",
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                subTitle ?? "",
                                style: textTheme.displayLarge!.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: ColorsPallete.blue80),
                              ),
                              const SizedBox(
                                height: 5,
                              ),
                              Text(
                                "",
                                style: textTheme.displayMedium,
                              ),
                              const SizedBox(
                                height: 8,
                              ),
                              Column(
                                children: List.generate(
                                    solutionsLength,
                                    (index) => Container(
                                          margin: const EdgeInsets.symmetric(
                                              vertical: 8),
                                          child: correctionContainer(
                                            context: context,
                                            word: word,
                                            textTheme: textTheme,
                                            videoUrl: 'https://vimeo.com/943430183/f45781f231?share=copy',
                                            thumbnail: 'https://spin360.madiapps.com/image/image-default-for-all.png',
                                            uuid: '1ef23fc3-3e2d-6508-91ea-bbaba01e3874',
                                            title: 'test',
                                            descriptionLength: 1,
                                            description: [
                                              "Reserver les pieds pour assurer la rotation autour de l'axe",
                                              "Close your feet and turn arrounf vertical line!"
                                            ],
                                          ),
                                        )),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget correctionContainer({
    required AppLocalizations word,
    required TextTheme textTheme,
    bool canPlay = true,
    required BuildContext context,
    required String videoUrl,
    required String thumbnail,
    required String uuid,
    required String title,
    required int descriptionLength,
    required List<String> description,
  }) {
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
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: VideoWidget(
                        videoId: FormatStringUtils.parseVimeoUrlToID(videoUrl),
                        defaultImageUrl: thumbnail,
                        canDisplayToFullScreen: true,
                        videoUuid: uuid,
                      ),
                    )),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.displayLarge!.copyWith(
                          fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: List.generate(
                          descriptionLength,
                          (index) => Text(
                                "·\t\t${description[index]}",
                                overflow: TextOverflow.clip,
                                style: textTheme.displaySmall!
                                    .copyWith(color: Colors.white),
                              )),
                    )
                  ],
                ),
              )
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconTextButton(
                height: 26,
                iconHeight: 14,
                isRounded: false,
                isWidthExpanded: false,
                backgroundColor: Colors.transparent,
                icon: SvgPicture.asset(
                  AppIconAssets.whiteCalendar,
                  fit: BoxFit.cover,
                  width: 12,
                  height: 12,
                ),
                isUpperCase: false,
                isExpanded: false,
                textAlign: TextAlign.start,
                alignment: MainAxisAlignment.start,
                text: word.addToMyPlan,
                fontWeight: FontWeight.normal,
                style: textTheme.displaySmall!
                    .copyWith(fontSize: MediaQuery.sizeOf(context).width / 35),
                onPressed: () {},
                padding: const EdgeInsets.symmetric(horizontal: 4),
              ),
              IconTextButton(
                height: 26,
                iconHeight: 12,
                isRounded: false,
                isWidthExpanded: false,
                icon: SvgPicture.asset(
                  AppIconAssets.starIcon2,
                  width: 12,
                  height: 12,
                  fit: BoxFit.cover,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 4),
                fontWeight: FontWeight.normal,
                isUpperCase: false,
                isExpanded: false,
                textAlign: TextAlign.start,
                alignment: MainAxisAlignment.end,
                text: word.addToFavorites,
                style: textTheme.displaySmall!
                    .copyWith(fontSize: MediaQuery.sizeOf(context).width / 35),
                backgroundColor: Colors.transparent,
                onPressed: () {},
              )
            ],
          )
        ],
      ),
    );
  }
}
