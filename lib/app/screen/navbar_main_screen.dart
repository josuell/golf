import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/screen/plan/plan_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/testing_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/training_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/profil_screen.dart';
import 'package:inside_golf_mobile/app/screen/video/video_home_screen.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widget/avatar/custom_circle_avatar.dart';
import 'package:inside_golf_mobile/core/theme/app_pallete.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class NavbarMainScreen extends StatefulWidget {
  const NavbarMainScreen({super.key});

  @override
  State<NavbarMainScreen> createState() => _NavbarMainScreenState();
}

class _NavbarMainScreenState extends State<NavbarMainScreen> {
  int tabIndex = 2;
  PersistentTabController? controller;

  @override
  void initState() {
    controller = PersistentTabController(initialIndex: tabIndex);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return PersistentTabView(
      navBarHeight: 70,
      controller: controller,
      onTabChanged: (value) {
        setState(() {
          tabIndex = value;
        });
      },
      tabs: [
        PersistentTabConfig(
          screen: const PlanHomeScreen(),
          item: ItemConfig(
            icon: Image.asset(
              AppIconAssets.calendarIcon,
              color: tabIndex == 0 ? AppPallete.green60 : AppPallete.grey60,
            ),
            title: word.myPlan,
            textStyle: textTheme.displayMedium!.copyWith(
              fontWeight: FontWeight.bold,
            ),
            activeForegroundColor: AppPallete.green60,
            inactiveForegroundColor: AppPallete.grey60,
          ),
        ),
        PersistentTabConfig(
          screen: const TestingHomeScreen(),
          item: ItemConfig(
            icon: Image.asset(
              AppIconAssets.testingIcon,
              color: tabIndex == 1 ? AppPallete.green60 : AppPallete.grey60,
            ),
            title: word.testing,
            textStyle: textTheme.displayMedium!.copyWith(
              fontWeight: FontWeight.bold,
            ),
            activeForegroundColor: AppPallete.green60,
            inactiveForegroundColor: AppPallete.grey60,
          ),
        ),
        PersistentTabConfig(
          screen: const TrainingHomeScreen(),
          item: ItemConfig(
            icon: Image.asset(
              AppIconAssets.trainingIcon,
              color: tabIndex == 2 ? AppPallete.green60 : AppPallete.grey60,
            ),
            title: word.training,
            textStyle: textTheme.displayMedium!.copyWith(
              fontWeight: FontWeight.bold,
            ),
            activeForegroundColor: AppPallete.green60,
            inactiveForegroundColor: AppPallete.grey60,
          ),
        ),
        PersistentTabConfig(
          screen: const VideoHomeScreen(),
          item: ItemConfig(
            icon: Image.asset(
              AppIconAssets.videoIcon,
              color: tabIndex == 3 ? AppPallete.green60 : AppPallete.grey60,
            ),
            title: word.video,
            textStyle: textTheme.displayMedium!.copyWith(
              fontWeight: FontWeight.bold,
            ),
            activeForegroundColor: AppPallete.green60,
            inactiveForegroundColor: AppPallete.grey60,
          ),
        ),
        PersistentTabConfig(
          screen: const ProfilScreen(),
          item: ItemConfig(
            icon: CustomCircleAvatar(
              imageUrl: AppImageAssets.background,
              isActivate: tabIndex == 4,
            ),
            title: word.profil,
            textStyle: textTheme.displayMedium!.copyWith(
              fontWeight: FontWeight.bold,
            ),
            activeForegroundColor: AppPallete.green60,
            inactiveForegroundColor: AppPallete.grey60,
          ),
        ),
      ],
      navBarBuilder: (navBarConfig) => Style1BottomNavBar(
        navBarConfig: navBarConfig,
      ),
    );
  }
}
