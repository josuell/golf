import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/plan/step_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/import_layout.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/videos.dart';
import 'package:provider/provider.dart';

class StepPlanVideos extends StatefulWidget {
  final List<UnderSubThemeModel> videoData;
  const StepPlanVideos({super.key, required this.videoData});

  @override
  State<StepPlanVideos> createState() => _StepPlanVideosState();
}

class _StepPlanVideosState extends State<StepPlanVideos> {
  @override
  Widget build(BuildContext context) {
    return ImportLayout(
        content: ListView.builder(
      itemCount: widget.videoData.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            Videos(
              videoData: widget.videoData[index],
              onSelected: () {
                print("selected video: ${widget.videoData[index]}");
              },
            ),
            const SizedBox(
              height: 15,
            )
          ],
        );
      },
    ));
  }
}
