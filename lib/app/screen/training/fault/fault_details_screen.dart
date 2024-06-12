import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/training/provider/fault_provider.dart';
import 'package:inside_golf_mobile/app/models/training/faults/fault_details.dart';
import 'package:inside_golf_mobile/app/models/training/faults/fault_model.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/details.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:provider/provider.dart';

class FaultDetailsScreen extends StatefulWidget {
  final FaultModel fault;

  const FaultDetailsScreen({super.key, required this.fault});

  @override
  State<FaultDetailsScreen> createState() => _FaultDetailsScreenState();
}

class _FaultDetailsScreenState extends State<FaultDetailsScreen> {
  bool onError = false;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      getFaultDetails();
    });
  }

  getFaultDetails() async {
    try {
      var provider = Provider.of<FoulProvider>(context, listen: false);
      await provider.getTrainingFaultDetails(faultId: widget.fault);
    } catch (error) {
      setState(() {
        onError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FoulProvider>(builder: (context, provider, child) {
      return LoaderWrapper(
        isLoading: provider.onLoading,
        child: Scaffold(
          body: SafeArea(
              child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomAppBar(title: provider.faultDetailsData!.title),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListView.builder(
                  itemCount: provider.faultDetailsData!.solutions.length,
                  itemBuilder: (context, index) {
                    return Container(
                      height: 500,
                      width: 500,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: Details(
                        videoUrl: provider.faultDetailsData!.videoUrl,
                        thumbnail: provider.faultDetailsData!.thumbnail,
                        uuid: provider.faultDetailsData!.uuid,
                        subTitle: provider.faultDetailsData!.subTitle,
                        solutionsLength:
                            provider.faultDetailsData!.solutions.length,
                        solutionTitle:
                            provider.faultDetailsData!.solutions[index].title,
                        solutionVideoUrl:
                            "https://vimeo.com/943430183/f45781f231?share=copy",
                        solutionThumbnailUrl: provider
                            .faultDetailsData!.solutions[index].thumbnail,
                        solutionUuid:
                            provider.faultDetailsData!.solutions[index].uuid,
                        solutionDescriptionLength: provider.faultDetailsData!
                            .solutions[index].description.length,
                        solutionDescription: provider
                            .faultDetailsData!.solutions[index].description,
                      ),
                    );
                  },
                ),
              ),
            ],
          )),
        ),
      );
    });
  }
}
