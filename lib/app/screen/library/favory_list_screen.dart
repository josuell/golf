import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/models/profil/favorite_model.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/no_data_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/favorite_gallery.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class FavoriteListScreen extends StatefulWidget {
  final bool? isTraining;
  final Future<void> Function() onRefresh;
  const FavoriteListScreen({
    super.key,
    required this.onRefresh,
    this.isTraining = false,
  });

  @override
  State<FavoriteListScreen> createState() => _FavoriteListScreenState();
}

class _FavoriteListScreenState extends State<FavoriteListScreen> {
  bool showDeleting = false;

  List<VideoModel> _selectedVideos = [];
  List<bool> _sectionSelectedList = [];
  List<FavoriteModel> _favoriteList = [];
  List<FavoriteModel> _searchList = [];

  void initList(ProfilProvider profilProvider) {
    List<FavoriteModel> favList = [];
    if (widget.isTraining!) {
      favList = profilProvider.trainingFavoriteList;
    } else {
      favList = profilProvider.videoAnalyzerFavoriteList;
    }

    _favoriteList.addAll(favList);
    _searchList.addAll(favList);
    _sectionSelectedList = List.generate(favList.length, (index) => false);
  }

  void search(String text) {
    _searchList = _findVideoByTitle(text);
  }

  List<FavoriteModel> _findVideoByTitle(String text) {
    List<FavoriteModel> results = [];

    if (text.isEmpty) {
      results.addAll(_favoriteList);
    } else {
      for (var favIndex = 0; favIndex < _favoriteList.length; favIndex++) {
        List<VideoModel> videos = [];
        videos = _favoriteList[favIndex]
            .items!
            .where(
              (element) => element.title!.contains(text),
            )
            .toList();
        if (videos.isNotEmpty) {
          results.add(
            FavoriteModel(
              type: _favoriteList[favIndex].type,
              items: videos,
            ),
          );
        }
      }
    }

    return results;
  }

  String favoriteTitle(
    AppLocalizations word,
    TrainingType type,
  ) {
    final typeToTitleMap = {
      TrainingType.pro: "${word.video} ${word.pro}",
      TrainingType.free: "${word.video} ${word.free}",
      TrainingType.trainingFaute: word.trainingFault,
      TrainingType.morphotype: word.morphotypes,
      TrainingType.speedTraining: word.speedTraining,
      TrainingType.program: word.program,
      TrainingType.customSection: word.sector,
      TrainingType.top10: word.top(10),
    };

    return typeToTitleMap[type] ?? "${word.video} ${word.pro}";
  }

  void _deleteVideos() {
    List<FavoriteModel> tempList = [];
    tempList.addAll(_favoriteList);
    for (var index = 0; index < tempList.length; index++) {
      _searchList[index]
          .items!
          .removeWhere((element) => _selectedVideos.contains(element));
    }
    _searchList.removeWhere((element) => element.items!.isEmpty);
  }

  void _singleToggleChecked(bool isChecked, VideoModel video) {
    if (isChecked) {
      _selectedVideos.add(video);
    } else {
      _selectedVideos.remove(video);
    }
  }

