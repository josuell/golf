import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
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

  final List<Map<TrainingType, VideoModel>> _selectedVideos = [];
  List<bool> _sectionSelectedList = [];
  final List<FavoriteModel> _favoriteList = [];
  final List<FavoriteModel> _searchList = [];
  final ScrollController _scrollController = ScrollController();

  void initList(ProfilProvider profilProvider) {
    List<FavoriteModel> favList = [];
    if (widget.isTraining!) {
      favList = profilProvider.trainingFavoriteList;
    } else {
      favList = profilProvider.videoAnalyzerFavoriteList;
    }

    _favoriteList.clear();
    _searchList.clear();
    _favoriteList.addAll(favList);
    _searchList.addAll(favList);
  }

  void _search(String text) {
    List<FavoriteModel> results = [];

    if (text.isEmpty) {
      results.addAll(_favoriteList);
    } else {
      for (var favIndex = 0; favIndex < _favoriteList.length; favIndex++) {
        List<VideoModel> videos = [];
        videos = _favoriteList[favIndex].items!.where((element) => element.title!.toLowerCase().contains(text.toLowerCase())).toList();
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
    _searchList.clear();
    _searchList.addAll(results);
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
      TrainingType.other: word.others,
      TrainingType.thematic: word.thematic,
      TrainingType.top10: word.top(10),
    };

    return typeToTitleMap[type] ?? "${word.video} ${word.pro}";
  }

  void _deleteVideos() {
    List<FavoriteModel> tempList = [];
    tempList.addAll(_favoriteList);
    for (var index = 0; index < tempList.length; index++) {
      _searchList[index].items!.removeWhere(
            (element) => _selectedVideos.map((element) => element.values.first).contains(element),
          );
    }
    _searchList.removeWhere((element) => element.items!.isEmpty);
  }

  void _singleToggleChecked(bool isChecked, VideoModel video, TrainingType type) {
    if (isChecked) {
      _selectedVideos.add({
        type: video,
      });
    } else {
      for (var i = 0; i < _selectedVideos.length; i++) {
        if (_selectedVideos[i].containsValue(video)) {
          _selectedVideos.removeAt(i);
        }
      }
    }
  }

  void _multipleToggleChecked(int index, FavoriteModel favorite) {
    _sectionSelectedList[index] = !_sectionSelectedList[index];
    if (_sectionSelectedList[index]) {
      for (var element in favorite.items!) {
        if (!_selectedVideos.map((element) => element.values.first).toList().contains(element)) {
          _selectedVideos.add({
            favorite.type!: element,
          });
        }
      }
    } else {
      for (var element in favorite.items!) {
        for (var i = 0; i < _selectedVideos.length; i++) {
          if (_selectedVideos[i].containsValue(element)) {
            _selectedVideos.removeAt(i);
          }
        }
      }
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      widget.onRefresh().then((value) {
        ProfilProvider profilProvider = Provider.of<ProfilProvider>(context, listen: false);
        initList(profilProvider);
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: const TextScaler.linear(.95),
      ),
      child: Consumer<ProfilProvider>(builder: (context, profilProvider, _) {
        if (_favoriteList.isEmpty) {
          initList(profilProvider);
        }
        return Scaffold(
          body: LoaderWrapper(
            isLoading: (!profilProvider.loadingAnalyse && !profilProvider.loadingTraining && profilProvider.isLoading),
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
                          _search(value);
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
                ((profilProvider.loadingTraining || profilProvider.loadingAnalyse))
                    ? const Expanded(
                        child: Center(
                          child: Loader(),
                        ),
                      )
                    : Expanded(
                        child: _favoriteList.isEmpty
                            ? RefreshIndicator(
                                onRefresh: widget.onRefresh,
                                edgeOffset: 50,
                                child: ListView(
                                  physics: const AlwaysScrollableScrollPhysics(),
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: 16,
                                        right: 16,
                                        bottom: 50,
                                      ),
                                      child: SizedBox(
                                        height: MediaQuery.of(context).size.height - 300,
                                        child: NoDataBloc(
                                          text: word.comingSoon,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : Column(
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
                                                    borderColor: ColorsPallete.gray20,
                                                    backgroundColor: ColorsPallete.gray20,
                                                    radius: 50,
                                                    height: 35,
                                                    text: Text(
                                                      word.cancel.toUpperCase(),
                                                      textAlign: TextAlign.center,
                                                      style: textTheme.displaySmall!.copyWith(
                                                        fontWeight: FontWeight.bold,
                                                        color: ColorsPallete.blue80,
                                                      ),
                                                    ),
                                                    onPressed: () {
                                                      setState(() {
                                                        showDeleting = false;
                                                        _selectedVideos.clear();
                                                        _sectionSelectedList.map((element) => false);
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
                                                              data: _selectedVideos
                                                                  .map((element) => {element.keys.first: element.values.first.uuid})
                                                                  .toList())
                                                          .then((value) {
                                                        setState(() {
                                                          _deleteVideos();
                                                          showDeleting = false;
                                                        });
                                                      });
                                                    },
                                                    child: _selectedVideos.isNotEmpty
                                                        ? SvgPicture.asset(
                                                            AppIconAssets.deleteIcon,
                                                            height: 35,
                                                          )
                                                        : SvgPicture.asset(
                                                            AppIconAssets.deleteIconDisable,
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
                                              style: textTheme.displaySmall!.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                _sectionSelectedList = List.generate(_favoriteList.length, (index) => false);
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
                                        : Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                            ),
                                            child: RefreshIndicator(
                                              onRefresh: widget.onRefresh,
                                              child: ListView.builder(
                                                  key: const PageStorageKey("favorite-scroll-list"),
                                                  controller: _scrollController,
                                                  itemCount: _searchList.length,
                                                  physics: const AlwaysScrollableScrollPhysics(),
                                                  itemBuilder: (context, index) {
                                                    FavoriteModel favorite = _searchList[index];
                                                    return favorite.items!.isEmpty
                                                        ? Container()
                                                        : Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              SizedBox(
                                                                height: 33,
                                                                child: Row(
                                                                  children: [
                                                                    Expanded(
                                                                      child: Text(
                                                                        favoriteTitle(
                                                                          word,
                                                                          favorite.type!,
                                                                        ),
                                                                        style: textTheme.titleSmall,
                                                                      ),
                                                                    ),
                                                                    showDeleting
                                                                        ? Container(
                                                                            clipBehavior: Clip.antiAlias,
                                                                            width: 33,
                                                                            height: 33,
                                                                            decoration: BoxDecoration(
                                                                              borderRadius: BorderRadius.circular(50),
                                                                              color: Colors.white,
                                                                            ),
                                                                            child: Transform.scale(
                                                                              scale: 1.5,
                                                                              child: Checkbox(
                                                                                value: _selectedVideos
                                                                                    .map((element) => element.values.first)
                                                                                    .toList()
                                                                                    .toSet()
                                                                                    .containsAll(favorite.items!),
                                                                                activeColor: ColorsPallete.blue80,
                                                                                tristate: true,
                                                                                fillColor: const WidgetStatePropertyAll(
                                                                                  ColorsPallete.gray20,
                                                                                ),
                                                                                checkColor: Colors.white,
                                                                                side: BorderSide.none,
                                                                                shape: RoundedRectangleBorder(
                                                                                  borderRadius: BorderRadius.circular(50),
                                                                                ),
                                                                                onChanged: (value) {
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
                                                                          )
                                                                        : Container(),
                                                                  ],
                                                                ),
                                                              ),
                                                              const SizedBox(
                                                                height: 20,
                                                              ),
                                                              GridView.builder(
                                                                shrinkWrap: true,
                                                                itemCount: favorite.items!.length,
                                                                physics: const NeverScrollableScrollPhysics(),
                                                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                                                  crossAxisCount: 2,
                                                                  mainAxisSpacing: 16,
                                                                  crossAxisSpacing: 16,
                                                                  childAspectRatio: .85,
                                                                ),
                                                                itemBuilder: (context, itemIndex) {
                                                                  VideoModel video = favorite.items![itemIndex];
                                                                  return FavoriteGallery(
                                                                    isLocked: !video.isEnabled!,
                                                                    imageUrl: video.thumbnail!,
                                                                    videoUrl: video.videoUrl!,
                                                                    title: video.title!,
                                                                    duration: video.duration,
                                                                    createdDate: video.dateTimeZoneModel!.dateTime!,
                                                                    showCheckbox: showDeleting,
                                                                    isChecked: _selectedVideos
                                                                        .map((element) => element.values.first)
                                                                        .toList()
                                                                        .contains(video),
                                                                    onChange: (isChecked) {
                                                                      setState(() {
                                                                        _singleToggleChecked(
                                                                          isChecked,
                                                                          video,
                                                                          favorite.type!,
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
                                ],
                              ),
                      )
              ],
            ),
          ),
        );
      }),
    );
  }
}
