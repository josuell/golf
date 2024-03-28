import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/app_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_colors.dart';
import 'package:inside_golf_mobile/app/screen/auth/signup_screen.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
import 'package:inside_golf_mobile/app/widget/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widget/button/icon_text_button.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      extendBody: true,
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: Image.asset(
                AppAssets.background,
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
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Image.asset(
                        AppAssets.logo,
                        fit: BoxFit.cover,
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(7),
                        child: Column(
                          children: [
                            Text(
                              word.onBoardingMotivation,
                              textAlign: TextAlign.center,
                              style: textTheme.titleLarge!.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(
                              height: 16,
                            ),
                            Text(
                              word.onBoardingInformation,
                              textAlign: TextAlign.center,
                              style: textTheme.displayMedium!.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      DotsIndicator(
                        dotsCount: 3,
                        decorator: DotsDecorator(
                          size: const Size.square(8),
                          activeColor: AppColors.green,
                          color: Colors.white,
                          activeSize: const Size(28, 12),
                          activeShape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 28,
                      ),
                      CustomTextButton(
                        text: word.connect,
                        onPressed: () {},
                      ),
                      const SizedBox(
                        height: 28,
                      ),
                      Row(
                        children: [
                          Container(
                            height: 1,
                            width: MediaQuery.of(context).size.width / 2 - 40,
                            color: Colors.white,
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
                          Container(
                            height: 1,
                            width: MediaQuery.of(context).size.width / 2 - 40,
                            color: Colors.white,
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 28,
                      ),
                      CustomTextButton(
                        text: word.createAccount,
                        backgroundColor: AppColors.blueDeepWhite,
                        foregroundColor: AppColors.darkBlue,
                        onPressed: () {
                          showModalBottomSheet(
                              isScrollControlled: true,
                              context: (context),
                              clipBehavior: Clip.antiAlias,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(50)),
                              ),
                              builder: (_) {
                                return SizedBox(
                                  height:
                                      MediaQuery.of(context).size.height - 100,
                                  child: Column(
                                    children: [
                                      Container(
                                        width: 120,
                                        height: 4,
                                        margin: const EdgeInsets.only(top: 15),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(50),
                                          color: AppColors.grey,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      const Expanded(
                                        child: SignupScreen(),
                                      ),
                                    ],
                                  ),
                                );
                              });
                        },
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      IconTextButton(
                        text: word.signInWithFacebook,
                        backgroundColor: AppColors.blue,
                        icon: Image.asset(
                          AppAssets.facebook,
                        ),
                        onPressed: () {},
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      IconTextButton(
                        text: word.signInWithGoogle,
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.grey,
                        icon: Image.asset(
                          AppAssets.google,
                        ),
                        onPressed: () {},
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                      IconTextButton(
                        text: word.signInWithApple,
                        backgroundColor: Colors.black,
                        icon: Image.asset(
                          AppAssets.apple,
                        ),
                        onPressed: () {},
                      ),
                      const SizedBox(
                        height: 28,
                      ),
                      Text(
                        word.forgotPassword,
                        style: textTheme.displayLarge!.copyWith(
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.white,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
