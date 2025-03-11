import 'dart:async';
import 'dart:ui';

import 'package:app_links/app_links.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:country_picker/country_picker.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_statusbarcolor_ns/flutter_statusbarcolor_ns.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/constants/tab_bar_constants.dart';
import 'package:inside_golf_mobile/app/features/auth/provider/auth_provider.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/audio_provider.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/features/subscription/provider/subscription_provider.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/physic_testing_provider.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_home_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/training_fault_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/morphotypes_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/speed_training_provider.dart';
import 'package:inside_golf_mobile/app/features/training/provider/videos_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/coach_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/profil_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/progression_provider.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/screen/splash_screen.dart';
import 'package:inside_golf_mobile/app/screen/training/program/program_details_screen.dart';
import 'package:inside_golf_mobile/app/screen/video/video_home_screen.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/services/notification/notification_service.dart';
import 'package:inside_golf_mobile/services/notification/notification_template.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/core/theme/text_app_theme.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:provider/provider.dart';
import 'package:inside_golf_mobile/services/firebase_service.dart';

import 'app/features/testing/provider/testing_provider.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  dotenv.load(fileName: ".env");
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  await init();

  Stripe.publishableKey = ConstantValue.stripePublishKey;
  await Stripe.instance.applySettings();

  await Firebase.initializeApp(
    options: FirebaseConfiguration.currentPlatform,
  );

  final FlutterLocalNotificationsPlugin notificationsPlugin = FlutterLocalNotificationsPlugin();
  final NotificationTemplate notificationTemplate = NotificationTemplate();
  final NotificationService notificationService = NotificationService();

  await notificationTemplate.initialize(notificationsPlugin);

  notificationService.checkNotificationPermissionService();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  FirebaseMessaging.onMessage.listen((message) {
    if (message.notification != null) {
      notificationTemplate.showSimpleNotification(
        id: 0, // int.parse(message.messageId!),
        title: message.notification!.title,
        body: message.notification!.body,
        flutterNotification: notificationsPlugin,
      );
    }
  });

  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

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
          create: (context) => ProgressionProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => HelperProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => AudioProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => AudioProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => ProgramProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => SpeedTrainingProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => MorphotypesProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => VideosProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => TrainingFaultProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => SubscriptionProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => CoachProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => PlanProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => TestingProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => TestingHomeProvider(),
        ),
        ChangeNotifierProvider(
          create: (context) => PhysicTestingProvider(),
        )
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
  String word = "";
  String defaultLocale = "";

  late StreamSubscription subscription;
  late StreamSubscription<RemoteMessage> messageSubscription;
  final _appLinks = AppLinks();
  late StreamSubscription<Uri> linkSubscription;

  var isDeviceConnected = false;
  bool isAlertSet = false;
  void changeStatusBarColor() {
    // FlutterStatusbarcolor.setStatusBarColor(Colors.transparent);
    FlutterStatusbarcolor.setNavigationBarColor(Colors.transparent);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitDown,
      DeviceOrientation.portraitUp,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge, overlays: [
      SystemUiOverlay.top,
    ]);
  }

  @override
  void initState() {
    super.initState();
    changeStatusBarColor();
    getConnectivity();
    listenDeepLink();
    handleMessage();
  }

  getConnectivity() {
    subscription = Connectivity().onConnectivityChanged.listen((ConnectivityResult result) async {
      isDeviceConnected = await InternetConnectionChecker().hasConnection;
      if (!isDeviceConnected && !isAlertSet) {
        setState(() => isAlertSet = true);
        isNotConnectedDialog();
      }
    });
  }

  void handleMessage() {
    messageSubscription = FirebaseMessaging.onMessageOpenedApp.listen((message) {
      Navigator.of(navigatorKey.currentContext!).push(
        MaterialPageRoute(
          builder: (_) => const VideoHomeScreen(),
        ),
      );
    });
  }

  void listenDeepLink() async {
    linkSubscription = _appLinks.uriLinkStream.listen((link) {
      SchedulerBinding.instance.addPostFrameCallback((_) async {
        Uri? deepLink = await _appLinks.getLatestLink();
        if ((deepLink != null) && (deepLink.path == "/share")) {
          Map<String, String> query = deepLink.queryParameters;
          // ignore: use_build_context_synchronously
          bool hasToken = await Provider.of<AuthProvider>(context, listen: false).hasToken();
          if (hasToken) {
            // ignore: use_build_context_synchronously
            HelperProvider helperProvider = Provider.of<HelperProvider>(context, listen: false);
            if (ConstantValue.currentTabIndex == ConstantValue.detailsScreenIndex) {
              Navigator.of(navigatorKey.currentContext!).push(
                MaterialPageRoute(
                  builder: (_) => ProgramDetailsScreen(
                    subProgramTitle: query["program_title"]!,
                    subProgramUuid: query["program_uuid"]!,
                  ),
                ),
              );
            } else {
              helperProvider.redirectionTo(
                ProgramDetailsScreen(
                  subProgramTitle: query["program_title"]!,
                  subProgramUuid: query["program_uuid"]!,
                ),
              );
              // ignore: use_build_context_synchronously
              helperProvider.persistentTabController!.jumpToTab(
                BottomTabbarConstants.training,
              );
            }
          }
        }
      });
    });
  }

  isNotConnectedDialog() {
    final context = navigatorKey.currentState!.overlay!.context;
    DialogUtils.showMessageDialog(
      context,
      text: AppLocalizations.of(context)!.noInternet,
      dialogType: DialogType.error,
      autoCloseOnPrimaryButtonClicked: true,
      primaryButtonAction: (ctx) async {
        setState(() => isAlertSet = false);
        isDeviceConnected = await InternetConnectionChecker().hasConnection;
        if (!isDeviceConnected) {
          isNotConnectedDialog();
          setState(() => isAlertSet = true);
        } else {
          setState(() => isAlertSet = false);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: const TextScaler.linear(.95),
      ),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          FocusScopeNode currentFocus = FocusScope.of(context);

          if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
            FocusManager.instance.primaryFocus!.unfocus();
          }
        },
        child: MaterialApp(
          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          theme: TextAppTheme.appTheme,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            CountryLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en'),
            Locale('fr'),
          ],
          home: const SplashScreen(),
        ),
      ),
    );
  }
}
