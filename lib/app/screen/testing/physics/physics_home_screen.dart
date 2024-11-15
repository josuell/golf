import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/screen/testing/models/percent_testing_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/testing_physic_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/home_header_page.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class PhysicsHomeScreen extends StatefulWidget {
  const PhysicsHomeScreen({super.key});

  @override
  State<PhysicsHomeScreen> createState() => _PhysicsHomeScreenState();
}

class _PhysicsHomeScreenState extends State<PhysicsHomeScreen> {
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        margin: const EdgeInsets.only(top: 90),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Column(
              children: [
                HomeHeaderPage(
                  thumbnail: SvgPicture.asset(
                    AppIconAssets.physicIcon,
                    height: 73,
                    color: Colors.white,
                  ),
                  percentValue: [
                    PercentTestingModel(value: 82, label: word.speed),
                    PercentTestingModel(value: 60, label: word.stability),
                    PercentTestingModel(value: 30, label: word.power),
                    PercentTestingModel(value: 25, label: word.coordination),
                    PercentTestingModel(value: 18, label: word.flexibility),
                  ],
                  title: word.physical,
                  value: 57.6,
                  index: "%",
                ),
                const Gap(15),
                CustomTextButton(
                  text: word.startTest,
                  onPressed: () {
                    pushScreen(context, screen: const TestingPhysicScreen(false,true));
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
