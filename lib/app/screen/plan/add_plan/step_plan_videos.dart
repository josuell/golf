import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/models/plan/step_plan_model.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/import_layout.dart';
import 'package:inside_golf_mobile/app/screen/plan/widget/videos.dart';

class StepPlanVideos extends StatefulWidget {
  final List<UnderSubThemeModel> videoData;
  final void Function(UnderSubThemeModel video) onCallback;
  const StepPlanVideos({
    super.key,
    required this.videoData,
    required this.onCallback,
  });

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
                widget.onCallback(widget.videoData[index]);
                // var provider =
                //     Provider.of<PlanProvider>(context, listen: false);
                // provider.updateSelectedVideo(widget.videoData[index].uuid);
                // Navigator.of(context).pushReplacement(
                //     MaterialPageRoute(builder: (_) => AddPlanScreen()));
                // print("selected video: ${widget.videoData[index].uuid}");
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
