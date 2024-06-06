import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/videos_provider.dart';
import 'package:inside_golf_mobile/app/models/training/videos/video_model.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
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
  final Future<List<VideoModel>> Function(bool isRefetch) onRefresh;
  final String title;
  final bool addPrefix;
  const ListVideosScreen({
    super.key,
    required this.onRefresh,
    required this.title,
    required this.addPrefix,
  });

  @override
  State<ListVideosScreen> createState() => _ListVideosScreenState();
}

class _ListVideosScreenState extends State<ListVideosScreen> {
  bool onError = false;
  List<VideoModel>? data;
  List<VideoModel> defaultData = [];

  _getData({bool refetch = false}) async {
    setState(() {
      onError = false;
    });
    try {
      defaultData = await widget.onRefresh(refetch);
    } catch (error) {
      setState(() {
        onError = true;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      _getData();
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<VideosProvider>(builder: (context, provider, child) {
      SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
        if (onError) {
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
                      _getData();
                    },
                  ));
        }
      });
      return LoaderWrapper(
        isLoading: provider.onLoading,
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                CustomAppBar(
                  title: widget.addPrefix
                      ? "${word.video} ${widget.title}"
                      : widget.title,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        CustomTextField(
                            hintColor: ColorsPallete.blue80,
                            hintText: word.programsHint,
                            onChange: (value) {
                              setState(() {
                                if (value.isEmpty) {
                                  data = null;
                                } else {
                                  var searchResult = defaultData
                                      .where((element) => element.title
                                          .toLowerCase()
                                          .contains(value.toLowerCase()))
                                      .toList();
                                  data = searchResult;
                                }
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
                            )),
                        const SizedBox(
                          height: 16,
                        ),
                        Expanded(
                          child: RefreshIndicator(
                            onRefresh: () async {
                              _getData(refetch: true);
                            },
                            color: Colors.white,
                            backgroundColor: ColorsPallete.green60,
                            displacement: 0,
                            edgeOffset: 10,
                            child: ListView.builder(
                              itemCount: data?.length ?? defaultData.length,
                              itemBuilder: (_, index) {
                                var video = data?[index] ?? defaultData[index];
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
                                              video.videoUrl,
                                            ),
                                            defaultImageUrl: video.thumbnail,
                                            canDisplayToFullScreen: true,
                                            isLocked: false,
                                            videoUuid: video.uuid,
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
                                              video.title,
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
                                                          "${FormatStringUtils.formatDuration(video.duration)}",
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
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      );
    });
  }
}
