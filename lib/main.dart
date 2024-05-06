import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_statusbarcolor_ns/flutter_statusbarcolor_ns.dart';
import 'package:inside_golf_mobile/app/features/auth/provider/auth_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/screen/splash_screen.dart';
import 'package:inside_golf_mobile/services/notification/notification_service.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/core/theme/text_app_theme.dart';
import 'package:provider/provider.dart';
import 'package:inside_golf_mobile/services/firebase_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseConfiguration.currentPlatform,
  );

  NotificationService notificationService = NotificationService();
  await notificationService.requestNotificationPermission();
  notificationService.firebaseMessageListener();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => AuthProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => QuestionProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => ProfilProvider(),
        ),
      ],
      child: const InsideGolfApp(),
    ),
  );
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
      theme: TextAppTheme.appTheme,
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
      home: const SplashScreen(),
    );
  }
}
