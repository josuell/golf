import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/models/testing/bunker_model.dart';
import 'package:inside_golf_mobile/app/models/testing/chipping_model.dart';
import 'package:inside_golf_mobile/app/models/testing/exercise_model.dart';
import 'package:inside_golf_mobile/app/models/testing/mise_en_jeu_model.dart';
import 'package:inside_golf_mobile/app/models/testing/option_model.dart';
import 'package:inside_golf_mobile/app/models/testing/swing_model.dart';
import 'package:inside_golf_mobile/app/models/testing/type_exercise_model.dart';
import 'package:inside_golf_mobile/app/models/testing/wedging_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/home/plan_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/home_test_practice.dart';
import 'package:inside_golf_mobile/app/screen/training/training_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/profil_tabs_screen.dart';
import 'package:inside_golf_mobile/app/screen/video/video_home_screen.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/network_circle_avatar.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../models/testing/course_type_model.dart';
import '../models/testing/putting_model.dart';
import '../models/testing/situation_model.dart';
import '../models/testing/type_question_model.dart';

class NavbarMainScreen extends StatefulWidget {
  final Widget? initialScreen;

  const NavbarMainScreen({
    super.key,
    this.initialScreen,
  });

  @override
  State<NavbarMainScreen> createState() => _NavbarMainScreenState();
}

class _NavbarMainScreenState extends State<NavbarMainScreen> {
  final navigatorKey = GlobalKey<NavigatorState>();
  int tabIndex = 2;
  late final PersistentTabController controller;
  bool onProfilError = false;

