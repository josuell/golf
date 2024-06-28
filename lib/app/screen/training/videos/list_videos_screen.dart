import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/videos_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/coach_provider.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/models/profil/coach_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/custom_category_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/enum_category_type.dart';
import 'package:inside_golf_mobile/app/models/training/videos/free_category_model.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/no_data_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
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
    } else if (widget.categoryType == CategoryType.pro) {
      await Provider.of<CoachProvider>(context, listen: false).getCoachVideos(
        widget.coachModel!,
      );
      globalList =
          Provider.of<CoachProvider>(context, listen: false).coachVideoList;
      globalListSearch =
          Provider.of<CoachProvider>(context, listen: false).coachVideoList;
    } else if (widget.categoryType == CategoryType.custom) {
      await Provider.of<VideosProvider>(context, listen: false).getCustomVideos(
        customCategory: widget.customCategoryModel!,
      );
      globalList =
          Provider.of<VideosProvider>(context, listen: false).customVideoList;
      globalListSearch =
          Provider.of<VideosProvider>(context, listen: false).customVideoList;
    } else if (widget.categoryType == CategoryType.top) {
      await Provider.of<VideosProvider>(context, listen: false).getTop10();
      globalList = Provider.of<VideosProvider>(context, listen: false).top10;
      globalListSearch =
          Provider.of<VideosProvider>(context, listen: false).top10;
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
    return Consumer2<VideosProvider, CoachProvider>(
      builder: (context, videoProvider, coachProvider, _) {
        SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
          if (videoProvider.hasError) {
            videoProvider.resetError();
            showDialog(
              context: context,
              builder: (_) => MessageDialog(
                text: word.errorOnLoadingPrograms,
                dialogType: DialogType.error,
                primaryButtonText: word.yes,
                primaryButtonColor: ColorsPallete.green60,
                secondaryButtonText: word.no,
                autoCloseOnSencondButtonClicked: true,
                primaryButtonAction: () {
                  fetchData();
                },
              ),
            );
          }
        });
        return LoaderWrapper(
          isLoading: _isLoading,
          child: Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  // CustomAppBar(
                  //   title: widget.addPrefix!
                  //       ? "${word.video} ${widget.title}"
                  //       : widget.title,
                  // ),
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
                                            child: VideoWidget(
                                              videoId: FormatStringUtils
                                                  .parseVimeoUrlToID(
                                                video.videoUrl!,
                                              ),
                                              defaultImageUrl: video.thumbnail!,
                                              canDisplayToFullScreen: true,
                                              isLocked: false,
                                              video: video,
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
                                                RichText(
                                                  text: TextSpan(
                                                    text:
                                                        "${FormatStringUtils.formatDuration(video.duration!)}",
                                                    style: textTheme.titleSmall!
                                                        .copyWith(
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                    children: [
                                                      TextSpan(
                                                        text: "\tmin",
                                                        style: textTheme
                                                            .titleSmall!
                                                            .copyWith(
                                                          fontSize: 10,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                )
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
                                              iconHeight: 16,
                                              icon: const Icon(
                                                FontAwesomeIcons.plus,
                                                color: ColorsPallete.green60,
                                                size: 16,
                                              ),
                                              isUpperCase: false,
                                              isExpanded: false,
                                              textAlign: TextAlign.start,
                                              foregroundColor:
                                                  ColorsPallete.grey70,
                                              alignment:
                                                  MainAxisAlignment.start,
                                              text: word.addToMyPlan,
                                              style: textTheme.displaySmall!
                                                  .copyWith(
                                                      fontSize:
                                                          MediaQuery.sizeOf(
                                                                      context)
                                                                  .width /
                                                              25),
                                              onPressed: () {},
                                              padding: EdgeInsets.zero,
                                              fontWeight: FontWeight.normal,
                                            ),
                                            IconTextButton(
                                              height: 26,
                                              isRounded: false,
                                              isWidthExpanded: false,
                                              iconHeight: 16,
                                              icon: SvgPicture.asset(
                                                AppIconAssets.starIcon,
                                                fit: BoxFit.cover,
                                              ),
                                              padding: EdgeInsets.zero,
                                              isUpperCase: false,
                                              isExpanded: false,
                                              textAlign: TextAlign.start,
                                              alignment: MainAxisAlignment.end,
                                              text: word.addToFavorites,
                                              foregroundColor:
                                                  ColorsPallete.grey70,
                                              fontWeight: FontWeight.normal,
                                              style: textTheme.displaySmall!
                                                  .copyWith(
                                                      fontSize:
                                                          MediaQuery.sizeOf(
                                                                      context)
                                                                  .width /
                                                              25),
                                              backgroundColor:
                                                  Colors.transparent,
                                              onPressed: () {},
                                            )
                                          ],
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
