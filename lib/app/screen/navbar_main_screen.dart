import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/screen/plan/plan_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/testing_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/training_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/profil_screen.dart';
import 'package:inside_golf_mobile/app/screen/video/video_home_screen.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widget/avatar/custom_circle_avatar.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class NavbarMainScreen extends StatefulWidget {
  const NavbarMainScreen({super.key});

  @override
  State<NavbarMainScreen> createState() => _NavbarMainScreenState();
}

class _NavbarMainScreenState extends State<NavbarMainScreen> {
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return PersistentTabView(
      tabs: [
        PersistentTabConfig(
          screen: const PlanHomeScreen(),
          item: ItemConfig(
            icon: Image.asset(AppIconAssets.calendarIcon),
            title: word.myPlan,
          ),
        ),
        PersistentTabConfig(
          screen: const TestingHomeScreen(),
          item: ItemConfig(
            icon: Image.asset(AppIconAssets.testingIcon),
            title: word.testing,
          ),
        ),
        PersistentTabConfig(
          screen: const TrainingHomeScreen(),
          item: ItemConfig(
            icon: Image.asset(AppIconAssets.trainingIcon),
            title: word.training,
          ),
        ),
        PersistentTabConfig(
          screen: const VideoHomeScreen(),
          item: ItemConfig(
            icon: Image.asset(AppIconAssets.videoIcon),
            title: word.video,
          ),
        ),
        PersistentTabConfig(
          screen: const ProfilScreen(),
          item: ItemConfig(
            icon: const CustomCircleAvatar(),
            title: word.profil,
          ),
        ),
      ],
      navBarBuilder: (navBarConfig) => Style1BottomNavBar(
        navBarConfig: navBarConfig,
      ),
    );
  }
}
