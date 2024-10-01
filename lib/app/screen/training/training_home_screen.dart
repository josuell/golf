import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/morphotypes_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/speed_training_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/training_fault_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/videos_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/coach_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/models/training/videos/custom_category_model.dart';
import 'package:inside_golf_mobile/app/models/training/videos/enum_category_type.dart';
import 'package:inside_golf_mobile/app/screen/training/speed_training/sub_theme_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/training_fault/training_fault_details_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/training_fault/training_faults_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/morphotypes/morphotypes_categories_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/morphotypes/morphotypes_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/program/programs_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/program/sub_program_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/speed_training/speed_trainings_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/videos/custom_categories_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/videos/list_videos_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/videos/free_categories_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/videos/pro_categories_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/training_layout.dart';
import 'package:inside_golf_mobile/app/screen/user/question/welcome_video_screen.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/training/big_gallery.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_screen.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/training/mid_gallery.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/training/small_gallery.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/training/training_fautes_gallery.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_preview_player.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class TrainingHomeScreen extends StatefulWidget {
  const TrainingHomeScreen({super.key});

  @override
  State<TrainingHomeScreen> createState() => _TrainingHomeScreenState();
}

class _TrainingHomeScreenState extends State<TrainingHomeScreen> {
  bool isQuestionOnScreen = false;
  int allProgramIndexSelected = -1;
  bool fetchDataHasError = false;
  List<TrainingLayout> trainingLayout = [];
  List<dynamic> customTrainingLayout = [];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      QuestionProvider questionProvider =
          Provider.of<QuestionProvider>(context, listen: false);
      questionProvider.getQuestion();
      fetchData();
    });
  }

  Future<void> sendTimezone() async {
    ProfilProvider profilProvider =
        Provider.of<ProfilProvider>(context, listen: false);
    try {
      String currentTimeZone = await FlutterTimezone.getLocalTimezone();
      await profilProvider.sendTimezone(currentTimeZone);
      print("timezone: $currentTimeZone");
    } catch (e) {
      throw Exception();
    }
  }

  Future<void> fetchData() async {
    try {
      ProgramProvider programProvider =
          Provider.of<ProgramProvider>(context, listen: false);
      SpeedTrainingProvider speedTrainingProvider =
          Provider.of<SpeedTrainingProvider>(context, listen: false);
      MorphotypesProvider morphotypesProvider =
          Provider.of<MorphotypesProvider>(context, listen: false);
      VideosProvider videosProvider =
          Provider.of<VideosProvider>(context, listen: false);
      TrainingFaultProvider trainingFaultProvider =
          Provider.of<TrainingFaultProvider>(context, listen: false);
      CoachProvider coachProvider =
          Provider.of<CoachProvider>(context, listen: false);

      Future.wait([
        sendTimezone(),
        programProvider.getAllPrograms(),
        speedTrainingProvider.getSpeedTrainings(),
        morphotypesProvider.getCategories(),
        trainingFaultProvider.getTrainingFaults(),
        coachProvider.getAllCoaches(),
        videosProvider.getFreeCategories(),
        videosProvider.getTop10(),
        videosProvider.getCustomSectionList(),
      ]).then((value) => print("Request done"));
    } catch (e) {
      setState(() {
        fetchDataHasError = true;
      });
      throw Exception();
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer6<CoachProvider, ProgramProvider, SpeedTrainingProvider,
            MorphotypesProvider, VideosProvider, TrainingFaultProvider>(
        builder: (context,
            coachProvider,
            programProvider,
            speedTrainingProvider,
            morphotypesProvider,
            videosProvider,
            trainingFaultProvider,
            _) {
      if (Provider.of<HelperProvider>(context, listen: false).isRedirected) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          pushWithNavBar(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  Provider.of<HelperProvider>(context, listen: false)
                      .screenRedirection!,
            ),
          );
        });
      }
      if (Provider.of<QuestionProvider>(context, listen: false)
              .onFetchQuestionError ||
          fetchDataHasError) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          Provider.of<QuestionProvider>(context, listen: false)
              .resetErrorState();
          setState(() {
            fetchDataHasError = false;
          });
          errorDialog(
            word.unexpectedError,
            textButton: word.reload,
            onCallback: () {
              if (fetchDataHasError) {
                fetchData();
              } else {
                Provider.of<QuestionProvider>(context, listen: false)
                    .getQuestion();
              }
            },
          );
        });
      } else {
        showQuestionDialog(
            Provider.of<QuestionProvider>(context, listen: false), word);
      }
      return LoaderWrapper(
        isLoading:
            Provider.of<QuestionProvider>(context, listen: false).isLoading,
        child: Scaffold(
          backgroundColor: ColorsPallete.blue80,
          appBar: AppBar(
            backgroundColor: ColorsPallete.blue80,
            scrolledUnderElevation: 0,
            title: CustomTextField(
              hintColor: ColorsPallete.blue80,
              hintText: AppLocalizations.of(context)!.programsHint,
              onChange: (value) {},
              validator: (validator) => null,
              prefixIcon: Container(
                margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
                padding: const EdgeInsets.symmetric(horizontal: 5),
                height: 38,
                width: 38,
                child: SvgPicture.asset(
                  AppIconAssets.searchIcon,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.only(top: 16),
            child: RefreshIndicator(
              onRefresh: fetchData,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Column(
                      children: [
                        Visibility(
                          visible: programProvider.programs.isNotEmpty ||
                              programProvider.isLoading,
                          child: TrainingLayout(
                            layoutIndex:
                                ConstantValue.programTrainingLayoutIndex,
                            heigthCard:
                                MediaQuery.of(context).size.height / 3.5,
                            title: AppLocalizations.of(context)!.allProgram,
                            gallery: TrainingLayoutGallery.big,
                            onButtonPressed: () {
                              pushScreenWithNavBar(
                                context,
                                const ProgramsScreen(),
                              );
                            },
                            cardContent: _buildWidgetLayout(
                              ConstantValue.programTrainingLayoutIndex,
                            ),
                          ),
                        ),
                        Visibility(
                          visible: videosProvider.top10.isNotEmpty ||
                              videosProvider.isLoading,
                          child: TrainingLayout(
                            layoutIndex: ConstantValue.topTrainingLayoutIndex,
                            heigthCard:
                                MediaQuery.of(context).size.height / 3.5,
                            title: AppLocalizations.of(context)!.top(10),
                            gallery: TrainingLayoutGallery.small,
                            isBackgroundDark: false,
                            onButtonPressed: () {
                              pushScreenWithNavBar(
                                context,
                                ListVideosScreen(
                                  title: word.top(10),
                                  categoryType: CategoryType.top,
                                ),
                              );
                            },
                            cardContent: _buildWidgetLayout(
                              ConstantValue.topTrainingLayoutIndex,
                            ),
                          ),
                        ),
                        Visibility(
                          visible:
                              speedTrainingProvider.speedTrainings.isNotEmpty ||
                                  speedTrainingProvider.isLoading,
                          child: TrainingLayout(
                            layoutIndex: ConstantValue.speedTrainingLayoutIndex,
                            heigthCard:
                                MediaQuery.of(context).size.height / 3.5,
                            title: AppLocalizations.of(context)!.speedTraining,
                            gallery: TrainingLayoutGallery.mid,
                            isBackgroundDark: false,
                            onButtonPressed: () {
                              pushScreenWithNavBar(
                                context,
                                const SpeedTrainingsScreen(),
                              );
                            },
                            cardContent: _buildWidgetLayout(
                              ConstantValue.speedTrainingLayoutIndex,
                            ),
                          ),
                        ),
                        Visibility(
                          visible: trainingFaultProvider
                                  .trainingFaultParams.sections.isNotEmpty ||
                              trainingFaultProvider.isLoading,
                          child: TrainingLayout(
                            layoutIndex:
                                ConstantValue.faultsTrainingLayoutIndex,
                            heigthCard:
                                MediaQuery.of(context).size.height / 3.5,
                            title: AppLocalizations.of(context)!.trainingFault,
                            isBackgroundDark: true,
                            gallery: TrainingLayoutGallery.trainingFault,
                            onButtonPressed: () {
                              pushScreenWithNavBar(
                                context,
                                const TrainingFaultsScreen(),
                              );
                            },
                            cardContent: _buildWidgetLayout(
                              ConstantValue.faultsTrainingLayoutIndex,
                            ),
                          ),
                        ),
                        Visibility(
                          visible: morphotypesProvider.categories.isNotEmpty ||
                              morphotypesProvider.isLoading,
                          child: TrainingLayout(
                            layoutIndex:
                                ConstantValue.morphotypeTrainingLayoutIndex,
                            heigthCard:
                                MediaQuery.of(context).size.height / 3.5,
                            title: AppLocalizations.of(context)!.morphotypes,
                            isBackgroundDark: false,
                            gallery: TrainingLayoutGallery.small,
                            onButtonPressed: () {
                              pushScreenWithNavBar(
                                context,
                                const MorphotypesCategoriesScreen(),
                              );
                            },
                            cardContent: _buildWidgetLayout(
                              ConstantValue.morphotypeTrainingLayoutIndex,
                            ),
                          ),
                        ),
                        Visibility(
                          visible: videosProvider.freeCategoryList.isNotEmpty ||
                              videosProvider.isLoading,
                          child: TrainingLayout(
                            layoutIndex:
                                ConstantValue.freeVideoTrainingLayoutIndex,
                            heigthCard:
                                MediaQuery.of(context).size.height / 3.5,
                            title: AppLocalizations.of(context)!.freeVideo,
                            isBackgroundDark: true,
                            gallery: TrainingLayoutGallery.small,
                            onButtonPressed: () {
                              pushScreenWithNavBar(
                                context,
                                FreeCategoriesScreen(
                                  appBarTitle:
                                      AppLocalizations.of(context)!.freeVideo,
                                ),
                              );
                            },
                            cardContent: _buildWidgetLayout(
                              ConstantValue.freeVideoTrainingLayoutIndex,
                            ),
                          ),
                        ),
                        Visibility(
                          visible: coachProvider.coachList.isNotEmpty ||
                              videosProvider.isLoading,
                          child: TrainingLayout(
                            layoutIndex:
                                ConstantValue.proVideoTrainingLayoutIndex,
                            heigthCard:
                                MediaQuery.of(context).size.height / 3.5,
                            title: AppLocalizations.of(context)!.videoPerPro,
                            isBackgroundDark: false,
                            gallery: TrainingLayoutGallery.small,
                            onButtonPressed: () {
                              pushScreenWithNavBar(
                                context,
                                ProCategoriesScreen(
                                  appBarTitle:
                                      AppLocalizations.of(context)!.videoPerPro,
                                ),
                              );
                            },
                            cardContent: _buildWidgetLayout(
                              ConstantValue.proVideoTrainingLayoutIndex,
                            ),
                          ),
                        ),
                      ],
                    ),
                    ListView.builder(
                      itemCount: videosProvider.customSectionList.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Visibility(
                          visible: videosProvider.customSectionList[index]
                              .videoCategories!.isNotEmpty,
                          child: TrainingLayout(
                            isBackgroundDark: index.isEven,
                            layoutIndex: index,
                            title:
                                videosProvider.customSectionList[index].title,
                            onButtonPressed: () {
                              pushScreenWithNavBar(
                                context,
                                CustomCategoriesScreen(
                                  sectionID: videosProvider
                                      .customSectionList[index].id,
                                  appBarTitle: videosProvider
                                      .customSectionList[index].title,
                                ),
                              );
                            },
                            cardContent: _buildTrainingCustomLayout(
                              videosProvider
                                  .customSectionList[index].videoCategories!,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildWidgetLayout(int index) {
    switch (index) {
      case ConstantValue.programTrainingLayoutIndex:
        return _buildTrainingLayoutProgram(
          Provider.of<ProgramProvider>(context, listen: false),
        );
      case ConstantValue.topTrainingLayoutIndex:
        return _buildTrainingLayoutTop(
          Provider.of<VideosProvider>(context, listen: false),
        );
      case ConstantValue.speedTrainingLayoutIndex:
        return _buildTrainingLayoutSpeedTraining(
          Provider.of<SpeedTrainingProvider>(context, listen: false),
        );
      case ConstantValue.faultsTrainingLayoutIndex:
        return _buildTrainingLayoutTrainingFault(
          Provider.of<TrainingFaultProvider>(context, listen: false),
        );
      case ConstantValue.morphotypeTrainingLayoutIndex:
        return _buildTrainingLayoutMorphotype(
          Provider.of<MorphotypesProvider>(context, listen: false),
        );
      case ConstantValue.freeVideoTrainingLayoutIndex:
        return _buildTrainingLayoutFreeVideo(
          Provider.of<VideosProvider>(context, listen: false),
        );
      case ConstantValue.proVideoTrainingLayoutIndex:
        return _buildTrainingLayoutProVideo(
          Provider.of<CoachProvider>(context, listen: false),
        );
      default:
        return _buildTrainingLayoutProgram(
          Provider.of<ProgramProvider>(context, listen: false),
        );
    }
  }

  Widget _buildTrainingLayoutProgram(ProgramProvider programProvider) {
    return SizedBox(
      width: 310,
      height: 252,
      child: ListView.builder(
        itemCount:
            programProvider.isLoading ? 2 : programProvider.programs.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return programProvider.isLoading
              ? BigGallery(
                  imageUrl: programProvider.defaultProgram.imageUrl,
                  title: programProvider.defaultProgram.name,
                  isLoading: true,
                )
              : BigGallery(
                  imageUrl: programProvider.programs[index].imageUrl,
                  title: programProvider.programs[index].name,
                  isLocked: true,
                  isLoading: programProvider.isLoading,
                  showInfo: allProgramIndexSelected == index,
                  infoList: programProvider.programs[index].specifications,
                  onExplore: () {
                    pushScreenWithNavBar(
                      context,
                      SubProgramScreen(
                        program: programProvider.programs[index],
                      ),
                    );
                  },
                  showInfoOnClicked: () {
                    setState(() {
                      if (allProgramIndexSelected != index) {
                        allProgramIndexSelected = index;
                      } else {
                        allProgramIndexSelected = -1;
                      }
                    });
                  },
                );
        },
      ),
    );
  }

  Widget _buildTrainingLayoutTop(VideosProvider videosProvider) {
    return SizedBox(
      width: 155,
      height: 207,
      child: ListView.builder(
        itemCount: videosProvider.isLoading ? 3 : videosProvider.top10.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return videosProvider.isLoading
              ? SmallGallery(
                  imageUrl: '',
                  title: 'Chipping',
                  isLoading: videosProvider.isLoading,
                  showBadge: false,
                  index: index + 1,
                )
              : SmallGallery(
                  imageUrl: videosProvider.top10[index].thumbnail!,
                  title: videosProvider.top10[index].title!,
                  isLoading: videosProvider.isLoading,
                  showBadge: false,
                  index: index + 1,
                  onTap: () {
                    pushWithoutNavBar(
                      context,
                      MaterialPageRoute(
                        builder: ((_) => VideoPreviewPlayer(
                              videoUrl: videosProvider.top10[index].videoUrl!,
                              defaultImageUrl:
                                  videosProvider.top10[index].thumbnail!,
                              video: videosProvider.top10[index],
                            )),
                      ),
                    );
                  },
                );
        },
      ),
    );
  }

  Widget _buildTrainingLayoutSpeedTraining(
    SpeedTrainingProvider speedTrainingProvider,
  ) {
    return SizedBox(
      width: 314,
      height: 119,
      child: ListView.builder(
        itemCount: speedTrainingProvider.isLoading
            ? 3
            : speedTrainingProvider.speedTrainings.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return speedTrainingProvider.isLoading
              ? MidGallery(
                  imageUrl:
                      speedTrainingProvider.defaultSpeedTrainings.imageUrl,
                  title: speedTrainingProvider.defaultSpeedTrainings.imageUrl,
                  isLoading: true,
                )
              : MidGallery(
                  imageUrl:
                      speedTrainingProvider.speedTrainings[index].imageUrl,
                  title: speedTrainingProvider.speedTrainings[index].title,
                  onTap: () {
                    pushWithNavBar(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SubThemeScreen(
                          speedTraining:
                              speedTrainingProvider.speedTrainings[index],
                        ),
                      ),
                    );
                  },
                );
        },
      ),
    );
  }

  Widget _buildTrainingLayoutTrainingFault(
    TrainingFaultProvider trainingFaultProvider,
  ) {
    return SizedBox(
      width: 114,
      height: 141,
      child: ListView.builder(
        itemCount: trainingFaultProvider.isLoading
            ? 3
            : trainingFaultProvider.trainingFaultList.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return trainingFaultProvider.isLoading
              ? const TrainingFautesGallery(
                  imageUrl: '',
                  labelText: "Pas d'angles",
                  isLoading: true,
                )
              : TrainingFautesGallery(
                  imageUrl:
                      trainingFaultProvider.trainingFaultList[index].poster!,
                  labelText:
                      trainingFaultProvider.trainingFaultList[index].title!,
                  onTap: () {
                    pushScreenWithNavBar(
                      context,
                      TrainingFaultDetailsScreen(
                        fault: trainingFaultProvider.trainingFaultList[index],
                      ),
                    );
                  },
                );
        },
      ),
    );
  }

  Widget _buildTrainingLayoutMorphotype(
    MorphotypesProvider morphotypesProvider,
  ) {
    return SizedBox(
      width: 155,
      height: 207,
      child: ListView.builder(
        itemCount: morphotypesProvider.isLoading
            ? 3
            : morphotypesProvider.categories.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return morphotypesProvider.isLoading
              ? SmallGallery(
                  imageUrl:
                      morphotypesProvider.defaultMorphotypeCategory.imageUrl,
                  title: morphotypesProvider.defaultMorphotypeCategory.title,
                  showBadge: false,
                  isLoading: true,
                  index: 1,
                )
              : SmallGallery(
                  imageUrl: morphotypesProvider.categories[index].imageUrl,
                  title: morphotypesProvider.categories[index].title,
                  showBadge: false,
                  isLoading: morphotypesProvider.isLoading,
                  index: index + 1,
                  onTap: () {
                    pushScreenWithNavBar(
                      context,
                      MorphotypesScreen(
                          category: morphotypesProvider.categories[index]),
                    );
                  },
                );
        },
      ),
    );
  }

  Widget _buildTrainingLayoutFreeVideo(VideosProvider videosProvider) {
    return SizedBox(
      width: 155,
      height: 207,
      child: ListView.builder(
        itemCount: videosProvider.isLoading
            ? 3
            : videosProvider.freeCategoryList.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return videosProvider.isLoading
              ? const SmallGallery(
                  title: "Free video",
                  imageUrl: "imageUrl",
                  isLoading: true,
                  showBadge: false,
                  index: 1,
                )
              : SmallGallery(
                  onTap: () {
                    videosProvider.setFreeVideoList(
                        videosProvider.freeCategoryList[index]);
                    pushScreenWithNavBar(
                      context,
                      ListVideosScreen(
                        title: videosProvider.freeCategoryList[index].title!,
                        addPrefix: false,
                        categoryType: CategoryType.free,
                        freeCategoryModel:
                            videosProvider.freeCategoryList[index],
                      ),
                    );
                  },
                  imageUrl: videosProvider.freeCategoryList[index].imageUrl!,
                  title: videosProvider.freeCategoryList[index].title!,
                  showBadge: true,
                  index: index + 1,
                  tag: Padding(
                    padding: const EdgeInsets.only(
                      top: 9,
                      right: 14,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: ColorsPallete.orange90,
                          ),
                          child: Text(
                            "Free",
                            style: Theme.of(context)
                                .textTheme
                                .displayMedium!
                                .copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                          ),
                        )
                      ],
                    ),
                  ),
                );
        },
      ),
    );
  }

  Widget _buildTrainingLayoutProVideo(CoachProvider coachProvider) {
    return SizedBox(
      width: 155,
      height: 207,
      child: Builder(builder: (context) {
        return ListView.builder(
          itemCount:
              coachProvider.isLoading ? 3 : coachProvider.coachList.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return coachProvider.isLoading
                ? const SmallGallery(
                    title: "Pro video",
                    imageUrl: "imageUrl",
                    isLoading: true,
                    showBadge: false,
                    index: 1,
                  )
                : SmallGallery(
                    onTap: () {
                      coachProvider
                          .setCoachVideoList(coachProvider.coachList[index]);
                      pushScreenWithNavBar(
                        context,
                        ListVideosScreen(
                          title: coachProvider.coachList[index].firstname!,
                          addPrefix: true,
                          coachModel: coachProvider.coachList[index],
                          categoryType: CategoryType.pro,
                        ),
                      );
                    },
                    imageUrl: coachProvider.coachList[index].imageUrl!,
                    title: coachProvider.coachList[index].firstname!,
                    showBadge: false,
                    index: index + 1,
                  );
          },
        );
      }),
    );
  }

  Widget _buildTrainingCustomLayout(List<CustomCategoryModel> videoCategories) {
    return SizedBox(
      width: 155,
      height: 207,
      child: ListView.builder(
        itemCount: videoCategories.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return SmallGallery(
            imageUrl: videoCategories[index].imageUrl,
            title: videoCategories[index].title,
            showBadge: false,
            index: index + 1,
            onTap: () {
              Provider.of<VideosProvider>(context, listen: false)
                  .setCustomVideoList(videoCategories[index]);
              pushScreenWithNavBar(
                context,
                ListVideosScreen(
                  customCategoryModel: videoCategories[index],
                  title: videoCategories[index].title,
                  addPrefix: true,
                  categoryType: CategoryType.custom,
                ),
              );
            },
          );
        },
      ),
    );
  }

  void showQuestionDialog(
      QuestionProvider userProvider, AppLocalizations word) {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (userProvider.questionModel != null &&
          !isQuestionOnScreen &&
          !userProvider.questionModel!.isAnsweredQuestion!) {
        isQuestionOnScreen = true;

        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => PopScope(
            canPop: false,
            child: QuestionScreen(
              questionModel: userProvider.questionModel!,
              onCallback: () async {
                await Provider.of<ProfilProvider>(context, listen: false)
                    .getProfil(context);
                successDialog(
                  word.userCreatedSuccess,
                  canPop: false,
                  autoClosed: userProvider.welcomeVideoUrl.isEmpty,
                  buttonText: word.iExplore,
                  onCallback: (ctx) {
                    if (userProvider.welcomeVideoUrl.isNotEmpty) {
                      welcomeVideoDialog(ctx, userProvider);
                    }
                  },
                );
              },
            ),
          ),
        );
      }
    });
  }

  void welcomeVideoDialog(
      BuildContext ctx, QuestionProvider questionProvider) async {
    showDialog(
        context: ctx,
        builder: (_) {
          return WelcomeVideoScreen(
            videoUrl: questionProvider.welcomeVideoUrl,
          );
        });
  }

  void successDialog(
    String message, {
    void Function(BuildContext ctx)? onCallback,
    bool canPop = true,
    bool autoClosed = true,
    String? buttonText,
  }) {
    DialogUtils.showMessageDialog(
      context,
      text: message,
      primaryButtonText: buttonText ?? "OK",
      dialogType: DialogType.success,
      autoCloseOnPrimaryButtonClicked: false,
      primaryButtonAction: (ctx) {
        Navigator.of(ctx).pop();
        onCallback!(ctx);
      },
    );
  }

  void errorDialog(
    String message, {
    void Function()? onCallback,
    String? textButton,
  }) {
    DialogUtils.showMessageDialog(
      context,
      text: message,
      primaryButtonText: textButton,
      secondaryButtonText: AppLocalizations.of(context)!.close,
      primaryButtonColor: ColorsPallete.blue80,
      dialogType: DialogType.error,
      primaryButtonAction: (ctx) {
        if (onCallback != null) {
          onCallback();
        }
      },
    );
  }
}
