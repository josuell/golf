import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/constant/physic_test_const.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/video_title.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/dropdown/label_with_dropdown.dart';
import 'package:inside_golf_mobile/app/widgets/slider/slider_progression.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../widgets/progress/custom_circular_progress.dart';

class TestingPhysicScreen extends StatefulWidget {
  const TestingPhysicScreen({super.key});

  @override
  State<TestingPhysicScreen> createState() => _TestingPhysicScreenState();
}

class _TestingPhysicScreenState extends State<TestingPhysicScreen> {

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    double availableWidth =
        MediaQuery.of(context).size.width * 0.4;
    double itemSize = availableWidth / 2.5;
    return Scaffold(
      body: SafeArea(
          child: Column(
        children: [
          const VideoTitle(
            "url",
            title: "Test équilibre N°1",
          ),
          Container(
            color: ColorsPallete.blue80,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text("Les yeux fermés sur 1 pieds",style: textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 20
                  ),),
                  const Gap(16),
                  Row(
                    children: [
                      Text("0%",style:textTheme.labelSmall!.copyWith(color: Colors.white)),
                      const Expanded(child: SliderProgression(60)),
                      Text("100%",style:textTheme.labelSmall!.copyWith(color: Colors.white)),
                    ],
                  ),
                  LabelWithDropdown(
                      dropdownList: PhysicTest.equilibres,
                      onChange: (var index, var returns) {}),
                  Center(
                    child: Column(
                      children: [
                        const Gap(16.3),
                        CustomCircularProgress(
                          radius: itemSize,
                          lineWidth: 16,
                          textPadding:
                              const EdgeInsets.only(top: 16.0, bottom: 16.3),
                          labelValue: "60",
                          labelIndicator: "%",
                          labelIndicatorStyle: Theme.of(context)
                              .textTheme
                              .labelSmall!
                              .copyWith(color: Colors.white, fontSize: 12.8),
                          backgroundColor: ColorsPallete.blue,
                          labelValueStyle: Theme.of(context)
                              .textTheme
                              .titleLarge!
                              .copyWith(color: Colors.white, fontSize: 36),
                          title: "Votre résultat",
                          alignmentText: true,
                          isAlignedHorizontally: true,
                          titleStyle: Theme.of(context)
                              .textTheme
                              .displayLarge!
                              .copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                          color: ColorsPallete.purple60,
                        ),
                      ],
                    ),
                  ),

                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 25.64,horizontal: 16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(child: CustomButton(text: Text("précedent".toUpperCase(),style: Theme.of(context).textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold,fontSize: 16)), onPressed: (){},)),
                const Gap(24),
                Expanded(child: CustomButton(backgroundColor: ColorsPallete.green60,text: Text("suivant".toUpperCase(),style: Theme.of(context).textTheme.displayLarge!.copyWith(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 16)), onPressed: (){},))
              ],
            ),
          )
        ],
      )),
    );
  }
}