  @override
  void initState() {
    controller = PersistentTabController(initialIndex: tabIndex);
    HelperProvider provider = Provider.of<HelperProvider>(context, listen: false);

    provider.setPersistenNavbarConfig(
      controller: controller,
      key: navigatorKey,
    );

    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      fetchProfile();
    });
  }

  Future<void> fetchProfile() async {
    try {
      Provider.of<ProfilProvider>(context, listen: false).getProfil(context);
    } catch (e) {
      setState(() {
        onProfilError = true;
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;

    return Consumer2<ProfilProvider, HelperProvider>(builder: (context, profilProvider, helperProvider, _) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (onProfilError) {
          setState(() {
            onProfilError = false;
          });
          DialogUtils.showMessageDialog(
            context,
            text: word.errorOnLoadingProfile,
            dialogType: DialogType.error,
            primaryButtonAction: (ctx) {
              setState(() {
                onProfilError = false;
              });
              fetchProfile();
            },
          );
        }
      });
      return Scaffold(
        body: PopScope(
          canPop: true,
          onPopInvoked: (didPop) {},
          child: PersistentTabView(
            key: navigatorKey,
            navBarHeight: 70,
            controller: controller,
            hideNavigationBar: helperProvider.hideBottomNavbar,
            onTabChanged: (value) {
              setState(() {
                tabIndex = value;
                ConstantValue.currentTabIndex = tabIndex;
              });
            },
            tabs: [
              PersistentTabConfig(
                screen: const PlanHomeScreen(),
                item: ItemConfig(
                  icon: Image.asset(
                    AppIconAssets.calendarIcon,
                    color: tabIndex == 0 ? ColorsPallete.green60 : ColorsPallete.gray60,
                  ),
                  title: word.myPlan,
                  textStyle: textTheme.displayMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  activeForegroundColor: ColorsPallete.green60,
                  inactiveForegroundColor: ColorsPallete.gray60,
                ),
              ),
              PersistentTabConfig(
                // screen: const TestingHomeScreen(),
                screen: HomeTestPractice([
                  PuttingModel(
                      "Test putting",
                      TypeExerciseModel(
                          ExerciseModel(
                              "Connaissez vous votre niveau de jeu au Putting?",
                              [
                                TypeQuestionModel(1, '1. Choisir un test'),
                                TypeQuestionModel(1, '2. Réaliser et noter vos scores en quelques instant'),
                                TypeQuestionModel(1, '3. Profitez des corrections personnalisés'),
                                TypeQuestionModel(1, '4. Votre test sera visible sur l\'ecran d\'accueil practice '),
                              ],
                              false),
                          [
                            OptionModel("Distance", "url", situations: [
                              SituationModel("1M",
                                  situationType: ["plat", "pentes"],
                                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                  level: [
                                    LevelModel("0"),
                                    LevelModel("1"),
                                    LevelModel("2"),
                                  ]),
                              SituationModel("3M",
                                  situationType: ["plat", "pentes"],
                                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                  level: [
                                    LevelModel("0"),
                                    LevelModel("1"),
                                    LevelModel("2"),
                                  ]),
                              SituationModel("Pentes",
                                  situationType: ["pentes"],
                                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                  level: [
                                    LevelModel("0"),
                                    LevelModel("1"),
                                    LevelModel("2"),
                                    LevelModel("4"),
                                  ]),
                            ]),
                            OptionModel(
                              "Circuit 9T ou 18T sur un green",
                              "url",
                              situations: [
                                SituationModel("Circuit 9T",
                                    situationType: ["plat", "pentes"],
                                    distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                    level: [
                                      LevelModel("0"),
                                      LevelModel("1"),
                                      LevelModel("2"),
                                    ]),
                                SituationModel("Circuit 18T",
                                    situationType: ["plat", "pentes"],
                                    distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                    level: [
                                      LevelModel("0"),
                                      LevelModel("1"),
                                      LevelModel("2"),
                                    ]),
                              ],
                            ),
                            OptionModel("Stroke gained", "url"),
                          ])),
                  ChippingModel(
                      "Test chipping",
                      TypeExerciseModel(
                          ExerciseModel(
                              "Connaissez vous votre niveau de jeu au Chipping?",
                              [
                                TypeQuestionModel(1, '1. Choisir un test'),
                                TypeQuestionModel(1, '2. Réaliser et noter vos scores en quelques instants'),
                                TypeQuestionModel(1, '3. Votre niveau de jeu s’affichera pour ensuite être présent sur l’écran d’accueil.'),
                                TypeQuestionModel(1, '4. 2 moyens de vous tester : '),
                              ],
                              false),
                          [
                            OptionModel("Test chip roulé", "url", situations: [
                              SituationModel("10 M",
                                  situationType: ["rough", "fairway"],
                                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                  level: [
                                    LevelModel("0"),
                                    LevelModel("1"),
                                    LevelModel("2"),
                                  ]),
                              SituationModel("15 M",
                                  situationType: ["rough", "fairway"],
                                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                  level: [
                                    LevelModel("0"),
                                    LevelModel("1"),
                                    LevelModel("2"),
                                  ]),
                              SituationModel("30 M",
                                  situationType: ["rough", "fairway"],
                                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                  level: [
                                    LevelModel("0"),
                                    LevelModel("1"),
                                    LevelModel("2"),
                                  ]),
                            ]),
                            OptionModel("Test chip levé", "url", situations: [
                              SituationModel("10 M",
                                  situationType: ["rough", "fairway"],
                                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                  level: [
                                    LevelModel("0"),
                                    LevelModel("1"),
                                    LevelModel("2"),
                                  ]),
                              SituationModel("15 M",
                                  situationType: ["rough", "fairway"],
                                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                  level: [
                                    LevelModel("0"),
                                    LevelModel("1"),
                                    LevelModel("2"),
                                  ]),
                              SituationModel("30 M",
                                  situationType: ["rough", "fairway"],
                                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                  level: [
                                    LevelModel("0"),
                                    LevelModel("1"),
                                    LevelModel("2"),
                                  ]),
                            ]),
                            OptionModel("Test chip lobé", "url", situations: [
                              SituationModel("10 M",
                                  situationType: ["rough", "fairway"],
                                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                  level: [
                                    LevelModel("0"),
                                    LevelModel("1"),
                                    LevelModel("2"),
                                  ]),
                              SituationModel("15 M",
                                  situationType: ["rough", "fairway"],
                                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                  level: [
                                    LevelModel("0"),
                                    LevelModel("1"),
                                    LevelModel("2"),
                                  ]),
                              SituationModel("30 M",
                                  situationType: ["rough", "fairway"],
                                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                  level: [
                                    LevelModel("0"),
                                    LevelModel("1"),
                                    LevelModel("2"),
                                  ]),
                            ]),
                            OptionModel(
                              "Circuit 9 trous",
                              "url",
                              situations: [
                                SituationModel("Circuit 9T",
                                    situationType: ["rough", "fairway"],
                                    distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                    nbTour: 4,
                                    level: [
                                      LevelModel("0"),
                                      LevelModel("1"),
                                      LevelModel("2"),
                                    ]),
                              ],
                            ),
                          ]),
                      countTour: 4),
                  BunkerModel(
                    "Test bunker",
                    TypeExerciseModel(
                        ExerciseModel(
                            "Connaissez vous votre niveau de jeu au Bunker?",
                            [
                              TypeQuestionModel(1, '1. Choisir un test'),
                              TypeQuestionModel(1, '2. Réaliser et noter vos scores en quelques instants'),
                              TypeQuestionModel(1, '3. Votre niveau de jeu s’affichera pour ensuite être présent sur l’écran d’accueil.'),
                              TypeQuestionModel(1, '4. 2 moyens de vous tester : '),
                            ],
                            false),
                        [
                          OptionModel("Test bunker", "url", situations: [
                            SituationModel("10 M",
                                situationType: ["plat", "pente"],
                                distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                level: [
                                  LevelModel("0"),
                                  LevelModel("1"),
                                  LevelModel("2"),
                                ]),
                            SituationModel("15 M",
                                situationType: ["plat", "pente"],
                                distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                level: [
                                  LevelModel("0"),
                                  LevelModel("1"),
                                  LevelModel("2"),
                                ]),
                            SituationModel("30 M",
                                situationType: ["plat", "pente"],
                                distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                level: [
                                  LevelModel("0"),
                                  LevelModel("1"),
                                  LevelModel("2"),
                                ]),
                          ]),
                        ]),
                  ),
                  WedgingModel(
                    "Test wedging",
                    TypeExerciseModel(
                        ExerciseModel(
                            "Connaissez vous votre niveau de jeu au Wedging?",
                            [
                              TypeQuestionModel(1, '1. Choisir un test'),
                              TypeQuestionModel(1, '2. Réaliser et noter vos scores en quelques instants'),
                              TypeQuestionModel(1, '3. Votre niveau de jeu s’affichera pour ensuite être présent sur l’écran d’accueil.'),
                              TypeQuestionModel(1, '4. 2 moyens de vous tester : '),
                            ],
                            false),
                        [
                          OptionModel("Test de wedging entre 30m et 50 M", "url", situations: [
                            SituationModel("30 M",
                                situationType: ["rough", "fairway"],
                                distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                level: [
                                  LevelModel("0"),
                                  LevelModel("1"),
                                  LevelModel("2"),
                                ]),
                            SituationModel("40 M",
                                situationType: ["rough", "fairway"],
                                distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                level: [
                                  LevelModel("0"),
                                  LevelModel("1"),
                                  LevelModel("2"),
                                ]),
                            SituationModel("50 M",
                                situationType: ["rough", "fairway"],
                                distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                level: [
                                  LevelModel("0"),
                                  LevelModel("1"),
                                  LevelModel("2"),
                                ]),
                          ]),
                          OptionModel("Test de wedging variation distance", "url", situations: [
                            SituationModel("Test de 50m à 70M",
                                situationType: ["rough", "fairway"],
                                distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                level: [
                                  LevelModel("0"),
                                  LevelModel("1"),
                                  LevelModel("2"),
                                ]),
                            SituationModel("Test de 70 à 90M",
                                situationType: ["rough", "fairway"],
                                distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                level: [
                                  LevelModel("0"),
                                  LevelModel("1"),
                                  LevelModel("2"),
                                ]),
                            SituationModel("70 M",
                                situationType: ["rough", "fairway"],
                                distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                level: [
                                  LevelModel("0"),
                                  LevelModel("1"),
                                  LevelModel("2"),
                                ]),
                          ]),
                        ]),
                  ),
                  SwingModel(
                    "Test swing",
                    TypeExerciseModel(
                        ExerciseModel(
                            "Connaissez vous votre niveau de jeu au Swing fer?",
                            [
                              TypeQuestionModel(1, '1. Choisir un test'),
                              TypeQuestionModel(1, '2. Réaliser et noter vos scores en quelques instants'),
                              TypeQuestionModel(1, '3. Votre niveau de jeu s’affichera pour ensuite être présent sur l’écran d’accueil.'),
                            ],
                            false),
                        [
                          OptionModel("Test de variation de distance : 100m -200m", "url", situations: [
                            SituationModel("test 1",
                                situationType: ["rough", "fairway"],
                                distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                level: [
                                  LevelModel("0"),
                                  LevelModel("1"),
                                  LevelModel("2"),
                                ]),
                            SituationModel("test 2",
                                situationType: ["rough", "fairway"],
                                distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                level: [
                                  LevelModel("0"),
                                  LevelModel("1"),
                                  LevelModel("2"),
                                ]),
                            SituationModel("test 3",
                                situationType: ["rough", "fairway"],
                                distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                level: [
                                  LevelModel("0"),
                                  LevelModel("1"),
                                  LevelModel("2"),
                                ]),
                          ]),
                          OptionModel("Test en fixant une distance sur 10 balles", "url", situations: [
                            SituationModel("100 M",
                                situationType: ["rough", "fairway"],
                                distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                level: [
                                  LevelModel("0"),
                                  LevelModel("1"),
                                  LevelModel("2"),
                                ]),
                            SituationModel("105 M",
                                situationType: ["rough", "fairway"],
                                distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                level: [
                                  LevelModel("0"),
                                  LevelModel("1"),
                                  LevelModel("2"),
                                ]),
                            SituationModel("110 M",
                                situationType: ["rough", "fairway"],
                                distance: List<int>.generate(10, (index) => (index + 1) * 10),
                                level: [
                                  LevelModel("0"),
                                  LevelModel("1"),
                                  LevelModel("2"),
                                ]),
                          ]),
                        ]),
                  ),
                  MiseEnJeuModel(
                      "Test driving",
                      TypeExerciseModel(
                          ExerciseModel(
                              "Connaissez vous votre niveau de jeu au Putting?",
                              [
                                TypeQuestionModel(1, '1. Choisir un test'),
                                TypeQuestionModel(1, '2. Réaliser et noter vos scores en quelques instants'),
                                TypeQuestionModel(1, '3. Votre niveau de jeu s’affichera pour ensuite être présent sur l’écran d’accueil.'),
                                TypeQuestionModel(1, ' 2 moyens de vous tester :'),
                                TypeQuestionModel(4, '. Test de votre Hcp '),
                                TypeQuestionModel(4, '. Test stroke-gained ( voir la vidéo explications )'),
                              ],
                              true),
                          [
                            OptionModel("Démarrer le teste mise en jeu", "url", situations: [
                              SituationModel("test driver", level: [
                                LevelModel("0"),
                                LevelModel("1"),
                                LevelModel("2"),
                              ]),
                            ])
                          ])),
                ]),
                item: ItemConfig(
                  icon: Image.asset(
                    AppIconAssets.testingIcon,
                    color: tabIndex == 1 ? ColorsPallete.green60 : ColorsPallete.gray60,
                  ),
                  title: word.testing,
                  textStyle: textTheme.displayMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  activeForegroundColor: ColorsPallete.green60,
                  inactiveForegroundColor: ColorsPallete.gray60,
                ),
              ),
              PersistentTabConfig(
                screen: const TrainingHomeScreen(),
                item: ItemConfig(
                  icon: SvgPicture.asset(
                    AppIconAssets.trainingIcon,
                    color: tabIndex == 2 ? ColorsPallete.green60 : ColorsPallete.gray60,
                  ),
                  title: word.training,
                  textStyle: textTheme.displayMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  activeForegroundColor: ColorsPallete.green60,
                  inactiveForegroundColor: ColorsPallete.gray60,
                ),
              ),
              PersistentTabConfig(
                screen: const VideoHomeScreen(),
                item: ItemConfig(
                  icon: Image.asset(
                    AppIconAssets.videoIcon,
                    color: tabIndex == 3 ? ColorsPallete.green60 : ColorsPallete.gray60,
                  ),
                  title: word.video,
                  textStyle: textTheme.displayMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  activeForegroundColor: ColorsPallete.green60,
                  inactiveForegroundColor: ColorsPallete.gray60,
                ),
              ),
              PersistentTabConfig(
                screen: const ProfilTabsScreen(),
                item: ItemConfig(
                  icon: NetworkCircleAvatar(
                    imageUrl: profilProvider.profil.imageUrl,
                    isActivate: tabIndex == 4,
                  ),
                  title: word.profil,
                  textStyle: textTheme.displayMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  activeForegroundColor: ColorsPallete.green60,
                  inactiveForegroundColor: ColorsPallete.gray60,
                ),
              ),
            ],
            navBarBuilder: (navBarConfig) => Style1BottomNavBar(
              navBarConfig: navBarConfig,
            ),
          ),
        ),
      );
    });
  }
}
