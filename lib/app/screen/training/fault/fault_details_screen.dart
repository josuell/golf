import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/training/provider/fault_provider.dart';
import 'package:inside_golf_mobile/app/models/training/faults/fault_details.dart';
import 'package:inside_golf_mobile/app/models/training/faults/fault_model.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/details.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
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
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<FoulProvider>(builder: (context, provider, child) {
      return LoaderWrapper(
        isLoading: provider.onLoading,
        child: Scaffold(
          body: SafeArea(
              child: SingleChildScrollView(
            child: Column(
              children: [
                CustomAppBar(title: provider.faultDetailsData!.title),
                const SizedBox(
                  height: 24,
                ),
                VideoWidget(
                  videoId: FormatStringUtils.parseVimeoUrlToID(
                      provider.faultDetailsData!.videoUrl),
                  defaultImageUrl: provider.faultDetailsData!.thumbnail,
                  canDisplayToFullScreen: false,
                  videoUuid: provider.faultDetailsData!.uuid,
                ),
                const SizedBox(
                  height: 24,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          provider.faultDetailsData!.subTitle,
                          style: textTheme.displayLarge!.copyWith(
                            fontWeight: FontWeight.bold,
                            color: ColorsPallete.blue80,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          provider.faultDetailsData!.description,
                          style: textTheme.displayMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: provider.faultDetailsData!.solutions.length,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height / 4,
                            child: Details(
                              videoUrl: provider.faultDetailsData!.videoUrl,
                              thumbnail: provider.faultDetailsData!.thumbnail,
                              uuid: provider.faultDetailsData!.uuid,
                              subTitle: provider.faultDetailsData!.subTitle,
                              solutionsLength:
                                  provider.faultDetailsData!.solutions.length,
                              solutionTitle: provider
                                  .faultDetailsData!.solutions[index].title,
                              solutionVideoUrl:
                                  "https://vimeo.com/943430183/f45781f231?share=copy",
                              solutionThumbnailUrl: provider
                                  .faultDetailsData!.solutions[index].thumbnail,
                              solutionUuid: provider
                                  .faultDetailsData!.solutions[index].uuid,
                              solutionDescriptionLength: provider
                                  .faultDetailsData!
                                  .solutions[index]
                                  .description
                                  .length,
                              solutionDescription: provider.faultDetailsData!
                                  .solutions[index].description,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                )
              ],
            ),
          )),
        ),
      );
    });
  }
}
