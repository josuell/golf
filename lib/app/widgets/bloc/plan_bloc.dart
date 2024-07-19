import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/screen/plan/plan_details_screen.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_button.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class PlanBloc extends StatefulWidget {
  final bool? canBeSelected;
  final void Function(bool selected)? onSelected;
  const PlanBloc({
    super.key,
    this.onSelected,
    this.canBeSelected = false,
  });

  @override
  State<PlanBloc> createState() => _PlanBlocState();
}

class _PlanBlocState extends State<PlanBloc> {
  bool isSelected = false;
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 16,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Visibility(
            visible: widget.canBeSelected!,
            child: Checkbox(
              value: isSelected,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              fillColor: MaterialStateProperty.resolveWith((states) {
                if (!states.contains(MaterialState.selected)) {
                  return ColorsPallete.grey20;
                }
                return null;
              }),
              side: const BorderSide(
                color: Colors.transparent,
                width: 0,
              ),
              checkColor: Colors.white,
              activeColor: ColorsPallete.green60,
              onChanged: (selected) {
                setState(() {
                  isSelected = !isSelected;
                });
                if (widget.onSelected != null) {
                  widget.onSelected!(isSelected);
                }
              },
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Container(
                  height: constraints.maxWidth,
                  width: constraints.maxWidth,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: CustomCachedImage(
                    imageUrl: "",
                    defaultImageErrorPath: AppImageAssets.golf,
                  ),
                );
              },
            ),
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
                    onPressed: () {
                      pushScreenWithNavBar(
                        context,
                        const PlanDetailsScreen(),
                      );
                    },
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
