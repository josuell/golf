import 'dart:async';

import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/screen/navbar_main_screen.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

  }

  void navigateToHome() {
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => const NavbarMainScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    Timer(const Duration(seconds: 3), () {
      navigateToHome();
      // Navigator.of(context).pushReplacementNamed(MaterialPageRoute(builder: (_) => const NavbarMainScreen()));
    });
    return const SafeArea(
      child: Scaffold(
        extendBodyBehindAppBar: true,
        body: Center(
          child: Image(image: AssetImage('assets/images/logo2.png')),
        ),
      ),
    );
  }
}
