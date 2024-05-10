import 'dart:async';

import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/features/utils/provider/utils_provider.dart';
import 'package:inside_golf_mobile/app/screen/onBoarding/on_boarding_screen.dart';
import 'package:inside_golf_mobile/app/screen/navbar_main_screen.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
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
    loadAsync();
  }

  Future<void> loadAsync() async {
    UtilsProvider utilsProvider =
        Provider.of<UtilsProvider>(context, listen: false);

    try {
      await utilsProvider.onBoarding();
      // ignore: empty_catches
    } catch (error) {}
    if (mounted) {
      AuthProvider authProvider =
          Provider.of<AuthProvider>(context, listen: false);
      var value = await authProvider.hasToken();
      if (!value) {
        Timer(const Duration(seconds: 3), () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const OnBoardingScreen()),
            (Route<dynamic> route) => false,
          );
        });
      } else {
        Timer(const Duration(seconds: 3), () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const NavbarMainScreen()),
          );
        });
      }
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
