import 'dart:async';
import 'dart:io';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/utils/provider/utils_provider.dart';
import 'package:inside_golf_mobile/app/screen/navbar_main_screen.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/screen/auth/login_screen.dart';
import 'package:inside_golf_mobile/app/screen/auth/reset_password_screen.dart';
import 'package:inside_golf_mobile/app/screen/auth/signup_screen.dart';

import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../features/auth/provider/auth_provider.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen>
    with TickerProviderStateMixin {
  int instructionIndex = 0;
  final _appLinks = AppLinks();
  late StreamSubscription<Uri> linkSubscription;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    listenDeepLink();
  }

  void listenDeepLink() async {
    linkSubscription = _appLinks.uriLinkStream.listen((link) {
      SchedulerBinding.instance.addPostFrameCallback((_) async {
        Uri? deepLink = await _appLinks.getLatestAppLink();
        if ((deepLink != null) && (deepLink.path == "/reset")) {
          String token = getResetPasswordToken(deepLink);
          resetModalBottomSheet(token: token, isEmailScreen: false);
        }
      });
    });
  }

  String getResetPasswordToken(Uri uri) {
    String token = uri.queryParameters["access_token"]!;
    return token;
  }

  @override
  void dispose() {
    linkSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    var utilsProvider = Provider.of<UtilsProvider>(context, listen: false);
    return Consumer<AuthProvider>(builder: (context, authProvider, _) {
      return Scaffold(
        body: LoaderWrapper(
          isLoading: isLoading,
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: utilsProvider
                          .onBoardingParameter.localBackgroundImagePath!.isEmpty
                      ? Image.asset(
                          AppImageAssets.backgroundGif,
                          fit: BoxFit.cover,
                        )
                      : Image.file(
                          File(utilsProvider
                              .onBoardingParameter.localBackgroundImagePath!),
                          errorBuilder: (context, error, stackTrace) =>
                              Image.asset(
                            AppImageAssets.backgroundGif,
                            fit: BoxFit.cover,
                          ),
                          fit: BoxFit.cover,
                        ),
                ),
                Positioned.fill(
                  child: Container(
                    color: Colors.black.withOpacity(0.5),
                  ),
                ),
                SafeArea(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 40,
                            ),
                            child: utilsProvider.onBoardingParameter
                                    .localLogoImagePath!.isEmpty
                                ? Image.asset(
                                    AppImageAssets.logo,
                                    fit: BoxFit.cover,
                                  )
                                : Image.file(
                                    File(utilsProvider.onBoardingParameter
                                        .localLogoImagePath!),
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            Image.asset(
                                      AppImageAssets.logo,
                                      fit: BoxFit.cover,
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(7),
                            child: Column(
                              children: [
                                Text(
                                  utilsProvider.onBoardingParameter.title ??
                                      word.onBoardingMotivation,
                                  textAlign: TextAlign.center,
                                  style: textTheme.titleLarge!.copyWith(
                                    color: Colors.white,
                                    fontSize: 30,
                                  ),
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                SizedBox(
                                  height: 50,
                                  child: PageView(
                                      onPageChanged: (value) {
                                        setState(() {
                                          instructionIndex = value;
                                        });
                                      },
                                      children: utilsProvider
                                              .onBoardingParameter
                                              .description
                                              .isNotEmpty
                                          ? List.generate(
                                              utilsProvider.onBoardingParameter
                                                  .description.length, (index) {
                                              return Center(
                                                child: Text(
                                                  utilsProvider
                                                      .onBoardingParameter
                                                      .description[index],
                                                  textAlign: TextAlign.center,
                                                  style: textTheme
                                                      .displayMedium!
                                                      .copyWith(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              );
                                            })
                                          : [
                                              Center(
                                                child: Text(
                                                  word.onBoardingInformation,
                                                  textAlign: TextAlign.center,
                                                  style: textTheme
                                                      .displayMedium!
                                                      .copyWith(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                              Center(
                                                child: Text(
                                                  word.onBoardingInformation,
                                                  textAlign: TextAlign.center,
                                                  style: textTheme
                                                      .displayMedium!
                                                      .copyWith(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                              Center(
                                                child: Text(
                                                  word.onBoardingInformation,
                                                  textAlign: TextAlign.center,
                                                  style: textTheme
                                                      .displayMedium!
                                                      .copyWith(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ]),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          AnimatedSmoothIndicator(
                            activeIndex: instructionIndex,
                            count: utilsProvider
                                    .onBoardingParameter.description.isNotEmpty
                                ? utilsProvider
                                    .onBoardingParameter.description.length
                                : 3,
                            effect: const ExpandingDotsEffect(
                              expansionFactor: 3,
                              dotHeight: 10,
                              dotWidth: 10,
                              dotColor: Colors.white,
                              activeDotColor: ColorsPallete.green60,
                            ),
                          ),
                          const SizedBox(
                            height: 28,
                          ),
                          CustomTextButton(
                            text: word.wantConnect,
                            onPressed: () {
                              loginModalBottomSheet(authProvider);
                            },
                          ),
                          const SizedBox(
                            height: 28,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 1,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(
                                width: 16,
                              ),
                              Text(
                                word.or,
                                style: textTheme.displayLarge!.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                              const SizedBox(
                                width: 16,
                              ),
                              Expanded(
                                child: Container(
                                  height: 1,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 28,
                          ),
                          CustomTextButton(
                            text: word.createAccount,
                            backgroundColor: ColorsPallete.grey,
                            foregroundColor: ColorsPallete.blue80,
                            onPressed: () {
                              signupModalBottomSheet();
                            },
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          IconTextButton(
                            text: word.signInWithFacebook,
                            backgroundColor: ColorsPallete.blueFacebook,
                            icon: Image.asset(
                              AppImageAssets.facebook,
                            ),
                            onPressed: () {},
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          IconTextButton(
                            text: word.signInWithGoogle,
                            backgroundColor: Colors.white,
                            foregroundColor: ColorsPallete.grey80,
                            icon: Image.asset(
                              AppImageAssets.google,
                            ),
                            onPressed: () async {
                              try {
                                setState(() {
                                  isLoading = true;
                                });
                                await authProvider.signingWithGoogle(context);
                                // ignore: use_build_context_synchronously
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (_) => const NavbarMainScreen(),
                                  ),
                                );
                              } catch (e) {
                                setState(() {
                                  isLoading = false;
                                });
                                if (!e.toString().contains("Dissmiss")) {
                                  errorDialog(authProvider.errorMessage);
                                }
                              }
                            },
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Visibility(
                            visible: Platform.isIOS,
                            child: IconTextButton(
                              text: word.signInWithApple,
                              backgroundColor: Colors.black,
                              icon: Image.asset(
                                AppImageAssets.apple,
                              ),
                              onPressed: () async {
                                try {
                                  setState(() {
                                    isLoading = true;
                                  });
                                  await authProvider.sigingWithApple(context);
                                  // ignore: use_build_context_synchronously
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(
                                      builder: (_) => const NavbarMainScreen(),
                                    ),
                                  );
                                } catch (e) {
                                  setState(() {
                                    isLoading = false;
                                  });
                                  if (!e.toString().contains("canceled")) {
                                    errorDialog(authProvider.errorMessage);
                                  }
                                }
                              },
                            ),
                          ),
                          const SizedBox(
                            height: 28,
                          ),
                          GestureDetector(
                            onTap: () {
                              resetModalBottomSheet();
                            },
                            child: Text(
                              word.forgotPassword,
                              style: textTheme.displayLarge!.copyWith(
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                                decorationColor: Colors.white,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  loginModalBottomSheet(AuthProvider authProvider) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: (context),
      isDismissible: false,
      enableDrag: authProvider.isLoading ? false : true,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (_) {
        return LoginScreen(
          onResetPassword: () {
            resetModalBottomSheet();
          },
        );
      },
    );
  }

  signupModalBottomSheet() {
    showModalBottomSheet(
        isScrollControlled: true,
        context: (context),
        isDismissible: false,
        clipBehavior: Clip.antiAlias,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        builder: (_) {
          return const SignupScreen();
        });
  }

  resetModalBottomSheet({String? token, bool? isEmailScreen = true}) {
    showModalBottomSheet(
        isScrollControlled: true,
        context: (context),
        clipBehavior: Clip.antiAlias,
        isDismissible: false,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        builder: (_) {
          return ResetPasswordScreen(
            isEmailScreen: isEmailScreen!,
            token: token,
          );
        });
  }

  void successDialog(String message, {void Function()? onCallback}) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(
          canPop: true,
          child: MessageDialog(
            text: message,
            dialogType: DialogType.success,
            primaryButtonAction: () {
              if (onCallback != null) {
                onCallback();
              }
              setState(() {
                isLoading = false;
              });
            },
          ),
        );
      },
    );
  }

  void errorDialog(String message) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return PopScope(
          canPop: true,
          child: MessageDialog(
            text: message,
            dialogType: DialogType.error,
            primaryButtonAction: () {
              setState(() {
                isLoading = false;
              });
            },
          ),
        );
      },
    );
  }
}
