import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class PlanBloc extends StatelessWidget {
  const PlanBloc({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(
            child: SizedBox(
                height: 156,
                child: CustomCachedImage(
                  imageUrl: "",
                )),
          ),
          const SizedBox(
            width: 16,
          ),
          SizedBox(
            height: 156,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${word.schedule}: 9h30",
                      style: textTheme.titleSmall!.copyWith(
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      "${word.sector}: Drive",
                      style: textTheme.titleSmall!.copyWith(
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      "${word.theme}: Contact",
                      style: textTheme.titleSmall!.copyWith(
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      "${word.time}: 45 min",
                      style: textTheme.titleSmall!.copyWith(
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: 132,
                  child: CustomButton(
                    backgroundColor: ColorsPallete.blue80,
                    text: const Icon(
                      FontAwesomeIcons.play,
                      color: Colors.white,
                      size: 23,
                    ),
                    onPressed: () {},
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
