import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/models/plan/add/step_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/videos.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class StepPlanVideos extends StatefulWidget {
  final List<UnderSubThemeModel> videoData;
  final void Function(UnderSubThemeModel video) onTap;
  const StepPlanVideos({
    super.key,
    required this.videoData,
    required this.onTap,
  });

  @override
  State<StepPlanVideos> createState() => _StepPlanVideosState();
}

class _StepPlanVideosState extends State<StepPlanVideos> {
  List<UnderSubThemeModel> videoDataSearch = [];
  TextEditingController searchController = TextEditingController();

  void search(String text) {
    setState(() {
      videoDataSearch = widget.videoData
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
    return Padding(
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
              itemCount: widget.videoData.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: InkWell(
                    onTap: () {
                      widget.onTap(
                        widget.videoData[index],
                      );
                    },
                    child: Container(
                      height: 120,
                      margin: const EdgeInsets.only(bottom: 16),
                      child: Videos(
                        videoData: widget.videoData[index],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
