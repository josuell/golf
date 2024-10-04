import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/plan/service/plan_service.dart';
import 'package:inside_golf_mobile/app/models/plan/add/video_category_model.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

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
  List<VideoCategoryModel> videoCategoriesSearchList = [];
  TextEditingController searchController = TextEditingController();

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
      videoCategoriesSearchList = list;
    });
  }

  void search(String text) {
    setState(() {
      videoCategoriesSearchList = videoCategoriesList
          .where(
            (element) =>
                element.title.toLowerCase().contains(text.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return LoaderWrapper(
      isLoading: isLoading,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(
              height: 16,
            ),
            CustomTextField(
              controller: searchController,
              hintText: word.programsHint,
              onChange: (value) {
                search(searchController.text);
              },
              validator: (validator) => null,
              prefixIcon: Container(
                margin: const EdgeInsets.only(left: 16, right: 5),
                child: SvgPicture.asset(
                  AppIconAssets.searchIcon,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: videoCategoriesSearchList.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding:
                        const EdgeInsets.only(top: 23, bottom: 23, left: 24),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(
                        Radius.circular(16),
                      ),
                      border: Border.all(color: ColorsPallete.grey),
                    ),
                    child: InkWell(
                      onTap: () {
                        widget.onTap(
                          videoCategoriesSearchList[index].uuid,
                          videoCategoriesSearchList[index].category,
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              videoCategoriesSearchList[index].title,
                              style: textTheme.titleSmall?.copyWith(
                                color: ColorsPallete.blue90,
                                fontWeight: FontWeight.bold,
                                fontSize: 24,
                              ),
                            ),
                          ),
                          SvgPicture.asset(
                            height: 30,
                            AppIconAssets.rightArrow,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
