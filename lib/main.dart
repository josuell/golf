import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_statusbarcolor_ns/flutter_statusbarcolor_ns.dart';
import 'package:inside_golf_mobile/app/features/auth/provider/auth_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/features/utils/provider/utils_provider.dart';
import 'package:inside_golf_mobile/app/screen/splash_screen.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/services/notification/notification_service.dart';
import 'package:inside_golf_mobile/services/notification/notification_template.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/core/theme/text_app_theme.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';
import 'package:inside_golf_mobile/services/firebase_service.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Firebase.initializeApp(
    options: FirebaseConfiguration.currentPlatform,
  );

  final FlutterLocalNotificationsPlugin notificationsPlugin =
      FlutterLocalNotificationsPlugin();
  final NotificationTemplate notificationTemplate = NotificationTemplate();
  final NotificationService notificationService = NotificationService();

  await notificationTemplate.initialize(notificationsPlugin);

  notificationService.checkNotificationPermissionService();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    if (message.notification != null) {
      notificationTemplate.showSimpleNotification(
        id: 0, // int.parse(message.messageId!),
        title: message.notification!.title,
        body: message.notification!.body,
        flutterNotification: notificationsPlugin,
      );
    }
  });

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
        ChangeNotifierProvider(
          create: (context) => UtilsProvider(),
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
  final navigatorKey = GlobalKey<NavigatorState>();
  String word = "";
  String defaultLocale = "";

  late StreamSubscription subscription;

  var isDeviceConnected = false;
  bool isAlertSet = false;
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
    SchedulerBinding.instance.addPostFrameCallback((_) {
      getConnectivity();
    });
  }

  getConnectivity() {
    subscription = Connectivity()
        .onConnectivityChanged
        .listen((ConnectivityResult result) async {
      isDeviceConnected = await InternetConnectionChecker().hasConnection;
      if (!isDeviceConnected && !isAlertSet) {
        setState(() => isAlertSet = true);
        isNotConnectedDialog();
      }
    });
  }

  isNotConnectedDialog() {
    final context = navigatorKey.currentState!.overlay!.context;
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (ctx) => MessageDialog(
        text: AppLocalizations.of(context)!.connect,
        dialogType: DialogType.error,
        primaryButtonAction: () async {
          setState(() => isAlertSet = false);
          isDeviceConnected = await InternetConnectionChecker().hasConnection;
          if (!isDeviceConnected) {
            Future.delayed(const Duration(milliseconds: 600), () {
              isNotConnectedDialog();
              setState(() => isAlertSet = true);
            });
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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
