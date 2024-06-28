import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/videos_provider.dart';
import 'package:inside_golf_mobile/app/models/training/videos/enum_category_type.dart';
import 'package:inside_golf_mobile/app/screen/training/videos/list_videos_screen.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/no_data_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class CustomCategoriesScreen extends StatefulWidget {
  final String appBarTitle;
  final int? sectionID;

  const CustomCategoriesScreen({
    super.key,
    required this.appBarTitle,
    this.sectionID,
  });

  @override
  State<CustomCategoriesScreen> createState() => _CustomCategoriesScreenState();
}

class _CustomCategoriesScreenState extends State<CustomCategoriesScreen> {
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      VideosProvider videoProvider =
          Provider.of<VideosProvider>(context, listen: false);

      videoProvider.getCustomVideoCategories(sectionId: widget.sectionID!);
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<VideosProvider>(
      builder: (context, videoProvider, child) {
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
                  videoProvider.getCustomVideoCategories(
                      sectionId: widget.sectionID!);
                },
              ),
            );
          }
        });
        return LoaderWrapper(
          isLoading: videoProvider.isLoading,
          child: Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  CustomAppBar(
                    title: widget.appBarTitle[0].toUpperCase() +
                        widget.appBarTitle.substring(1).toLowerCase(),
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          CustomTextField(
                            hintText: word.programsHint,
                            onChange: (value) {
                              videoProvider.searchCustomCategory(value);
                            },
                            validator: (validator) => null,
                            prefixIcon: Container(
                              margin: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 5),
                              padding: const EdgeInsets.all(5),
                              height: 38,
                              width: 38,
                              child: SvgPicture.asset(
                                AppIconAssets.searchIcon,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Text(
                            widget.appBarTitle,
                            style: textTheme.titleSmall!.copyWith(fontSize: 16),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Expanded(
                            child: RefreshIndicator(
                              onRefresh: () async {
                                videoProvider.getCustomVideoCategories(
                                  sectionId: widget.sectionID!,
                                );
                              },
                              color: Colors.white,
                              backgroundColor: ColorsPallete.green60,
                              displacement: 0,
                              edgeOffset: 10,
                              child: (videoProvider
                                          .customCategorySearch.isEmpty &&
                                      !videoProvider.isLoading)
                                  ? const NoDataBloc()
                                  : ListView.builder(
                                      itemCount: videoProvider
                                          .customCategorySearch.length,
                                      itemBuilder: ((context, index) {
                                        var element = videoProvider
                                            .customCategorySearch[index];
                                        element.setCategoryType(
                                            CategoryType.custom);
                                        return GestureDetector(
                                          onTap: () {
                                            videoProvider
                                                .setCustomVideoList(element);
                                            pushScreenWithNavBar(
                                              context,
                                              ListVideosScreen(
                                                customCategoryModel: element,
                                                title: element.title,
                                                addPrefix: true,
                                                categoryType:
                                                    CategoryType.custom,
                                              ),
                                            );
                                          },
                                          child: Container(
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 8),
                                              height: 162,
                                              child: Stack(
                                                fit: StackFit.expand,
                                                children: [
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            16),
                                                    child: CustomCachedImage(
                                                      imageUrl:
                                                          element.imageUrl,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            bottom: 16),
                                                    child: Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.end,
                                                      children: [
                                                        Text(
                                                          element.title
                                                              .toUpperCase(),
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .titleMedium!
                                                                  .copyWith(
                                                                    color: Colors
                                                                        .white,
                                                                  ),
                                                        ),
                                                        const SizedBox(
                                                          height: 10,
                                                        ),
                                                        // Text(
                                                        //   element.,
                                                        //   style: Theme.of(context)
                                                        //       .textTheme
                                                        //       .displayMedium!
                                                        //       .copyWith(
                                                        //         color: Colors.white,
                                                        //       ),
                                                        // )
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              )),
                                        );
                                      })),
                            ),
                          )
                        ],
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
