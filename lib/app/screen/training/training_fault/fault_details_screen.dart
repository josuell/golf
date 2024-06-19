import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/training/provider/training_fault_provider.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_model.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/details.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class FaultDetailsScreen extends StatefulWidget {
  final TrainingFaultModel fault;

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
    var provider = Provider.of<TrainingFaultProvider>(context, listen: false);
    await provider.getTrainingFaultDetails(faultId: widget.fault);
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer<TrainingFaultProvider>(builder: (context, provider, child) {
      SchedulerBinding.instance.addPostFrameCallback(
        (timeStamp) {
          if (provider.hasError) {
            provider.resetError();
            showDialog(
              context: context,
              builder: (_) => MessageDialog(
                text: word.errorOnLoadingPrograms,
                dialogType: DialogType.error,
                primaryButtonText: word.yes,
                primaryButtonColor: ColorsPallete.green60,
                secondaryButtonText: word.no,
                autoCloseOnPrimaryButtonClicked: true,
                autoCloseOnSencondButtonClicked: true,
                primaryButtonAction: () {
                  getFaultDetails();
                },
              ),
            );
          }
        },
      );
      return LoaderWrapper(
        isLoading: provider.onLoading,
        child: Scaffold(
          body: SafeArea(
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
              Flexible(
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
                            solutionVideoUrl: provider
                                .faultDetailsData!.solutions[index].videoUrl,
                            solutionThumbnailUrl: provider
                                .faultDetailsData!.solutions[index].thumbnail,
                            solutionUuid: provider
                                .faultDetailsData!.solutions[index].uuid,
                            solutionDescriptionLength: provider
                                .faultDetailsData!
                                .solutions[index]
                                .description
                                .length,
                            solutionDescription: provider
                                .faultDetailsData!.solutions[index].description,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              )
            ],
          )),
        ),
      );
    });
  }
}
