import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/training/provider/videos_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/coach_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/models/profil/coach_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/custom_category_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/enum_category_type.dart';
import 'package:inside_golf_mobile/app/models/training/videos/free_category_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/duration_text.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/no_data_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_details_preview.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/date_time_utils.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:inside_golf_mobile/utils/video_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class ListVideosScreen extends StatefulWidget {
  final String title;
  final bool? addPrefix;
  final CategoryType categoryType;
  final CustomCategoryModel? customCategoryModel;
  final FreeCategoryModel? freeCategoryModel;
  final CoachModel? coachModel;

  const ListVideosScreen({
    super.key,
    required this.title,
    this.addPrefix = false,
    required this.categoryType,
    this.customCategoryModel,
    this.freeCategoryModel,
    this.coachModel,
  });

  @override
  State<ListVideosScreen> createState() => _ListVideosScreenState();
}

class _ListVideosScreenState extends State<ListVideosScreen> {
  List<VideoModel> globalList = [];
  List<VideoModel> globalListSearch = [];
  bool _isLoading = false;
  TrainingType trainingType = TrainingType.free;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      fetchData();
    });
  }

  Future<void> fetchData() async {
    setState(() {
      _isLoading = true;
    });
    if (widget.categoryType == CategoryType.free) {
      await Provider.of<VideosProvider>(context, listen: false)
          .getFreeCategories();
      Provider.of<VideosProvider>(context, listen: false).setFreeVideoList(
        widget.freeCategoryModel!,
      );
      globalList =
          Provider.of<VideosProvider>(context, listen: false).freeVideoList;
      globalListSearch =
          Provider.of<VideosProvider>(context, listen: false).freeVideoList;
      trainingType = TrainingType.free;
    } else if (widget.categoryType == CategoryType.pro) {
      await Provider.of<CoachProvider>(context, listen: false).getCoachVideos(
        widget.coachModel!,
      );
      globalList =
          Provider.of<CoachProvider>(context, listen: false).coachVideoList;
      globalListSearch =
          Provider.of<CoachProvider>(context, listen: false).coachVideoList;
      trainingType = TrainingType.pro;
    } else if (widget.categoryType == CategoryType.custom) {
      await Provider.of<VideosProvider>(context, listen: false).getCustomVideos(
        customCategory: widget.customCategoryModel!,
      );
      globalList =
          Provider.of<VideosProvider>(context, listen: false).customVideoList;
      globalListSearch =
          Provider.of<VideosProvider>(context, listen: false).customVideoList;
      trainingType = TrainingType.customSection;
    } else if (widget.categoryType == CategoryType.top) {
      await Provider.of<VideosProvider>(context, listen: false).getTop10();
      globalList = Provider.of<VideosProvider>(context, listen: false).top10;
      globalListSearch =
          Provider.of<VideosProvider>(context, listen: false).top10;
      trainingType = TrainingType.top10;
    }
    setState(() {
      _isLoading = false;
    });
  }

  void searchCustomCategory(String value) {
    globalListSearch = globalList
        .where(
          (element) =>
              element.title!.toLowerCase().contains(value.toLowerCase()),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer3<VideosProvider, CoachProvider, ProfilProvider>(
      builder: (context, videoProvider, coachProvider, profilProvider, _) {
        SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
          if (videoProvider.hasError) {
            videoProvider.resetError();
            DialogUtils.showMessageDialog(
              context,
              text: word.errorOnLoadingPrograms,
              dialogType: DialogType.error,
              primaryButtonText: word.yes,
              primaryButtonColor: ColorsPallete.green60,
              secondaryButtonText: word.no,
              autoCloseOnSencondButtonClicked: true,
              primaryButtonAction: (ctx) {
                fetchData();
              },
            );
          }
        });
        return LoaderWrapper(
          isLoading: _isLoading || profilProvider.isLoading,
          child: Scaffold(
            appBar: AppBar(
              toolbarHeight: 0,
            ),
            body: SafeArea(
              child: Column(
                children: [
                  CustomAppBar(
                    title: widget.addPrefix!
                        ? "${word.video} ${widget.title}"
                        : widget.title,
                  ),
                  IgnorePointer(
                    ignoring: videoProvider.isLoading,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: CustomTextField(
                        hintColor: ColorsPallete.blue80,
                        hintText: word.programsHint,
                        onChange: (value) {
                          setState(() {
                            searchCustomCategory(value);
                          });
                        },
                        validator: (validator) => null,
                        prefixIcon: Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 0, vertical: 5),
                          padding: const EdgeInsets.all(5),
                          height: 38,
                          width: 38,
                          child: SvgPicture.asset(
                            AppIconAssets.searchIcon,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      height: double.maxFinite,
                      child: RefreshIndicator(
                        onRefresh: () async {
                          fetchData();
                        },
                        color: Colors.white,
                        backgroundColor: ColorsPallete.green60,
                        displacement: 20,
                        edgeOffset: 0,
                        child: globalListSearch.isEmpty && !_isLoading
                            ? const NoDataBloc()
                            : ListView.builder(
                                itemCount: globalListSearch.length,
                                physics: const AlwaysScrollableScrollPhysics(
                                  parent: BouncingScrollPhysics(),
                                ),
                                itemBuilder: (_, index) {
                                  VideoModel video = globalListSearch[index];
                                  return Container(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 8),
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height: 180,
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            child: VideoDetailsPreview(
                                              defaultImageUrl: video.thumbnail!,
                                              onThumbnailClicked: () {
                                                VideoUtils.displayVideo(
                                                  context: context,
                                                  videoUrl: video.videoUrl!,
                                                  defaultImageUrl:
                                                      video.thumbnail!,
                                                  videoModel: video,
                                                );
                                              },
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 16,
                                        ),
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                video.title!,
                                                overflow: TextOverflow.clip,
                                                maxLines: 2,
                                                style: textTheme.displayMedium!
                                                    .copyWith(
                                                  color: ColorsPallete.blue80,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(
                                              width: 16,
                                            ),
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                SvgPicture.asset(
                                                  AppIconAssets.browserIcon,
                                                  height: 15,
                                                  width: 17,
                                                  fit: BoxFit.cover,
                                                ),
                                                const SizedBox(
                                                  width: 8,
                                                ),
                                                DurationText(
                                                  duration: video.duration!,
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 8,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            IconTextButton(
                                              height: 26,
                                              isRounded: false,
                                              isWidthExpanded: false,
                                              backgroundColor:
                                                  Colors.transparent,
                                              iconHeight: 26,
                                              icon: SvgPicture.asset(
                                                AppIconAssets.calreal,
                                                height: 20,
                                                fit: BoxFit.none,
                                              ),
                                              isUpperCase: false,
                                              isExpanded: false,
                                              textAlign: TextAlign.start,
                                              foregroundColor:
                                                  ColorsPallete.gray70,
                                              alignment:
                                                  MainAxisAlignment.start,
                                              text: word.addToMyPlan,
                                              textStyle:
                                                  textTheme.displaySmall!,
                                              onPressed: () {
                                                pushWithoutNavBar(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (_) =>
                                                        AddPlanScreen(
                                                      start: DateTimeUtils
                                                              .weekCorners()
                                                          .$1,
                                                      end: DateTimeUtils
                                                              .weekCorners()
                                                          .$2,
                                                      selectVideo: video,
                                                    ),
                                                  ),
                                                );
                                              },
                                              padding: EdgeInsets.zero,
                                              fontWeight: FontWeight.normal,
                                              iconSpacer: 4,
                                            ),
                                            IconTextButton(
                                              height: 26,
                                              isRounded: false,
                                              isWidthExpanded: false,
                                              iconHeight: 13,
                                              icon: video.isFavorite!
                                                  ? SvgPicture.asset(
                                                      height: 30,
                                                      AppIconAssets.starIcon3,
                                                      fit: BoxFit.none,
                                                    )
                                                  : SvgPicture.asset(
                                                      height: 30,
                                                      AppIconAssets.starIcon2,
                                                      fit: BoxFit.none,
                                                    ),
                                              padding: EdgeInsets.zero,
                                              isUpperCase: false,
                                              isExpanded: false,
                                              textAlign: TextAlign.start,
                                              alignment: MainAxisAlignment.end,
                                              text: video.isFavorite!
                                                  ? word.removeFromFavorites
                                                  : word.addToFavorites,
                                              foregroundColor:
                                                  ColorsPallete.gray70,
                                              fontWeight: FontWeight.normal,
                                              textStyle:
                                                  textTheme.displaySmall!,
                                              backgroundColor:
                                                  Colors.transparent,
                                              onPressed: () {
                                                if (video.isFavorite!) {
                                                  profilProvider.removeFavorite(
                                                    uuidList: [video.uuid],
                                                  ).then((value) {
                                                    setState(() {
                                                      video.setFavorite = true;
                                                    });
                                                  });
                                                } else {
                                                  profilProvider.addToFavorite(
                                                    uuidList: [video.uuid],
                                                    trainingType: trainingType,
                                                  ).then((value) {
                                                    setState(() {
                                                      video.setFavorite = true;
                                                    });
                                                  });
                                                }
                                              },
                                            )
                                          ],
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        )
                                      ],
                                    ),
                                  );
                                },
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
