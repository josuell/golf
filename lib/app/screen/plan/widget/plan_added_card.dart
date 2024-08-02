import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/plan_created_model.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:provider/provider.dart';

class PlanAddedCard extends StatelessWidget {
  final PlanCreatedModel planCreatedModel;
  final int index;

  const PlanAddedCard({
    super.key,
    required this.index,
    required this.planCreatedModel,
  });

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<PlanProvider>(context, listen: false);
    String title = "";
    TextTheme textTheme = Theme.of(context).textTheme;
    TextStyle textStyle = Theme.of(context)
        .textTheme
        .labelMedium!
        .copyWith(color: ColorsPallete.blue80, fontWeight: FontWeight.bold);

    String getNavigationIcon() {
      switch (planCreatedModel.navigation) {
        case 'PRACTICE':
          title = "PRACTICE";
          return AppIconAssets.practiceIcon;
        // case 'game':
        //   return AppIconAssets.gameIcon;
        // case 'training':
        //   return AppIconAssets.trainingIcon;
        default:
          return AppIconAssets.practiceIcon;
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        margin: const EdgeInsets.only(top: 24),
        decoration: const BoxDecoration(
            color: ColorsPallete.blue,
            borderRadius: BorderRadius.all(Radius.circular(8.0))),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 19, horizontal: 18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
                  SvgPicture.asset(
                    height: 50,
                    getNavigationIcon(),
                    fit: BoxFit.cover,
                  ),
                  Text(
                    title,
                    style: textTheme.labelLarge!.copyWith(
                        color: ColorsPallete.blue80,
                        fontWeight: FontWeight.w700),
                  )
                ],
              ),
              const SizedBox(
                width: 15.42,
              ),
              SizedBox(
                height: 75,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    AppImageAssets.step,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    FormatStringUtils.formatDateToLong(
                      planCreatedModel.date!,
                      Localizations.localeOf(context),
                    ),
                    style: textStyle,
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    'Secteur : ${planCreatedModel.sectorPlanModel.title}',
                    style: textStyle,
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    'Thème : ${planCreatedModel.theme!.title}',
                    style: textStyle,
                  ),
                  const SizedBox(
                    height: 4,
                  ),
                  Text(
                    'Temps : ${planCreatedModel.duration!.duration}',
                    style: textStyle,
                  ),
                ],
              ),
              const SizedBox(
                width: 12,
              ),
              Expanded(
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        provider.setEditingPlan(
                          index,
                          planCreatedModel,
                        );
                      },
                      child: SvgPicture.asset(
                        height: 40,
                        AppIconAssets.editIcon,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    GestureDetector(
                      onTap: () {
                        provider.deletePresavedPlan(index);
                      },
                      child: SvgPicture.asset(
                        height: 40,
                        AppIconAssets.deleteIcon,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
