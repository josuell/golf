import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/features/utils/provider/utils_provider.dart';
import 'package:inside_golf_mobile/app/screen/onBoarding/on_boarding_screen.dart';
import 'package:inside_golf_mobile/app/screen/navbar_main_screen.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../features/auth/provider/auth_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await loadAsync();
    });
  }

  Future<void> loadAsync() async {
    UtilsProvider utilsProvider =
        Provider.of<UtilsProvider>(context, listen: false);

    bool permissionAccepted = await utilsProvider.permissionAccess();
    if (permissionAccepted) {
      bool operationSucceed = await utilsProvider.onBoarding();
      if (operationSucceed) {
        if (mounted) {
          AuthProvider authProvider =
              Provider.of<AuthProvider>(context, listen: false);
          var value = await authProvider.hasToken();
          if (!value) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const OnBoardingScreen()),
              (Route<dynamic> route) => false,
            );
          } else {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const NavbarMainScreen()),
            );
          }
        }
      }
    } else {
      showDialog(
          context: context,
          builder: (_) {
            return MessageDialog(
              text:
                  "Veuillez accepté les permissions necessaire pour continuer à utiliser l'application",
              primaryButtonAction: () {
                openAppSettings();
                loadAsync();
              },
            );
          });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              child: SizedBox(
                width: 147,
                height: 147,
                child: Image(
                  image: AssetImage(AppImageAssets.logo2),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const Positioned(
              bottom: 100,
              child: Loader(
                color: ColorsPallete.blue80,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
