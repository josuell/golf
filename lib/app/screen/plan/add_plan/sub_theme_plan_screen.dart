import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/video_category_model.dart';
import 'package:inside_golf_mobile/app/widgets/search_bar/custom_search_bar.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:provider/provider.dart';

class SubThemePlanScreen extends StatefulWidget {
  final String stepUuid;
  final String stepCategory;
  final void Function(String stepUuid, String stepCategory) onTap;

  const SubThemePlanScreen({
    super.key,
    required this.onTap,
    required this.stepUuid,
    required this.stepCategory,
  });

  @override
  State<SubThemePlanScreen> createState() => _SubThemePlanScreenState();
}

class _SubThemePlanScreenState extends State<SubThemePlanScreen> {
  List<VideoCategoryModel> listData = [];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await getListSubThemeVideoCategory(
        widget.stepUuid,
        widget.stepCategory,
      );
    });
  }

  Future<void> getListSubThemeVideoCategory(
      String uuid, String category) async {
    var provider = Provider.of<PlanProvider>(context, listen: false);
    await provider.getListSubThemeVideoCategory(uuid, category);
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<PlanProvider>(
      builder: (context, addPlan, _) {
        return Column(
          children: [
            const CustomSearchBar(),
            const SizedBox(
              height: 16,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: addPlan.subthemeVideoCategoryList.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 8.0),
                      padding:
                          const EdgeInsets.only(top: 23, bottom: 23, left: 24),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(16),
                        ),
                        border: Border.all(color: ColorsPallete.grey),
                      ),
                      child: ListTile(
                        onTap: () async {
                          widget.onTap(
                            addPlan.subthemeVideoCategoryList[index].uuid,
                            addPlan.subthemeVideoCategoryList[index].category,
                          );
                        },
                        title: Text(
                          addPlan.subthemeVideoCategoryList[index].title,
                          style: textTheme.headlineSmall?.copyWith(
                              color: ColorsPallete.blue90,
                              fontWeight: FontWeight.w700),
                        ),
                        trailing: SvgPicture.asset(
                          height: 40,
                          AppIconAssets.rightArrow,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
