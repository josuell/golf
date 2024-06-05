import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/network_circle_avatar.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
// import 'package:inside_golf_mobile/utils/common.dart';

class TrainingFoulListScreen extends StatefulWidget {
  const TrainingFoulListScreen({super.key});

  @override
  State<TrainingFoulListScreen> createState() => _TrainingFoulListScreenState();
}

class _TrainingFoulListScreenState extends State<TrainingFoulListScreen> {
  @override
  Widget build(BuildContext context) {
    // AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const CustomAppBar(title: "Training fautes"),
            const SizedBox(
              height: 16,
            ),
            Expanded(
                child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  CustomTextField(
                      hintText: "Recherche une faute",
                      onChange: (value) {},
                      validator: (validator) => null,
                      prefixIcon: Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 5),
                        padding: const EdgeInsets.all(5),
                        height: 38,
                        width: 38,
                        child: SvgPicture.asset(
                          AppIconAssets.searchIcon,
                          fit: BoxFit.contain,
                        ),
                      )),
                  const SizedBox(
                    height: 24,
                  ),
                  const VideoWidget(
                    videoId: "",
                    defaultImageUrl: "",
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  Text(
                    "faute information",
                    style: textTheme.displayLarge!.copyWith(
                      color: ColorsPallete.blue80,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                ],
              ),
            ))
          ],
        ),
      ),
    );
  }

  foulSection() {
    return Column(
      children: [
        Text(
          "Adress",
          style: Theme.of(context).textTheme.titleSmall!.copyWith(
                fontSize: 20,
              ),
        ),
        const SizedBox(
          height: 16,
        ),
        SizedBox(
          height: 141,
          child: ListView(
            scrollDirection: Axis.horizontal,
          ),
        )
      ],
    );
  }

  foulWidget() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            const NetworkCircleAvatar(
              size: 114,
              borderColor: Colors.transparent,
              imageUrl: "",
            ),
            const SizedBox(
              height: 7,
            ),
            Text(
              "Position",
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                    fontSize: 14,
                  ),
            )
          ],
        ),
      ),
    );
  }
}
