import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_home_provider.dart';
import 'package:inside_golf_mobile/app/screen/testing/models/percent_testing_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/start_physic_test.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/home_header_page.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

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
      backgroundColor: ColorsPallete.blue80,
      appBar: AppBar(
        backgroundColor: ColorsPallete.blue80,
        toolbarHeight: 0,
        scrolledUnderElevation: 0,
      ),
      body: Consumer<TestingHomeProvider>(builder: (context, provider, _) {
        return SafeArea(
          child: provider.isLoading
              ? const Center(child: Loader())
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        color: ColorsPallete.blue80,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Column(
                            children: [
                              const Gap(75),
                              HomeHeaderPage(
                                thumbnail: SvgPicture.asset(
                                  AppIconAssets.physicIcon,
                                  height: 73,
                                  colorFilter: const ColorFilter.mode(
                                    Colors.white,
                                    BlendMode.srcIn,
                                  ),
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
                              const Gap(16),
                              CustomTextButton(
                                text: word.startTest,
                                onPressed: () {
                                  pushScreen(context, screen: StartPhysicTest());
                                },
                              ),
                              const Gap(16),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        height: MediaQuery.of(context).size.height,
                        color: Colors.white,
                      )
                    ],
                  ),
                ),
        );
      }),
    );
  }
}
