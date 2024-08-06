import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/plan/step_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/videos.dart';
import 'package:inside_golf_mobile/app/widgets/search_bar/custom_search_bar.dart';

class StepPlanVideos extends StatelessWidget {
  final List<UnderSubThemeModel> videoData;
  final void Function(UnderSubThemeModel video) onTap;
  const StepPlanVideos({
    super.key,
    required this.videoData,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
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
              itemCount: videoData.length,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    onTap(
                      videoData[index],
                    );
                  },
                  child: Container(
                    height: 104,
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Videos(
                      videoData: videoData[index],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
