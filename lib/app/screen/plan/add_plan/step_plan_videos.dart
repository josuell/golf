import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/plan/provider/plan_provider.dart';
import 'package:inside_golf_mobile/app/models/plan/step_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/add_plan/add_plan_screen.dart';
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
                 var provider = Provider.of<PlanProvider>(context, listen: false);
                 provider.updateSelectedVideo(widget.videoData[index].uuid);
                Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => AddPlanScreen()));
                print("selected video: ${widget.videoData[index].uuid}");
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
