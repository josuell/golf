import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/training/provider/custom_section_provider.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/morphotypes_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/speed_training_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/training_fault_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/videos_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/models/training/videos/video_category_model.dart';
import 'package:inside_golf_mobile/app/screen/training/training_fault/training_faults_list_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/morphotypes/morphotypes_categories_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/morphotypes/morphotypes_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/program/programs_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/program/sub_program_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/speed_training/speed_trainings_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/videos/list_videos_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/videos/videos_categories_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/training_layout.dart';
import 'package:inside_golf_mobile/app/screen/user/question/welcome_video_screen.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/training/big_gallery.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_screen.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/training/mid_gallery.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/training/small_gallery.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/training/training_fautes_gallery.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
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
      try {
        fetchData();
      } catch (e) {
        setState(() {
          fetchDataHasError = true;
        });
      }
    });
  }

  Future<void> fetchData() async {
    try {
      ProgramProvider programProvider =
          Provider.of<ProgramProvider>(context, listen: false);
      SpeedTrainingProvider speedTrainingProvider =
          Provider.of<SpeedTrainingProvider>(context, listen: false);
      var morphotypesProvider =
          Provider.of<MorphotypesProvider>(context, listen: false);
      var videosProvider = Provider.of<VideosProvider>(context, listen: false);
      CustomSectionProvider customSectionProvider =
          Provider.of<CustomSectionProvider>(context, listen: false);
      TrainingFaultProvider trainingFaultProvider =
          Provider.of<TrainingFaultProvider>(context, listen: false);

      buildTrainingLayout(
          programProvider, speedTrainingProvider, morphotypesProvider);

      Future.wait([
        programProvider.getAllPrograms(),
        speedTrainingProvider.getSpeedTrainings(),
        morphotypesProvider.getCategories(),
        videosProvider.getCategories(CategoryType.pro),
        videosProvider.getCategories(CategoryType.free),
        customSectionProvider.getCustomSectionList(),
        trainingFaultProvider.getTrainingFaults()
      ]).then((value) {
        if (programProvider.programs.isEmpty) {
          trainingLayout.removeAt(ConstantValue.programTrainingLayoutIndex);
        }
        if (speedTrainingProvider.speedTrainings.isEmpty) {
          trainingLayout.removeAt(ConstantValue.speedTrainingLayoutIndex);
        }
        if (morphotypesProvider.categories.isEmpty) {
          trainingLayout.removeAt(ConstantValue.morphotypeTrainingLayoutIndex);
        }
        if (videosProvider.proVideoList.isEmpty) {
          trainingLayout.removeAt(ConstantValue.proVideoTrainingLayoutIndex);
        }
        if (videosProvider.freeVideoList.isEmpty) {
          trainingLayout.removeAt(ConstantValue.freeVideoTrainingLayoutIndex);
        }
      });
    } catch (e) {
      throw Exception();
    }
  }

  void buildTrainingLayout(
      ProgramProvider programProvider,
      SpeedTrainingProvider speedTrainingProvider,
      MorphotypesProvider morphotypesProvider) {
    trainingLayout = [
      TrainingLayout(
        layoutIndex: ConstantValue.programTrainingLayoutIndex,
        heigthCard: MediaQuery.of(context).size.height / 3.5,
        title: AppLocalizations.of(context)!.allProgram,
        gallery: TrainingLayoutGallery.big,
        onButtonPressed: () {
          pushScreenWithNavBar(context, const ProgramsScreen());
        },
        cardContent: Container(),
      ),
      TrainingLayout(
          layoutIndex: ConstantValue.topTrainingLayoutIndex,
          heigthCard: MediaQuery.of(context).size.height / 3.5,
          title: AppLocalizations.of(context)!.top(10),
          gallery: TrainingLayoutGallery.small,
          isBackgroundDark: false,
          onButtonPressed: () {},
          cardContent: Container()),
      TrainingLayout(
        layoutIndex: ConstantValue.speedTrainingLayoutIndex,
        heigthCard: MediaQuery.of(context).size.height / 3.5,
        title: AppLocalizations.of(context)!.speedTraining,
        gallery: TrainingLayoutGallery.mid,
        isBackgroundDark: false,
        onButtonPressed: () {
          pushScreenWithNavBar(
            context,
            const SpeedTrainingsScreen(),
          );
        },
        cardContent: Container(),
      ),
      TrainingLayout(
        layoutIndex: ConstantValue.faultsTrainingLayoutIndex,
        heigthCard: MediaQuery.of(context).size.height / 3.5,
        title: AppLocalizations.of(context)!.trainingFault,
        isBackgroundDark: true,
        gallery: TrainingLayoutGallery.trainingFault,
        onButtonPressed: () {
          pushScreenWithNavBar(
            context,
            const TrainingFaultsListScreen(),
          );
        },
        cardContent: Container(),
      ),
      TrainingLayout(
        layoutIndex: ConstantValue.morphotypeTrainingLayoutIndex,
        heigthCard: MediaQuery.of(context).size.height / 3.5,
        title: AppLocalizations.of(context)!.morphotypes,
        isBackgroundDark: false,
        gallery: TrainingLayoutGallery.small,
        onButtonPressed: () {
          pushScreenWithNavBar(
            context,
            const MorphotypesCategoriesScreen(),
          );
        },
        cardContent: Container(),
      ),
      TrainingLayout(
        layoutIndex: ConstantValue.freeVideoTrainingLayoutIndex,
        heigthCard: MediaQuery.of(context).size.height / 3.5,
        title: AppLocalizations.of(context)!.freeVideo,
        isBackgroundDark: true,
        gallery: TrainingLayoutGallery.small,
        onButtonPressed: () {
          pushScreenWithNavBar(
            context,
            VideosCategoriesScreen(
              categoryType: CategoryType.free,
              appBarTitle: AppLocalizations.of(context)!.freeVideo,
            ),
          );
        },
        cardContent: Container(),
      ),
      TrainingLayout(
        layoutIndex: ConstantValue.proVideoTrainingLayoutIndex,
        heigthCard: MediaQuery.of(context).size.height / 3.5,
        title: AppLocalizations.of(context)!.videoPerPro,
        isBackgroundDark: false,
        gallery: TrainingLayoutGallery.small,
        onButtonPressed: () {
          pushScreenWithNavBar(
            context,
            VideosCategoriesScreen(
              categoryType: CategoryType.pro,
              appBarTitle: AppLocalizations.of(context)!.videoPerPro,
            ),
          );
        },
        cardContent: Container(),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer6<QuestionProvider, ProgramProvider, SpeedTrainingProvider,
            MorphotypesProvider, VideosProvider, CustomSectionProvider>(
        builder: (context,
            questionProvider,
            programProvider,
            speedTrainingProvider,
            morphotypesProvider,
            videosProvider,
            customSectionProvider,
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
      if (questionProvider.onFetchQuestionError || fetchDataHasError) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          questionProvider.resetErrorState();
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
                questionProvider.getQuestion();
              }
            },
          );
        });
      } else {
        // showQuestionDialog(questionProvider, word);
      }
      return LoaderWrapper(
        isLoading: questionProvider.isLoading,
        child: Scaffold(
          backgroundColor: ColorsPallete.blue80,
          appBar: AppBar(
            backgroundColor: ColorsPallete.blue80,
            scrolledUnderElevation: 0,
            title: PreferredSize(
              preferredSize: const Size.fromHeight(56.0),
              child: CustomTextField(
                  hintColor: ColorsPallete.blue80,
                  hintText: AppLocalizations.of(context)!.programsHint,
                  onChange: (value) {},
                  validator: (validator) => null,
                  prefixIcon: Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
                    padding: const EdgeInsets.all(5),
                    height: 38,
                    width: 38,
                    child: SvgPicture.asset(
                      AppIconAssets.searchIcon,
                      fit: BoxFit.contain,
                    ),
                  )),
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: trainingLayout.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Visibility(
                      visible: index < trainingLayout.length,
                      child: TrainingLayout(
                        title: trainingLayout[index].title,
                        isBackgroundDark: index.isEven,
                        gallery: trainingLayout[index].gallery,
                        onButtonPressed: trainingLayout[index].onButtonPressed,
                        cardContent: buildWidgetLayout(
                          trainingLayout[index].layoutIndex!,
                          index.isEven,
                        ),
                      ),
                    );
                  },
                ),
                ListView.builder(
                  itemCount: customSectionProvider.customSectionList.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Visibility(
                      visible: customSectionProvider
                          .customSectionList[index]['trainingVideoCategories']
                          .isNotEmpty,
                      child: TrainingLayout(
                        isBackgroundDark: index.isEven,
                        layoutIndex: index,
                        title: customSectionProvider.customSectionList[index]
                            ['title'],
                        cardContent: SizedBox(
                          width: 155,
                          height: 207,
                          child: ListView.builder(
                            itemCount: customSectionProvider
                                .customSectionList[index]
                                    ['trainingVideoCategories']
                                .length,
                            // shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            // physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, innerIndex) {
                              return SmallGallery(
                                imageUrl: customSectionProvider
                                            .customSectionList[index]
                                        ['trainingVideoCategories'][innerIndex]
                                    ['imageUrl'],
                                title: customSectionProvider
                                            .customSectionList[index]
                                        ['trainingVideoCategories'][innerIndex]
                                    ['title'],
                                isLoading: customSectionProvider.onLoading,
                                showBadge: false,
                                index: innerIndex + 1,
                              );
                            },
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget buildWidgetLayout(int index, bool isDarker) {
    switch (index) {
      case ConstantValue.programTrainingLayoutIndex:
        return buildTrainingLayoutProgram(
          Provider.of<ProgramProvider>(context, listen: false),
        );
      case ConstantValue.topTrainingLayoutIndex:
        return buildTrainingLayoutTop(
          Provider.of<ProgramProvider>(context, listen: false),
        );
      case ConstantValue.speedTrainingLayoutIndex:
        return buildTrainingLayoutSpeedTraining(
          Provider.of<SpeedTrainingProvider>(context, listen: false),
        );
      case ConstantValue.faultsTrainingLayoutIndex:
        return buildTrainingLayoutTrainingFault(
          Provider.of<SpeedTrainingProvider>(context, listen: false),
          isDarker,
        );
      case ConstantValue.morphotypeTrainingLayoutIndex:
        return buildTrainingLayoutMorphotype(
          Provider.of<MorphotypesProvider>(context, listen: false),
        );
      case ConstantValue.freeVideoTrainingLayoutIndex:
        return buildTrainingLayoutFreeVideo(
          Provider.of<VideosProvider>(context, listen: false),
        );
      case ConstantValue.proVideoTrainingLayoutIndex:
        return buildTrainingLayoutProVideo(
          Provider.of<VideosProvider>(context, listen: false),
        );
      case ConstantValue.customSectionLayoutIndex:
        return buildTrainingCustomLayout(
            Provider.of<CustomSectionProvider>(context, listen: false));
      default:
        return buildTrainingLayoutProgram(
          Provider.of<ProgramProvider>(context, listen: false),
        );
    }
  }

  Widget buildTrainingCustomLayout(
      CustomSectionProvider customSectionProvider) {
    return SizedBox(
      width: 155,
      height: 207,
      child: ListView.builder(
        itemCount: customSectionProvider.customSectionList.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return SmallGallery(
            imageUrl:
                'https://img.freepik.com/photos-gratuite/gros-plan-joueur-golf_23-2150947215.jpg?t=st=1716817090~exp=1716820690~hmac=d0c9a893507a26fb2e0e7816a799d0ff95734e79197eb8018de660ae1c8e891e&w=360',
            title: customSectionProvider.customSectionList[index]['title'],
            isLoading: customSectionProvider.onLoading,
            showBadge: false,
            index: index + 1,
          );
        },
      ),
    );
  }

  Widget buildTrainingLayoutProgram(ProgramProvider programProvider) {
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

  Widget buildTrainingLayoutTop(ProgramProvider programProvider) {
    return SizedBox(
      width: 155,
      height: 207,
      child: ListView.builder(
        itemCount: 3,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return SmallGallery(
            imageUrl:
                'https://img.freepik.com/photos-gratuite/gros-plan-joueur-golf_23-2150947215.jpg?t=st=1716817090~exp=1716820690~hmac=d0c9a893507a26fb2e0e7816a799d0ff95734e79197eb8018de660ae1c8e891e&w=360',
            title: 'Chipping',
            isLoading: programProvider.isLoading,
            showBadge: false,
            index: index + 1,
          );
        },
      ),
    );
  }

  Widget buildTrainingLayoutSpeedTraining(
      SpeedTrainingProvider speedTrainingProvider) {
    return SizedBox(
      width: 314,
      height: 119,
      child: ListView.builder(
        itemCount: speedTrainingProvider.onLoading
            ? 3
            : speedTrainingProvider.speedTrainings.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return speedTrainingProvider.onLoading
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
                );
        },
      ),
    );
  }

  Widget buildTrainingLayoutTrainingFault(
    SpeedTrainingProvider speedTrainingProvider,
    bool isDarker,
  ) {
    return SizedBox(
      width: 114,
      height: 141,
      child: ListView.builder(
        itemCount: 3,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return TrainingFautesGallery(
            imageUrl: 'https://www.svgrepo.com/show/19461/url-link.svg',
            labelText: "Pas d'angles",
            isDarker: isDarker,
          );
        },
      ),
    );
  }

  Widget buildTrainingLayoutMorphotype(
      MorphotypesProvider morphotypesProvider) {
    return SizedBox(
      width: 155,
      height: 207,
      child: ListView.builder(
        itemCount: morphotypesProvider.onLoading
            ? 3
            : morphotypesProvider.categories.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return morphotypesProvider.onLoading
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
                  isLoading: morphotypesProvider.onLoading,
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

  Widget buildTrainingLayoutFreeVideo(VideosProvider videosProvider) {
    return SizedBox(
      width: 155,
      height: 207,
      child: ListView.builder(
        itemCount:
            videosProvider.isLoading ? 3 : videosProvider.freeVideoList.length,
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
                    pushScreenWithNavBar(
                      context,
                      ListVideosScreen(
                        title: videosProvider.freeVideoList[index].title,
                        addPrefix: false,
                        categoryType: CategoryType.free,
                        videoCategoryModel: videosProvider.freeVideoList[index],
                      ),
                    );
                  },
                  imageUrl: videosProvider.freeVideoList[index].imageUrl,
                  title: videosProvider.freeVideoList[index].title,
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

  Widget buildTrainingLayoutProVideo(VideosProvider videosProvider) {
    return SizedBox(
      width: 155,
      height: 207,
      child: Builder(builder: (context) {
        return ListView.builder(
          itemCount:
              videosProvider.isLoading ? 3 : videosProvider.proVideoList.length,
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
                      pushScreenWithNavBar(
                        context,
                        ListVideosScreen(
                          videoCategoryModel:
                              videosProvider.proVideoList[index],
                          title: videosProvider.proVideoList[index].title,
                          addPrefix: true,
                          categoryType: CategoryType.pro,
                        ),
                      );
                    },
                    imageUrl: videosProvider.proVideoList[index].imageUrl,
                    title: videosProvider.proVideoList[index].title,
                    showBadge: false,
                    index: index + 1,
                  );
          },
        );
      }),
    );
  }

  void showQuestionDialog(
      QuestionProvider userProvider, AppLocalizations word) {
    // SchedulerBinding.instance.addPostFrameCallback((_) {
    //   if (userProvider.questionModel != null &&
    //       !isQuestionOnScreen &&
    //       !userProvider.questionModel!.isAnsweredQuestion!) {
    //     isQuestionOnScreen = true;
    //     showDialog(
    //       context: context,
    //       barrierDismissible: false,
    //       builder: (context) => PopScope(
    //         canPop: false,
    //         child: QuestionScreen(
    //           questionModel: userProvider.questionModel!,
    //           onCallback: () async {
    //             await Provider.of<ProfilProvider>(context, listen: false)
    //                 .getProfil(context);
    //             successDialog(
    //               word.userCreatedSuccess,
    //               canPop: false,
    //               autoClosed: userProvider.welcomeVideoUrl.isEmpty,
    //               buttonText: word.iExplore,
    //               onCallback: (ctx) {
    //                 if (userProvider.welcomeVideoUrl.isNotEmpty) {
    //                   Navigator.of(ctx).pop();
    //                   welcomeVideoDialog(userProvider);
    //                 }
    //               },
    //             );
    //           },
    //         ),
    //       ),
    //     );
    //   }
    // });
  }

  void welcomeVideoDialog(QuestionProvider questionProvider) async {
    showDialog(
        context: context,
        builder: (_) {
          return WelcomeVideoScreen(
            videoID: questionProvider.welcomeVideoUrl,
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
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx) {
        return PopScope(
          canPop: canPop,
          child: MessageDialog(
            text: message,
            autoCloseOnPrimaryButtonClicked: autoClosed,
            primaryButtonText: buttonText ?? "OK",
            dialogType: DialogType.success,
            primaryButtonAction: () => onCallback!(ctx),
          ),
        );
      },
    );
  }

  void errorDialog(
    String message, {
    void Function()? onCallback,
    String? textButton,
  }) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(
          canPop: false,
          child: MessageDialog(
            text: message,
            primaryButtonText: textButton,
            secondaryButtonText: AppLocalizations.of(context)!.close,
            primaryButtonColor: ColorsPallete.blue80,
            dialogType: DialogType.error,
            primaryButtonAction: () {
              if (onCallback != null) {
                onCallback();
              }
            },
          ),
        );
      },
    );
  }
}
