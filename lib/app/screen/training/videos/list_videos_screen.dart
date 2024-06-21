import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/videos_provider.dart';
import 'package:inside_golf_mobile/app/models/training/videos/video_category_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/video_model.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:provider/provider.dart';

class ListVideosScreen extends StatefulWidget {
  final String title;
  final bool? addPrefix;
  final CategoryType? categoryType;
  final VideoCategoryModel? videoCategoryModel;
  final List<VideoModel>? videoList;
  const ListVideosScreen({
    super.key,
    required this.title,
    this.addPrefix = false,
    this.categoryType,
    this.videoCategoryModel,
    this.videoList,
  });

  @override
  State<ListVideosScreen> createState() => _ListVideosScreenState();
}

class _ListVideosScreenState extends State<ListVideosScreen> {
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      if (widget.categoryType != CategoryType.top) {
        Provider.of<VideosProvider>(context, listen: false).getVideos(
          category: widget.videoCategoryModel!,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<VideosProvider>(
      builder: (context, provider, child) {
        SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
          if (provider.hasError) {
            provider.resetError();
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
                  if (widget.categoryType != CategoryType.top) {
                    provider.getVideos(category: widget.videoCategoryModel!);
                  }
                },
              ),
            );
          }
        });
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                CustomAppBar(
                  title: widget.addPrefix!
                      ? "${word.video} ${widget.title}"
                      : widget.title,
                ),
                Visibility(
                  visible: widget.categoryType != CategoryType.top,
                  child: IgnorePointer(
                    ignoring: provider.isLoading,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: CustomTextField(
                        hintColor: ColorsPallete.blue80,
                        hintText: word.programsHint,
                        onChange: (value) {
                          setState(() {});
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
                ),
                provider.isLoading
                    ? const Expanded(child: Loader())
                    : Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          height: double.maxFinite,
                          child: RefreshIndicator(
                            onRefresh: () async {
                              if (widget.categoryType != CategoryType.top) {
                                provider.getVideos(
                                    category: widget.videoCategoryModel!);
                              }
                            },
                            color: Colors.white,
                            backgroundColor: ColorsPallete.green60,
                            displacement: 20,
                            edgeOffset: 0,
                            child: ListView.builder(
                              itemCount: widget.categoryType != CategoryType.top
                                  ? widget.videoCategoryModel!.videos.length
                                  : widget.videoList!.length,
                              physics: const AlwaysScrollableScrollPhysics(
                                parent: BouncingScrollPhysics(),
                              ),
                              itemBuilder: (_, index) {
                                VideoModel video = widget.categoryType !=
                                        CategoryType.top
                                    ? widget.videoCategoryModel!.videos[index]
                                    : widget.videoList![index];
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
                                            videoUuid: video.uuid!,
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
                                                      style: textTheme
                                                          .titleSmall!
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
                                                  ]))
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
                                            backgroundColor: Colors.transparent,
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
                                            alignment: MainAxisAlignment.start,
                                            text: word.addToMyPlan,
                                            style: textTheme.displaySmall!
                                                .copyWith(
                                                    fontSize: MediaQuery.sizeOf(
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
                                                    fontSize: MediaQuery.sizeOf(
                                                                context)
                                                            .width /
                                                        25),
                                            backgroundColor: Colors.transparent,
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
        );
      },
    );
  }
}
