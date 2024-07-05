import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/training/provider/training_fault_provider.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_model.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/details.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_details_preview.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:pod_player/pod_player.dart';
import 'package:provider/provider.dart';

class TrainingFaultDetailsScreen extends StatefulWidget {
  final TrainingFaultModel fault;

  const TrainingFaultDetailsScreen({super.key, required this.fault});

  @override
  State<TrainingFaultDetailsScreen> createState() =>
      _TrainingFaultDetailsScreenState();
}

class _TrainingFaultDetailsScreenState
    extends State<TrainingFaultDetailsScreen> {
  bool onError = false;
  PodPlayerController? _videoMainController;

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
        isLoading: provider.isLoading,
        child: Scaffold(
          body: SafeArea(
              child: Column(
            children: [
              CustomAppBar(title: provider.trainingFaultDetails.title!),
              const SizedBox(
                height: 24,
              ),
              VideoDetailsPreview(
                videoId: FormatStringUtils.parseVimeoUrlToID(
                    provider.trainingFaultDetails.videoUrl!),
                defaultImageUrl: provider.trainingFaultDetails.thumbnail!,
                canDisplayToFullScreen: false,
                videoController: (controller) {
                  _videoMainController = controller;
                },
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
                        provider.trainingFaultDetails.subTitle!,
                        style: textTheme.displayLarge!.copyWith(
                          fontWeight: FontWeight.bold,
                          color: ColorsPallete.blue80,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        provider.trainingFaultDetails.description!,
                        style: textTheme.displayMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: provider.trainingFaultDetails.solutions!.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Details(
                      videoUrl: provider.trainingFaultDetails.videoUrl!,
                      thumbnail: provider.trainingFaultDetails.thumbnail!,
                      uuid: provider.trainingFaultDetails.uuid!,
                      subTitle: provider.trainingFaultDetails.subTitle!,
                      solutionsLength:
                          provider.trainingFaultDetails.solutions!.length,
                      solutionTitle:
                          provider.trainingFaultDetails.solutions![index].title,
                      solutionVideoUrl: provider
                          .trainingFaultDetails.solutions![index].videoUrl,
                      solutionThumbnailUrl: provider
                          .trainingFaultDetails.solutions![index].thumbnail,
                      solutionUuid:
                          provider.trainingFaultDetails.solutions![index].uuid,
                      solutionDescriptionLength: provider.trainingFaultDetails
                          .solutions![index].description.length,
                      solutionDescription: provider
                          .trainingFaultDetails.solutions![index].description,
                      onThumbnailClicked: () {
                        if (_videoMainController!.isInitialised) {
                          _videoMainController!.pause();
                        }
                      },
                    ),
                  );
                },
              )
            ],
          )),
        ),
      );
    });
  }
}
