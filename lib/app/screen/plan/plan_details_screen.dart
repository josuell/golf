import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_details_preview.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class PlanDetailsScreen extends StatefulWidget {
  const PlanDetailsScreen({super.key});

  @override
  State<PlanDetailsScreen> createState() => _PlanDetailsScreenState();
}

class _PlanDetailsScreenState extends State<PlanDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(title: word.startTraining),
            const SizedBox(
              height: 24,
            ),
            VideoDetailsPreview(
              videoId: "",
              defaultImageUrl: "",
            ),
            Expanded(
              child: Container(
                color: ColorsPallete.blue80,
                padding: const EdgeInsets.symmetric(
                  horizontal: 17,
                  vertical: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              word.theme,
                              style: textTheme.displayMedium!.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Putting - Test",
                              style: textTheme.displaySmall!.copyWith(
                                color: Colors.white,
                              ),
                            )
                          ],
                        ),
                        RichText(
                          text: TextSpan(
                            text: "${word.time}: ",
                            style: textTheme.displayMedium!.copyWith(
                              color: Colors.white,
                            ),
                            children: [
                              TextSpan(
                                text: "30 min",
                                style: textTheme.displayMedium!.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Text(
                      word.drill.toUpperCase(),
                      style: textTheme.displayMedium!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Au practice, placer une serviette sous les deux bras et tourner pour améliorer votre connexion et votre contact de balle. ",
                      style: textTheme.displayMedium!.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    Text(
                      word.goal.toUpperCase(),
                      style: textTheme.displayMedium!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Jouer 30 balles avec des contacts optimisés. En fonction de votre niveau, débuter en 1/2 swing puis en plein swing",
                      style: textTheme.displayMedium!.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              color: Colors.white,
              height: 102,
              child: Row(),
            )
          ],
        ),
      ),
    );
  }
}
