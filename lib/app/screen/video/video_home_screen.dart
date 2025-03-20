import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../constants/app_image_assets.dart';
import '../../constants/constant_value.dart';

class VideoHomeScreen extends StatefulWidget {
  const VideoHomeScreen({super.key});

  @override
  State<VideoHomeScreen> createState() => _VideoHomeScreenState();
}

class _VideoHomeScreenState extends State<VideoHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: const TextScaler.linear(.95),
      ),
      child: Scaffold(
        body: SafeArea(
          child: Container(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
            height: MediaQuery.of(context).size.height - 100,
            child:/* Center(
              child: NoDataBloc(
                text: AppLocalizations.of(context)!.comingSoon,
              ),
            )*/
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Gap(16),
                    Image.asset(
                      AppImageAssets.analyserVideo,
                      fit: BoxFit.cover,
                    ),
                    const Gap(16),
                    Text(ConstantValue.analyserVideoTitle,style:Theme.of(context).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold, color: ColorsPallete.blue80),),
                    const Gap(16),
                    Text(ConstantValue.analyserVideoDescription,style:Theme.of(context).textTheme.displayLarge!.copyWith( color: ColorsPallete.blue80),),
                    const Gap(16),
                    Image.asset(
                      AppImageAssets.coach,
                      fit: BoxFit.cover,
                    ),
                    const Gap(16),
                    Text(ConstantValue.analyserVideoCoach,style:Theme.of(context).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.bold, color: ColorsPallete.blue80),),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