  void _multipleToggleChecked(int index, FavoriteModel favorite) {
    _sectionSelectedList[index] = !_sectionSelectedList[index];
    if (_sectionSelectedList[index]) {
      for (var element in favorite.items!) {
        if (!_selectedVideos.contains(element)) {
          _selectedVideos.add(element);
        }
      }
    } else {
      for (var element in favorite.items!) {
        if (_selectedVideos.contains(element)) {
          _selectedVideos.remove(element);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<ProfilProvider>(builder: (context, profilProvider, _) {
      initList(profilProvider);
      return Scaffold(
        body: LoaderWrapper(
          isLoading: (!profilProvider.loadingAnalyse &&
              !profilProvider.loadingTraining &&
              profilProvider.isLoading),
          child: Column(
            children: [
              const SizedBox(
                height: 85,
              ),
              IgnorePointer(
                ignoring: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: CustomTextField(
                    hintColor: ColorsPallete.blue80,
                    hintText: word.programsHint,
                    onChange: (value) {
                      setState(() {
                        search(value);
                      });
                    },
                    validator: (validator) => null,
                    prefixIcon: Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 0,
                        vertical: 5,
                      ),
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
              const SizedBox(
                height: 16,
              ),
              (profilProvider.loadingTraining || profilProvider.loadingAnalyse)
                  ? const Expanded(child: Center(child: Loader()))
                  : _favoriteList.isEmpty
                      ? Expanded(
                          child: RefreshIndicator(
                            onRefresh: widget.onRefresh,
                            child: const SingleChildScrollView(
                              physics: AlwaysScrollableScrollPhysics(
                                parent: BouncingScrollPhysics(),
                              ),
                              child: Padding(
                                padding: EdgeInsets.only(
                                  left: 16,
                                  right: 16,
                                  bottom: 50,
                                ),
                                child: NoDataBloc(),
                              ),
                            ),
                          ),
                        )
                      : Expanded(
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: showDeleting
                                    ? SizedBox(
                                        height: 35,
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: CustomButton(
                                                borderColor:
                                                    ColorsPallete.gray20,
                                                backgroundColor:
                                                    ColorsPallete.gray20,
                                                radius: 50,
                                                height: 35,
                                                text: Text(
                                                  word.cancel.toUpperCase(),
                                                  textAlign: TextAlign.center,
                                                  style: textTheme.displaySmall!
                                                      .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    color: ColorsPallete.blue80,
                                                  ),
                                                ),
                                                onPressed: () {
                                                  setState(() {
                                                    showDeleting = false;
                                                  });
                                                },
                                              ),
                                            ),
                                            const VerticalDivider(
                                              width: 30,
                                            ),
                                            IgnorePointer(
                                              ignoring: _selectedVideos.isEmpty,
                                              child: InkWell(
                                                onTap: () async {
                                                  await profilProvider
                                                      .removeFavorite(
                                                          uuidList: _selectedVideos
                                                              .map((element) =>
                                                                  element.uuid)
                                                              .toList())
                                                      .then((value) {
                                                    setState(() {
                                                      _deleteVideos();
                                                      showDeleting = false;
                                                    });
                                                  });
                                                },
                                                child:
                                                    _selectedVideos.isNotEmpty
                                                        ? SvgPicture.asset(
                                                            AppIconAssets
                                                                .deleteIcon,
                                                            height: 35,
                                                          )
                                                        : SvgPicture.asset(
                                                            AppIconAssets
                                                                .deleteIconDisable,
                                                            height: 35,
                                                          ),
                                              ),
                                            )
                                          ],
                                        ),
                                      )
                                    : CustomButton(
                                        borderColor: ColorsPallete.blue80,
                                        backgroundColor: ColorsPallete.blue80,
                                        radius: 50,
                                        height: 35,
                                        text: Text(
                                          word.select.toUpperCase(),
                                          textAlign: TextAlign.center,
                                          style:
                                              textTheme.displaySmall!.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            showDeleting = true;
                                          });
                                        },
                                      ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Expanded(
                                child: _searchList.isEmpty
                                    ? const Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 16,
                                        ),
                                        child: NoDataBloc(),
                                      )
                                    : RefreshIndicator(
                                        onRefresh: widget.onRefresh,
                                        child: SingleChildScrollView(
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                            ),
                                            child: RefreshIndicator(
                                              onRefresh: widget.onRefresh,
                                              child: ListView.builder(
                                                  itemCount: _searchList.length,
                                                  shrinkWrap: true,
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  itemBuilder:
                                                      (context, index) {
                                                    FavoriteModel favorite =
                                                        _searchList[index];
                                                    return favorite
                                                            .items!.isEmpty
                                                        ? Container()
                                                        : Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              SizedBox(
                                                                height: 33,
                                                                child: Row(
                                                                  children: [
                                                                    Expanded(
                                                                      child:
                                                                          Text(
                                                                        favoriteTitle(
                                                                          word,
                                                                          favorite
                                                                              .type!,
                                                                        ),
                                                                        style: textTheme
                                                                            .titleSmall,
                                                                      ),
                                                                    ),
                                                                    Visibility(
                                                                      visible:
                                                                          showDeleting,
                                                                      child:
                                                                          Container(
                                                                        clipBehavior:
                                                                            Clip.antiAlias,
                                                                        width:
                                                                            33,
                                                                        height:
                                                                            33,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          borderRadius:
                                                                              BorderRadius.circular(50),
                                                                          color:
                                                                              Colors.white,
                                                                        ),
                                                                        child: Transform
                                                                            .scale(
                                                                          scale:
                                                                              1.5,
                                                                          child:
                                                                              Checkbox(
                                                                            value:
                                                                                _sectionSelectedList[index],
                                                                            activeColor:
                                                                                ColorsPallete.blue80,
                                                                            tristate:
                                                                                true,
                                                                            fillColor:
                                                                                const WidgetStatePropertyAll(
                                                                              ColorsPallete.gray20,
                                                                            ),
                                                                            checkColor:
                                                                                Colors.white,
                                                                            side:
                                                                                BorderSide.none,
                                                                            shape:
                                                                                RoundedRectangleBorder(
                                                                              borderRadius: BorderRadius.circular(50),
                                                                            ),
                                                                            onChanged:
                                                                                (value) {
                                                                              setState(() {
                                                                                showDeleting = true;
                                                                                _multipleToggleChecked(
                                                                                  index,
                                                                                  favorite,
                                                                                );
                                                                              });
                                                                            },
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              const SizedBox(
                                                                height: 20,
                                                              ),
                                                              GridView.builder(
                                                                shrinkWrap:
                                                                    true,
                                                                itemCount:
                                                                    favorite
                                                                        .items!
                                                                        .length,
                                                                physics:
                                                                    const NeverScrollableScrollPhysics(),
                                                                gridDelegate:
                                                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                                                  crossAxisCount:
                                                                      2,
                                                                  mainAxisSpacing:
                                                                      16,
                                                                  crossAxisSpacing:
                                                                      16,
                                                                  childAspectRatio:
                                                                      .85,
                                                                ),
                                                                itemBuilder:
                                                                    (context,
                                                                        itemIndex) {
                                                                  VideoModel
                                                                      video =
                                                                      favorite.items![
                                                                          itemIndex];
                                                                  return FavoriteGallery(
                                                                    imageUrl: video
                                                                        .thumbnail!,
                                                                    videoUrl: video
                                                                        .videoUrl!,
                                                                    duration: video
                                                                        .duration,
                                                                    createdDate: video
                                                                        .dateTimeZoneModel!
                                                                        .dateTime!,
                                                                    showCheckbox:
                                                                        showDeleting,
                                                                    isChecked: _selectedVideos
                                                                        .contains(
                                                                            video),
                                                                    onChange:
                                                                        (isChecked) {
                                                                      setState(
                                                                          () {
                                                                        _singleToggleChecked(
                                                                          isChecked,
                                                                          video,
                                                                        );
                                                                      });
                                                                    },
                                                                  );
                                                                },
                                                              ),
                                                              const SizedBox(
                                                                height: 25,
                                                              )
                                                            ],
                                                          );
                                                  }),
                                            ),
                                          ),
                                        ),
                                      ),
                              ),
                            ],
                          ),
                        ),
            ],
          ),
        ),
      );
    });
  }
}
