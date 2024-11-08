import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/models/percent_testing_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/home_header_page.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class PracticeHomeScreen extends StatefulWidget {
  const PracticeHomeScreen({super.key});

  @override
  State<PracticeHomeScreen> createState() => _PracticeHomeScreenState();
}

class _PracticeHomeScreenState extends State<PracticeHomeScreen> {
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        margin: const EdgeInsets.only(
          top: 90,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            Column(
              children: [
                HomeHeaderPage(
                  thumbnail: SvgPicture.asset(
                    AppIconAssets.practiceIcon,
                    height: 73,
                  ),
                  percentValue: [
                    PercentTestingModel(value: 5, label: word.putting, color: ColorsPallete.orange60),
                    PercentTestingModel(value: 6, label: word.autGreenText, color: ColorsPallete.green50),
                    PercentTestingModel(value: 10, label: word.attGreenText, color: ColorsPallete.purple60),
                    PercentTestingModel(value: 25, label: word.faceOff, color: ColorsPallete.blue30),
                  ],
                  title: word.practice,
                  value: 9.5,
                  index: "HCP",
                ),
                const Gap(15),
                CustomTextButton(
                  text: word.startTest,
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
