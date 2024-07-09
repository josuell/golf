import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/screen/onBoarding/on_boarding_screen.dart';
import 'package:inside_golf_mobile/app/screen/navbar_main_screen.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../features/auth/provider/auth_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool hasError = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await loadAsync();
    });
  }

  Future<void> loadAsync() async {
    HelperProvider utilsProvider =
        Provider.of<HelperProvider>(context, listen: false);

    AuthProvider authProvider =
        Provider.of<AuthProvider>(context, listen: false);
    bool hasToken = await authProvider.hasToken();

    bool permissionAccepted = await utilsProvider.permissionAccess();
    if (permissionAccepted) {
      try {
        await utilsProvider.onBoarding().then((value) {
          if (mounted) {
            if (!hasToken) {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                    builder: (context) => const OnBoardingScreen()),
                (Route<dynamic> route) => false,
              );
            } else {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const NavbarMainScreen()),
              );
            }
          }
        });
      } catch (e) {
        setState(() {
          hasError = true;
        });
        if (mounted) {
          setState(() {
            hasError = true;
          });
          // ScaffoldMessenger.of(context).showSnackBar(
          //   SnackBar(
          //     content: Text(AppLocalizations.of(context)!.unexpectedError),
          //     backgroundColor: ColorsPallete.red70,
          //   ),
          // );
          // if (!hasToken) {
          //   Navigator.pushAndRemoveUntil(
          //     context,
          //     MaterialPageRoute(builder: (context) => const OnBoardingScreen()),
          //     (Route<dynamic> route) => false,
          //   );
          // } else {
          //   Navigator.of(context).pushReplacement(
          //     MaterialPageRoute(builder: (_) => const NavbarMainScreen()),
          //   );
          // }
        }
        authProvider.deleteAuthToken();
        throw Exception(e);
      }
    } else {
      showDialog(
          context: context,
          builder: (_) {
            return MessageDialog(
              text: AppLocalizations.of(context)!.permissionsSettingsMessage,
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
    if (hasError) {
      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          hasError = false;
          isLoading = false;
        });
        showDialog(
            context: context,
            builder: (_) {
              return MessageDialog(
                text: AppLocalizations.of(context)!.unexpectedError,
                dialogType: DialogType.error,
                primaryButtonText: AppLocalizations.of(context)!.reload,
                primaryButtonColor: ColorsPallete.blue80,
                autoCloseOnPrimaryButtonClicked: false,
                primaryButtonAction: () {
                  setState(() {
                    isLoading = true;
                  });
                  loadAsync();
                  Navigator.of(context).pop();
                },
                secondaryButtonText: AppLocalizations.of(context)!.exit,
                secondaryButtonAction: () {
                  exit(0);
                },
              );
            });
      });
    }
    return Scaffold(
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Positioned(
              child: SizedBox(
                width: 147,
                height: 147,
                child: Image(
                  image: AssetImage(AppImageAssets.logo2),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Visibility(
              visible: isLoading,
              child: const Positioned(
                bottom: 100,
                child: Loader(
                  color: ColorsPallete.blue80,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
