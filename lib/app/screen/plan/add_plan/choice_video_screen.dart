import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/add_plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/video_category_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/step_plan_screen.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/header.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/import_layout.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/search_bar/custom_search_bar.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:provider/provider.dart';

class ChoiceVideoScreen extends StatefulWidget {
  String videoCategoriesUuid;
  Future<void> Function(String uuid) getData;
  bool isSubTheme;

  ChoiceVideoScreen({
    super.key,
    required this.videoCategoriesUuid,
    required this.getData,
    this.isSubTheme = false,
  });

  @override
  State<ChoiceVideoScreen> createState() => _ChoiceVideoScreenState();
}

class _ChoiceVideoScreenState extends State<ChoiceVideoScreen> {
  @override
  void initState() {
    super.initState();

    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      widget.getData(widget.videoCategoriesUuid);
    });
  }

  getListSubThemeVideoCategory(String uuid, String category) async {
    var provider = Provider.of<AddPlanProvider>(context, listen: false);
    await provider.getListSubThemeVideoCategory(uuid, category);
    setState(() => widget.isSubTheme = true);
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;

    return Consumer<AddPlanProvider>(
      builder: (context, addPlan, child) {
        List<VideoCategoryModel> listData = widget.isSubTheme
            ? addPlan.subthemeVideoCategoryList
            : addPlan.videoCategoriesList;

        return LoaderWrapper(
            isLoading: addPlan.isLoading,
            child: ImportLayout(
              content: ListView.builder(
                shrinkWrap: true,
                itemCount: listData.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    padding:
                        const EdgeInsets.only(top: 23, bottom: 23, left: 24),
                    decoration: BoxDecoration(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(16)),
                        border: Border.all(color: ColorsPallete.grey)),
                    child: ListTile(
                      onTap: () {
                        if (widget.isSubTheme) {
                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => const StepPlanScreen(),
                          ));
                        } else {
                          getListSubThemeVideoCategory(
                            listData[index].uuid,
                            listData[index].category,
                          );
                        }
                      },
                      title: Text(
                        listData[index].title,
                        style: textTheme.headlineSmall?.copyWith(
                            color: ColorsPallete.blue90,
                            fontWeight: FontWeight.w700),
                      ),
                      trailing: SvgPicture.asset(
                          height: 40, AppIconAssets.rightArrow),
                    ),
                  );
                },
              ),
            ));
      },
    );
  }
}
