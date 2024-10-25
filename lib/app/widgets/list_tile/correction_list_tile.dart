import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan_screen.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_details_preview.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/date_time_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class CorrectionListTile extends StatefulWidget {
  final String title;
  final String videoUrl;
  final String thumbnail;
  final String videoUuid;
  final int duration;
  final List<String> description;
  final TrainingType trainingType;
  final void Function() onThumbnailClicked;
  final bool? isFavorite;
  final void Function(bool isFavorite)? onFavorite;

  const CorrectionListTile({
    super.key,
    required this.title,
    required this.videoUrl,
    required this.thumbnail,
    required this.description,
    required this.onThumbnailClicked,
    required this.videoUuid,
    required this.trainingType,
    this.isFavorite = false,
    required this.duration,
    this.onFavorite,
  });

  @override
  State<CorrectionListTile> createState() => _CorrectionListTileState();
}

class _CorrectionListTileState extends State<CorrectionListTile> {
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    isFavorite = widget.isFavorite!;
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
        color: ColorsPallete.blue80,
        borderRadius: BorderRadius.circular(16),
      ),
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
                    child: VideoDetailsPreview(
                      defaultImageUrl: widget.thumbnail,
                      onThumbnailClicked: () {
                        widget.onThumbnailClicked();
                      },
                    ),
                  ),
                ),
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
                      widget.title,
                      style: textTheme.displayLarge!.copyWith(
                          fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: List.generate(
                        widget.description.length,
                        (index) => Text(
                          "·\t\t${widget.description[index]}",
                          overflow: TextOverflow.clip,
                          style: textTheme.displaySmall!
                              .copyWith(color: Colors.white),
                        ),
                      ),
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
                iconHeight: 18,
                isRounded: false,
                isWidthExpanded: false,
                backgroundColor: Colors.transparent,
                icon: SvgPicture.asset(
                  AppIconAssets.calendarIcon2,
                  fit: BoxFit.cover,
                  height: 30,
                  color: Colors.white,
                ),
                isUpperCase: false,
                isExpanded: false,
                textAlign: TextAlign.start,
                alignment: MainAxisAlignment.start,
                text: word.addToMyPlan,
                fontWeight: FontWeight.normal,
                textStyle: textTheme.displaySmall!
                    .copyWith(fontSize: MediaQuery.sizeOf(context).width / 35),
                onPressed: () {
                  pushWithoutNavBar(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AddPlanScreen(
                        start: DateTimeUtils.weekCorners().$1,
                        end: DateTimeUtils.weekCorners().$2,
                        selectVideo: VideoModel(
                          uuid: widget.videoUuid,
                          videoUrl: widget.videoUrl,
                          thumbnail: widget.thumbnail,
                          duration: widget.duration,
                          title: widget.title,
                        ),
                      ),
                    ),
                  );
                },
                padding: const EdgeInsets.symmetric(horizontal: 0),
              ),
              IconTextButton(
                height: 26,
                iconHeight: 12,
                isRounded: false,
                isWidthExpanded: false,
                icon: isFavorite
                    ? SvgPicture.asset(
                        AppIconAssets.starIcon3,
                        fit: BoxFit.cover,
                      )
                    : SvgPicture.asset(
                        AppIconAssets.starIcon2,
                        fit: BoxFit.cover,
                      ),
                padding: const EdgeInsets.symmetric(horizontal: 5),
                fontWeight: FontWeight.normal,
                isUpperCase: false,
                isExpanded: false,
                textAlign: TextAlign.start,
                alignment: MainAxisAlignment.end,
                text:
                    isFavorite ? word.removeFromFavorites : word.addToFavorites,
                textStyle: textTheme.displaySmall!
                    .copyWith(fontSize: MediaQuery.sizeOf(context).width / 35),
                backgroundColor: Colors.transparent,
                onPressed: () {
                  var profilProvider =
                      Provider.of<ProfilProvider>(context, listen: false);

                  if (isFavorite) {
                    profilProvider.removeFavorite(
                      uuidList: [widget.videoUuid],
                    ).then((value) {
                      if (widget.onFavorite != null) {
                        widget.onFavorite!(false);
                      }
                    });
                  } else {
                    profilProvider.addToFavorite(
                      uuidList: [widget.videoUuid],
                      trainingType: widget.trainingType,
                    ).then((value) {
                      if (widget.onFavorite != null) {
                        widget.onFavorite!(true);
                      }
                    });
                  }
                },
              )
            ],
          )
        ],
      ),
    );
  }
}
