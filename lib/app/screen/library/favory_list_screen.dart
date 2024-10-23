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
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class FavoriteListScreen extends StatefulWidget {
  final List<FavoriteModel> favoriteList;
  const FavoriteListScreen({
    super.key,
    required this.favoriteList,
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
  bool isTraining = true;

  @override
  void initState() {
    super.initState();
    _favoriteList = widget.favoriteList;
    _searchList = widget.favoriteList;
    _sectionSelectedList =
        List.generate(widget.favoriteList.length, (index) => false);
  }

  void search(String text) {
    _searchList = _favoriteList
        .where((element) => element.type!.trainingTypeString
            .toLowerCase()
            .contains(text.toLowerCase()))
        .toList();
  }

  String favoriteTitle(
    AppLocalizations word,
    TrainingType type,
  ) {
    switch (type) {
      case TrainingType.pro:
        return "${word.video} ${word.pro}";
      case TrainingType.free:
        return "${word.video} ${word.free}";
      case TrainingType.trainingFaute:
        return word.trainingFault;
      case TrainingType.morphotype:
        return word.morphotypes;
      case TrainingType.speedTraining:
        return word.speedTraining;
      case TrainingType.program:
        return word.program;
      case TrainingType.customSection:
        return word.sector;
      case TrainingType.top10:
        return word.top(10);
      default:
        return "${word.video} ${word.pro}";
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<ProfilProvider>(builder: (context, profilProvider, _) {
      return Scaffold(
        body: LoaderWrapper(
          isLoading: profilProvider.isLoading,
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
              _favoriteList.isEmpty
                  ? const Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 16,
                          right: 16,
                          bottom: 50,
                        ),
                        child: NoDataBloc(),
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
                                            borderColor: ColorsPallete.gray20,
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
                                        InkWell(
                                          onTap: () async {
                                            await profilProvider
                                                .removeFavorite(
                                                    uuidList: _selectedVideos
                                                        .map((element) =>
                                                            element.uuid)
                                                        .toList())
                                                .then((value) {
                                              setState(() {
                                                var listLength =
                                                    _searchList.length;
                                                for (var index = 0;
                                                    index < listLength;
                                                    index++) {
                                                  for (var video
                                                      in _searchList[index]
                                                          .items!) {
                                                    if (_selectedVideos
                                                        .contains(video)) {
                                                      _searchList[index]
                                                          .items!
                                                          .remove(video);
                                                      _selectedVideos
                                                          .remove(video);
                                                    }
                                                  }
                                                  if (_searchList[index]
                                                      .items!
                                                      .isEmpty) {
                                                    _searchList.removeAt(index);
                                                    _sectionSelectedList
                                                        .removeAt(index);
                                                  }
                                                }
                                                showDeleting = false;
                                              });
                                            });
                                          },
                                          child: SvgPicture.asset(
                                            AppIconAssets.deleteIcon,
                                            height: 35,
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
                                : SingleChildScrollView(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                      ),
                                      child: ListView.builder(
                                          itemCount: _searchList.length,
                                          shrinkWrap: true,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          itemBuilder: (context, index) {
                                            FavoriteModel favorite =
                                                _searchList[index];
                                            return favorite.items!.isEmpty
                                                ? Container()
                                                : Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Expanded(
                                                            child: Text(
                                                              favoriteTitle(
                                                                word,
                                                                favorite.type!,
                                                              ),
                                                              style: textTheme
                                                                  .titleSmall,
                                                            ),
                                                          ),
                                                          Container(
                                                            clipBehavior:
                                                                Clip.antiAlias,
                                                            width: 33,
                                                            height: 33,
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          50),
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                            child:
                                                                Transform.scale(
                                                              scale: 1.5,
                                                              child: Checkbox(
                                                                value:
                                                                    _sectionSelectedList[
                                                                        index],
                                                                activeColor:
                                                                    ColorsPallete
                                                                        .blue80,
                                                                tristate: true,
                                                                fillColor:
                                                                    const WidgetStatePropertyAll(
                                                                  ColorsPallete
                                                                      .gray20,
                                                                ),
                                                                checkColor:
                                                                    Colors
                                                                        .white,
                                                                side: BorderSide
                                                                    .none,
                                                                shape:
                                                                    RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              50),
                                                                ),
                                                                onChanged:
                                                                    (value) {
                                                                  setState(() {
                                                                    showDeleting =
                                                                        true;
                                                                    _sectionSelectedList[
                                                                            index] =
                                                                        !_sectionSelectedList[
                                                                            index];
                                                                    if (_sectionSelectedList[
                                                                        index]) {
                                                                      for (var element
                                                                          in favorite
                                                                              .items!) {
                                                                        if (!_selectedVideos
                                                                            .contains(element)) {
                                                                          _selectedVideos
                                                                              .add(element);
                                                                        }
                                                                      }
                                                                    } else {
                                                                      for (var element
                                                                          in favorite
                                                                              .items!) {
                                                                        if (_selectedVideos
                                                                            .contains(element)) {
                                                                          _selectedVideos
                                                                              .remove(element);
                                                                        }
                                                                      }
                                                                    }
                                                                  });
                                                                },
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(
                                                        height: 20,
                                                      ),
                                                      GridView.builder(
                                                        shrinkWrap: true,
                                                        itemCount: favorite
                                                            .items!.length,
                                                        physics:
                                                            const NeverScrollableScrollPhysics(),
                                                        gridDelegate:
                                                            const SliverGridDelegateWithFixedCrossAxisCount(
                                                          crossAxisCount: 2,
                                                          mainAxisSpacing: 16,
                                                          crossAxisSpacing: 16,
                                                          childAspectRatio: .85,
                                                        ),
                                                        itemBuilder: (context,
                                                            itemIndex) {
                                                          VideoModel video =
                                                              favorite.items![
                                                                  itemIndex];
                                                          return FavoriteGallery(
                                                            imageUrl: video
                                                                .thumbnail!,
                                                            videoUrl:
                                                                video.videoUrl!,
                                                            createdDate: video
                                                                .dateTimeZoneModel!
                                                                .dateTime!,
                                                            showCheckbox:
                                                                showDeleting,
                                                            isChecked:
                                                                _selectedVideos
                                                                    .contains(
                                                                        video),
                                                            onChange:
                                                                (isChecked) {
                                                              setState(() {
                                                                if (isChecked) {
                                                                  _selectedVideos
                                                                      .add(
                                                                          video);
                                                                } else {
                                                                  _selectedVideos
                                                                      .remove(
                                                                          video);
                                                                }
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
                    ),
            ],
          ),
        ),
      );
    });
  }
}
