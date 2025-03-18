import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/screen/plan/home/plan_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/testing_home_screen.dart';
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
        resizeToAvoidBottomInset: false,
        body: MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: const TextScaler.linear(.95),
          ),
          child: PopScope(
            canPop: true,
            onPopInvokedWithResult: (ctx,res) {},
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
                  screen:
                      const TestingHomeScreen(),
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
                      colorFilter: ColorFilter.mode(tabIndex == 2 ? ColorsPallete.green60 : ColorsPallete.gray60, BlendMode.srcIn),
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
        ),
      );
    });
  }
}
