import 'dart:async';
import 'dart:io';

import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/utils/provider/utils_provider.dart';
import 'package:inside_golf_mobile/app/screen/navbar_main_screen.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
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

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  int instructionIndex = 0;
  final _appLinks = AppLinks();
  late StreamSubscription<Uri> linkSubscription;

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
          isLoading: authProvider.isLoading,
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                    child: utilsProvider.onBoardingParameter.videoUrl.isEmpty
                        ? Image.asset(
                            AppImageAssets.backgroundGif,
                            fit: BoxFit.cover,
                          )
                        : CustomCachedImage(
                            imageUrl:
                                utilsProvider.onBoardingParameter.videoUrl,
                            onErrorWidget: Image.asset(
                              AppImageAssets.backgroundGif,
                              fit: BoxFit.cover,
                            ))),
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
                              child: utilsProvider
                                      .onBoardingParameter.imageUrl.isEmpty
                                  ? Image.asset(
                                      AppImageAssets.logo,
                                      fit: BoxFit.cover,
                                    )
                                  : CustomCachedImage(
                                      imageUrl: utilsProvider
                                          .onBoardingParameter.imageUrl,
                                      onErrorWidget: Image.asset(
                                        AppImageAssets.logo,
                                        fit: BoxFit.cover,
                                      ),
                                    )),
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
                              loginModalBottomSheet();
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
                                await authProvider.signingWithGoogle(context);
                                // ignore: use_build_context_synchronously
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (_) => const NavbarMainScreen(),
                                  ),
                                );
                              } catch (e) {
                                if (e.toString() != "Exception") {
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
                                  await authProvider.sigingWithApple(context);
                                  // ignore: use_build_context_synchronously
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(
                                      builder: (_) => const NavbarMainScreen(),
                                    ),
                                  );
                                } catch (e) {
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

  loginModalBottomSheet() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: (context),
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (_) {
        return AnimatedPadding(
          padding: MediaQuery.of(context).viewInsets,
          duration: const Duration(milliseconds: 300),
          curve: Curves.decelerate,
          child: Container(
            color: Colors.white,
            height: MediaQuery.of(context).size.height - 100,
            child: Column(
              children: [
                Container(
                  width: 140,
                  height: 2,
                  margin: const EdgeInsets.only(top: 30),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color: ColorsPallete.blue80,
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Expanded(
                  child: LoginScreen(
                    onResetPassword: () {
                      resetModalBottomSheet();
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  signupModalBottomSheet() {
    showModalBottomSheet(
        isScrollControlled: true,
        context: (context),
        clipBehavior: Clip.antiAlias,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        builder: (_) {
          return AnimatedPadding(
            padding: MediaQuery.of(context).viewInsets,
            duration: const Duration(milliseconds: 300),
            curve: Curves.decelerate,
            child: Container(
              color: Colors.white,
              height: MediaQuery.of(context).size.height - 40,
              child: Column(
                children: [
                  Container(
                    width: 140,
                    height: 2,
                    margin: const EdgeInsets.only(top: 30),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: ColorsPallete.blue80,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  const Expanded(
                    child: SignupScreen(),
                  ),
                ],
              ),
            ),
          );
        });
  }

  resetModalBottomSheet({String? token, bool? isEmailScreen = true}) {
    showModalBottomSheet(
        isScrollControlled: true,
        context: (context),
        clipBehavior: Clip.antiAlias,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        builder: (_) {
          return AnimatedPadding(
            padding: MediaQuery.of(context).viewInsets,
            duration: const Duration(milliseconds: 300),
            curve: Curves.decelerate,
            child: Container(
              color: Colors.white,
              height: MediaQuery.of(context).size.height - 100,
              child: Column(
                children: [
                  Container(
                    width: 140,
                    height: 2,
                    margin: const EdgeInsets.only(top: 30),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: ColorsPallete.blue80,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Expanded(
                    child: ResetPasswordScreen(
                      isEmailScreen: isEmailScreen!,
                      token: token,
                    ),
                  ),
                ],
              ),
            ),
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
            primaryButtonAction: onCallback,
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
          ),
        );
      },
    );
  }
}
