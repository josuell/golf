import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/training/widget/circle_card.dart';
import 'package:inside_golf_mobile/app/features/training/widget/free_card.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/screen/training/morphotypes/morphotypes_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/program/programs_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/speed_training/speed_trainings_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/training_layout.dart';
import 'package:inside_golf_mobile/app/screen/user/question/welcome_video_screen.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/program_gallery.dart';
import 'package:inside_golf_mobile/app/features/training/widget/rectangle_card.dart';
import 'package:inside_golf_mobile/app/features/training/widget/top_ten_card.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_screen.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/small_gallery.dart';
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

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      QuestionProvider questionProvider =
          Provider.of<QuestionProvider>(context, listen: false);
      questionProvider.getQuestion();
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    List<Widget> carouselSpeedTrainingItems = [
      const RectangleCard(imagePath: 'assets/images/ball.png')
    ];
    List<Widget> carouselTrainingFautes = [
      const CircleCard(
        imagePath: 'assets/images/shilouette.svg',
        labelText: 'Posture en C',
      ),
      const CircleCard(
        imagePath: 'assets/images/shilouette.svg',
        labelText: 'Chicken-wings',
      ),
      const CircleCard(
        imagePath: 'assets/images/shilouette.svg',
        labelText: 'Sway',
      )
    ];
    List<Widget> morphotypesTrainingItems = [
      const TopTenCard(
        imagePath: 'assets/images/morpho.png',
        labelText: 'Dame',
      ),
      const TopTenCard(
        imagePath: 'assets/images/morpho2.png',
        labelText: 'Homme',
      ),
    ];
    List<Widget> carouselFreeItems = [
      const FreeCard(
        imagePath: 'assets/images/free.png',
        labelText: 'Slice',
      )
    ];
    List<Widget> carouselProItems = [
      const TopTenCard(
        imagePath: 'assets/images/pro.png',
        labelText: 'Kelly',
      )
    ];

    return Consumer<QuestionProvider>(builder: (context, questionProvider, _) {
      if (questionProvider.onFetchQuestionError) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          questionProvider.resetErrorState();
          errorDialog(
            word.unexpectedError,
            onCallback: () {
              questionProvider.resetErrorState();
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
              padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom),
              child: Column(
                children: [
                  TrainingLayout(
                    heigthCard: MediaQuery.of(context).size.height / 3.5,
                    title: word.allProgram,
                    onButtonPressed: () {
                      pushScreenWithNavBar(context, const ProgramsScreen());
                    },
                    cardContent: SizedBox(
                      width: 310,
                      height: 252,
                      child: ListView.builder(
                        itemCount: 3,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return ProgramGallery(
                            imageUrl:
                                "https://img.freepik.com/photos-gratuite/gros-plan-joueur-golf_23-2150947215.jpg?t=st=1716817090~exp=1716820690~hmac=d0c9a893507a26fb2e0e7816a799d0ff95734e79197eb8018de660ae1c8e891e&w=360",
                            title: 'Objectif 90',
                            isLocked: true,
                            showInfo: allProgramIndexSelected == index,
                            infoList: const ["Info 1", "Info 2", "Info 3"],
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
                    title: word.top(10),
                    isBackgroundDark: false,
                    onButtonPressed: () {},
                    cardContent: SizedBox(
                      width: 310,
                      height: 252,
                      child: ListView.builder(
                        itemCount: 3,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          return SmallGallery(
                            imageUrl:
                                'https://img.freepik.com/photos-gratuite/gros-plan-joueur-golf_23-2150947215.jpg?t=st=1716817090~exp=1716820690~hmac=d0c9a893507a26fb2e0e7816a799d0ff95734e79197eb8018de660ae1c8e891e&w=360',
                            title: 'Chipping',
                            showBadge: true,
                            index: index + 1,
                          );
                        },
                      ),
                    ),
                  ),
                  TrainingLayout(
                    heigthCard: 120,
                    isBackgroundDark: false,
                    title: 'Speed training',
                    onButtonPressed: () {
                      pushScreenWithNavBar(
                          context, const SpeedTrainingsScreen());
                    },
                    cardContent: CarouselSlider(
                      items: carouselSpeedTrainingItems,
                      options: CarouselOptions(
                        height: 200,
                        enlargeCenterPage: true,
                        enableInfiniteScroll: false,
                      ),
                    ),
                  ),
                  TrainingLayout(
                    heigthCard: 120,
                    isBackgroundDark: false,
                    title: 'Training fautes',
                    cardContent: CarouselSlider(
                      items: carouselSpeedTrainingItems,
                      options: CarouselOptions(
                        height: 200,
                        enlargeCenterPage: true,
                        enableInfiniteScroll: false,
                      ),
                    ),
                  ),
                  TrainingLayout(
                    heigthCard: 150,
                    title: 'Training fautes',
                    cardContent: CarouselSlider(
                      items: carouselTrainingFautes,
                      options: CarouselOptions(
                        height: 600,
                        viewportFraction: 0.4,
                        enlargeCenterPage: true,
                        enableInfiniteScroll: false,
                      ),
                    ),
                  ),
                  TrainingLayout(
                    isBackgroundDark: false,
                    onButtonPressed: () => pushScreenWithNavBar(
                        context, const MorphotypesScreen()),
                    title: 'Morphotypes',
                    cardContent: CarouselSlider(
                      items: morphotypesTrainingItems,
                      options: CarouselOptions(
                        height: 500,
                        viewportFraction: 0.4,
                        enlargeCenterPage: true,
                        enableInfiniteScroll: false,
                      ),
                    ),
                  ),
                  TrainingLayout(
                    title: 'Vidéos gratuites',
                    cardContent: CarouselSlider(
                      items: carouselFreeItems,
                      options: CarouselOptions(
                        height: 500,
                        viewportFraction: 0.6,
                        enlargeCenterPage: true,
                        enableInfiniteScroll: false,
                      ),
                    ),
                  ),
                  TrainingLayout(
                    isBackgroundDark: false,
                    title: 'Vidéo par pro',
                    cardContent: CarouselSlider(
                      items: carouselProItems,
                      options: CarouselOptions(
                        height: 500,
                        viewportFraction: 0.5,
                        enlargeCenterPage: true,
                        enableInfiniteScroll: false,
                      ),
                    ),
                  ),
                  TrainingLayout(
                    isBackgroundDark: false,
                    title: 'Morphotypes',
                    cardContent: CarouselSlider(
                      items: morphotypesTrainingItems,
                      options: CarouselOptions(
                        height: 500,
                        enlargeCenterPage: true,
                        enableInfiniteScroll: false,
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 100,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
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

  void errorDialog(String message, {void Function()? onCallback}) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(
          canPop: false,
          child: MessageDialog(
            text: message,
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
