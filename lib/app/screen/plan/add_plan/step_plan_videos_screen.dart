import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/plan/service/plan_service.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/videos.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class StepPlanVideosScreen extends StatefulWidget {
  final List<UnderSubThemeModel> videoData;
  final void Function(UnderSubThemeModel video) onTap;
  final bool? hasUnderSubTheme;
  final String stepuuid;
  final String stepCategory;
  const StepPlanVideosScreen({
    super.key,
    required this.videoData,
    required this.onTap,
    required this.stepuuid,
    required this.stepCategory,
    this.hasUnderSubTheme = true,
  });

  @override
  State<StepPlanVideosScreen> createState() => _StepPlanVideosScreenState();
}

class _StepPlanVideosScreenState extends State<StepPlanVideosScreen> {
  List<UnderSubThemeModel> videoData = [];
  List<UnderSubThemeModel> videoDataSearch = [];
  TextEditingController searchController = TextEditingController();
  final PlanService _planService = PlanService();

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.hasUnderSubTheme!) {
      videoData = widget.videoData;
      videoDataSearch = widget.videoData;
    } else {
      SchedulerBinding.instance.addPostFrameCallback((_) async {
        setState(() {
          isLoading = true;
        });
        await getStepPlanList().then((onValue) {
          setState(() {
            isLoading = false;
          });
        });
      });
    }
  }

  Future<void> getStepPlanList() async {
    final list = await _planService.getStepPlanList(
      widget.stepuuid,
      widget.stepCategory,
    );
    setState(() {
      videoData = list.first.underSubTheme;
      videoDataSearch = list.first.underSubTheme;
    });
  }

  void search(String text) {
    setState(() {
      videoDataSearch = videoData
          .where(
            (element) =>
                element.title.toLowerCase().contains(text.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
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
                itemCount: videoDataSearch.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: InkWell(
                      onTap: () {
                        if (videoDataSearch[index].isEnabled!) {
                          widget.onTap(
                            videoDataSearch[index],
                          );
                        }
                      },
                      child: Container(
                        height: 120,
                        margin: const EdgeInsets.only(bottom: 16),
                        child: Videos(
                          videoData: videoDataSearch[index],
                        ),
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
