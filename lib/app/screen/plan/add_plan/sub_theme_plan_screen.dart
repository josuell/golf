import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/plan/service/plan_service.dart';
import 'package:inside_golf_mobile/app/models/plan/video_category_model.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/search_bar/custom_search_bar.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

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
  final PlanService _planService = PlanService();
  List<VideoCategoryModel> videoCategoriesList = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        isLoading = true;
      });
      await getListSubThemeVideoCategory(
        widget.stepUuid,
        widget.stepCategory,
      ).then((onValue) {
        setState(() {
          isLoading = false;
        });
      });
    });
  }

  Future<void> getListSubThemeVideoCategory(
      String uuid, String category) async {
    final list = await _planService.getListSubThemeVideoCategory(
      uuid,
      category,
    );
    setState(() {
      videoCategoriesList = list;
    });
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return LoaderWrapper(
      isLoading: isLoading,
      child: Column(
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
                itemCount: videoCategoriesList.length,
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
                          videoCategoriesList[index].uuid,
                          videoCategoriesList[index].category,
                        );
                      },
                      title: Text(
                        videoCategoriesList[index].title,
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
      ),
    );
  }
}
