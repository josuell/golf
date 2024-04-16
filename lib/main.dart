import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_statusbarcolor_ns/flutter_statusbarcolor_ns.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/screen/navbar_main_screen.dart';
import 'package:inside_golf_mobile/app/screen/user/auth/login_screen.dart';
import 'package:inside_golf_mobile/app/screen/user/on_boarding/on_boarding_screen.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(const InsideGolfApp());
}

class InsideGolfApp extends StatefulWidget {
  const InsideGolfApp({super.key});

  @override
  State<InsideGolfApp> createState() => _InsideGolfAppState();
}

class _InsideGolfAppState extends State<InsideGolfApp> {
  void changeStatusBarColor() {
    // FlutterStatusbarcolor.setStatusBarColor(Colors.transparent);
    FlutterStatusbarcolor.setNavigationBarColor(Colors.transparent);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge, overlays: [
      SystemUiOverlay.top,
    ]);
  }

  @override
  void initState() {
    super.initState();
    changeStatusBarColor();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.blue80,
            surfaceTint: Colors.white,
          ),
          useMaterial3: true,
          fontFamily: "RedHatDisplay",
          textTheme: const TextTheme(
            titleLarge: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                height: 1),
            titleMedium: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                height: 1),
            titleSmall: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                height: 1),
            displayLarge: TextStyle(
              fontSize: 16,
              color: Colors.black,
            ),
            displayMedium: TextStyle(
              fontSize: 14,
              color: Colors.black,
            ),
            displaySmall: TextStyle(
              fontSize: 12.8,
              color: Colors.black,
            ),
          ),
        ),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'),
          Locale('fr'),
        ],
        // home: const NavbarMainScreen(),
        home: const OnBoardingScreen());
  }
}
