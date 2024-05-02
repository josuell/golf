import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/training/widget/circle_card.dart';
import 'package:inside_golf_mobile/app/features/training/widget/free_card.dart';
import 'package:inside_golf_mobile/app/features/training/widget/layout.dart';
import 'package:inside_golf_mobile/app/features/training/widget/program_card.dart';
import 'package:inside_golf_mobile/app/features/training/widget/rectangle_card.dart';
import 'package:inside_golf_mobile/app/features/training/widget/top_ten_card.dart';
import 'package:inside_golf_mobile/app/features/user/provider/user_provider.dart';
import 'package:inside_golf_mobile/app/screen/training/programs_screen.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_screen.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/search_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class TrainingHomeScreen extends StatefulWidget {
  const TrainingHomeScreen({super.key});

  @override
  State<TrainingHomeScreen> createState() => _TrainingHomeScreenState();
}

class _TrainingHomeScreenState extends State<TrainingHomeScreen> {
  bool isQuestionOnScreen = false;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    List<Widget> carouseAllItems = [
      const ProgramCard(imagePath: 'assets/images/golf.png')
    ];
    List<Widget> carouseTopTenlItems = [
      const TopTenCard(
        imagePath: 'assets/images/swing.png',
        labelText: 'Chipping',
      )
    ];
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

    return Consumer<UserProvider>(builder: (context, userProvider, _) {
      showQuestionDialog(userProvider);
      return LoaderWrapper(
        isLoading: userProvider.isLoading,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: ColorsPallete.blue80,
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
                  Layout(
                    heigthCard: MediaQuery.of(context).size.height / 3.5,
                    title: 'Tous nos programme',
                    buttonText: 'VOIR',
                    onButtonPressed: () {
                      pushScreenWithNavBar(context, const ProgramsScreen());
                    },
                    cardContent: CarouselSlider(
                      items: carouseAllItems,
                      options: CarouselOptions(
                          height: 600,
                          enlargeCenterPage: true,
                          enableInfiniteScroll: true),
                    ),
                  ),
                  Layout(
                    isBackgroundDark: false,
                    title: 'Top 10',
                    buttonText: 'VOIR',
                    cardContent: CarouselSlider(
                      items: carouseTopTenlItems,
                      options: CarouselOptions(
                        height: 500,
                        enlargeCenterPage: true,
                        enableInfiniteScroll: true,
                      ),
                    ),
                  ),
                  Layout(
                    heigthCard: 120,
                    isBackgroundDark: false,
                    title: 'Speed training',
                    buttonText: 'VOIR',
                    cardContent: CarouselSlider(
                      items: carouselSpeedTrainingItems,
                      options: CarouselOptions(
                          height: 200,
                          enlargeCenterPage: true,
                          enableInfiniteScroll: true),
                    ),
                  ),
                  Layout(
                    heigthCard: 120,
                    isBackgroundDark: false,
                    title: 'Training fautes',
                    buttonText: 'VOIR',
                    cardContent: CarouselSlider(
                      items: carouselSpeedTrainingItems,
                      options: CarouselOptions(
                          height: 200,
                          enlargeCenterPage: true,
                          enableInfiniteScroll: true),
                    ),
                  ),
                  Layout(
                    heigthCard: 150,
                    title: 'Training fautes',
                    buttonText: 'VOIR',
                    cardContent: CarouselSlider(
                      items: carouselTrainingFautes,
                      options: CarouselOptions(
                          height: 600,
                          viewportFraction: 0.4,
                          enlargeCenterPage: true,
                          enableInfiniteScroll: true),
                    ),
                  ),
                  Layout(
                    isBackgroundDark: false,
                    title: 'Morphotypes',
                    buttonText: 'VOIR',
                    cardContent: CarouselSlider(
                      items: morphotypesTrainingItems,
                      options: CarouselOptions(
                          height: 500,
                          viewportFraction: 0.4,
                          enlargeCenterPage: true,
                          enableInfiniteScroll: true),
                    ),
                  ),
                  Layout(
                    title: 'Vidéos gratuites',
                    buttonText: 'VOIR',
                    cardContent: CarouselSlider(
                      items: carouselFreeItems,
                      options: CarouselOptions(
                          height: 500,
                          viewportFraction: 0.6,
                          enlargeCenterPage: true,
                          enableInfiniteScroll: true),
                    ),
                  ),
                  Layout(
                    isBackgroundDark: false,
                    title: 'Vidéo par pro',
                    buttonText: 'VOIR',
                    cardContent: CarouselSlider(
                      items: carouselProItems,
                      options: CarouselOptions(
                          height: 500,
                          viewportFraction: 0.5,
                          enlargeCenterPage: true,
                          enableInfiniteScroll: true),
                    ),
                  ),
                  Layout(
                    isBackgroundDark: false,
                    title: 'Morphotypes',
                    buttonText: 'VOIR',
                    cardContent: CarouselSlider(
                      items: morphotypesTrainingItems,
                      options: CarouselOptions(
                          height: 500,
                          enlargeCenterPage: true,
                          enableInfiniteScroll: true),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  void showQuestionDialog(UserProvider userProvider) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (userProvider.questionModel != null &&
          !isQuestionOnScreen &&
          !userProvider.questionModel!.isAnsweredQuestion!) {
        isQuestionOnScreen = true;
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => QuestionScreen(
            questionModel: userProvider.questionModel!,
          ),
        );
      }
    });
  }
}
