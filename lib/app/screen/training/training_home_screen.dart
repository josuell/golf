import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/training/provider/morphotype_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/speed_training_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/screen/training/program/programs_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/program/sub_program_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/speed_training/speed_trainings_screen.dart';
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
import 'package:inside_golf_mobile/app/widgets/text_field/search_text_field.dart';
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
      MorphotypeProvider morphotypeProvider =
          Provider.of<MorphotypeProvider>(context, listen: false);
      buildTrainingLayout(
        programProvider,
        speedTrainingProvider,
        morphotypeProvider,
      );
      Future.wait([
        programProvider.getAllPrograms(),
        speedTrainingProvider.getSpeedTrainings(),
        morphotypeProvider.getAllMorphotypeCategories()
      ]);
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer4<QuestionProvider, ProgramProvider, SpeedTrainingProvider,
            MorphotypeProvider>(
        builder: (context, questionProvider, programProvider,
            speedTrainingProvider, morphotypeProvider, _) {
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
        showQuestionDialog(questionProvider, word);
      }
      return LoaderWrapper(
        isLoading: questionProvider.isLoading,
        child: Scaffold(
          backgroundColor: ColorsPallete.blue80,
          appBar: AppBar(
            backgroundColor: ColorsPallete.blue80,
            scrolledUnderElevation: 0,
            title: const PreferredSize(
              preferredSize: Size.fromHeight(56.0),
              child: SearchTextField(
                hintText: 'Trouve ton programme / ta séance',
              ),
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(
                padding: const EdgeInsets.only(
                  bottom: 100,
                ),
                child: ListView.builder(
                  itemCount: trainingLayout.length,
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return TrainingLayout(
                      title: trainingLayout[index].title,
                      heigthCard: trainingLayout[index].heigthCard,
                      onButtonPressed: trainingLayout[index].onButtonPressed,
                      cardContent: trainingLayout[index].cardContent,
                      isBackgroundDark: index.isEven,
                    );
                  },
                )),
          ),
        ),
      );
    });
  }

  void buildTrainingLayout(
    ProgramProvider programProvider,
    SpeedTrainingProvider speedTrainingProvider,
    MorphotypeProvider morphotypeProvider,
  ) {
    trainingLayout = [
      TrainingLayout(
        heigthCard: MediaQuery.of(context).size.height / 3.5,
        title: AppLocalizations.of(context)!.allProgram,
        onButtonPressed: () {
          pushScreenWithNavBar(context, const ProgramsScreen());
        },
        cardContent: SizedBox(
          width: 310,
          height: 252,
          child: ListView.builder(
            itemCount: programProvider.isOnLoading
                ? 2
                : programProvider.programs.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return programProvider.isOnLoading
                  ? BigGallery(
                      imageUrl: programProvider.defaultProgram.imageUrl,
                      title: programProvider.defaultProgram.name,
                      isLoading: true,
                    )
                  : BigGallery(
                      imageUrl: programProvider.programs[index].imageUrl,
                      title: programProvider.programs[index].name,
                      isLocked: true,
                      isLoading: false,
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
        ),
      ),
      TrainingLayout(
        heigthCard: MediaQuery.of(context).size.height / 3.5,
        title: AppLocalizations.of(context)!.top(10),
        isBackgroundDark: false,
        onButtonPressed: () {},
        cardContent: SizedBox(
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
                isLoading: programProvider.isOnLoading,
                showBadge: false,
                index: index + 1,
              );
            },
          ),
        ),
      ),
      TrainingLayout(
        heigthCard: MediaQuery.of(context).size.height / 3.5,
        title: AppLocalizations.of(context)!.speedTraining,
        isBackgroundDark: false,
        onButtonPressed: () {
          pushScreenWithNavBar(
            context,
            const SpeedTrainingsScreen(),
          );
        },
        cardContent: SizedBox(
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
                      title:
                          speedTrainingProvider.defaultSpeedTrainings.imageUrl,
                      isLoading: true,
                    )
                  : MidGallery(
                      imageUrl:
                          speedTrainingProvider.speedTrainings[index].imageUrl,
                      title: speedTrainingProvider.speedTrainings[index].title,
                    );
            },
          ),
        ),
      ),
      TrainingLayout(
        heigthCard: MediaQuery.of(context).size.height / 3.5,
        title: AppLocalizations.of(context)!.trainingFault,
        isBackgroundDark: true,
        onButtonPressed: () {},
        cardContent: SizedBox(
          width: 114,
          height: 141,
          child: ListView.builder(
            itemCount: 3,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return const TrainingFautesGallery(
                imageUrl: 'https://www.svgrepo.com/show/19461/url-link.svg',
                labelText: "Pas d'angles",
                isDarker: true,
              );
            },
          ),
        ),
      ),
      TrainingLayout(
        heigthCard: MediaQuery.of(context).size.height / 3.5,
        title: AppLocalizations.of(context)!.morphotypes,
        isBackgroundDark: false,
        onButtonPressed: () {},
        cardContent: SizedBox(
          width: 155,
          height: 207,
          child: ListView.builder(
            itemCount: morphotypeProvider.isLoading
                ? 3
                : morphotypeProvider.morphotypeCategories.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return morphotypeProvider.isLoading
                  ? SmallGallery(
                      imageUrl:
                          morphotypeProvider.defaultMorphotypeCategory.imageUrl,
                      title: morphotypeProvider.defaultMorphotypeCategory.title,
                      showBadge: false,
                      isLoading: true,
                      index: 1,
                    )
                  : SmallGallery(
                      imageUrl: morphotypeProvider
                          .morphotypeCategories[index].imageUrl,
                      title:
                          morphotypeProvider.morphotypeCategories[index].title,
                      showBadge: false,
                      isLoading: morphotypeProvider.isLoading,
                      index: index + 1,
                    );
            },
          ),
        ),
      ),
      TrainingLayout(
        heigthCard: MediaQuery.of(context).size.height / 3.5,
        title: AppLocalizations.of(context)!.freeVideo,
        isBackgroundDark: true,
        onButtonPressed: () {},
        cardContent: SizedBox(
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
                showBadge: true,
                isLoading: programProvider.isOnLoading,
                index: index + 1,
              );
            },
          ),
        ),
      ),
      TrainingLayout(
        heigthCard: MediaQuery.of(context).size.height / 3.5,
        title: AppLocalizations.of(context)!.videoPerPro,
        isBackgroundDark: false,
        onButtonPressed: () {},
        cardContent: SizedBox(
          width: 155,
          height: 207,
          child: ListView.builder(
            itemCount: 3,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return SmallGallery(
                imageUrl:
                    'https://img.freepik.com/photos-gratuite/gros-plan-joueur-golf_23-2150947215.jpg?t=st=1716817090~exp=1716820690~hmac=d0c9a893507a26fb2e0e7816a799d0ff95734e79197eb8018de660ae1c8e891e&w=360',
                title: 'Kelly',
                showBadge: false,
                isLoading: programProvider.isOnLoading,
                index: index + 1,
              );
            },
          ),
        ),
      ),
    ];
  }

  void showQuestionDialog(
      QuestionProvider userProvider, AppLocalizations word) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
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
                      Navigator.of(ctx).pop();
                      welcomeVideoDialog(userProvider);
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
