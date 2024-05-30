import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/speed_training_provider.dart';
import 'package:inside_golf_mobile/app/models/training/speed_training_model.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:provider/provider.dart';

class IssueDetailsScreen extends StatefulWidget {
  final IssueModel issue;
  const IssueDetailsScreen({
    super.key,
    required this.issue,
  });

  @override
  State<IssueDetailsScreen> createState() => _IssueDetailsScreenState();
}

class _IssueDetailsScreenState extends State<IssueDetailsScreen> {
  bool onError = false;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      fetchIssueDetails();
    });
  }

  fetchIssueDetails({bool refetch = false}) async {
    try {
      var provider = Provider.of<SpeedTrainingProvider>(context, listen: false);
      if (widget.issue.details == null || refetch) {
        await provider.getIssueDetails(issue: widget.issue);
      }
    } catch (e) {
      setState(() {
        onError = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<SpeedTrainingProvider>(builder: (context, provider, child) {
      SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
        if (onError) {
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
                      fetchIssueDetails(refetch: true);
                    },
                  ));
        }
      });
      return LoaderWrapper(
        isLoading: provider.onLoading,
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                CustomAppBar(title: widget.issue.title),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      fetchIssueDetails(refetch: true);
                    },
                    color: Colors.white,
                    backgroundColor: ColorsPallete.green60,
                    displacement: 0,
                    edgeOffset: 10,
                    child: Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            SizedBox(
                              height: 266,
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  VideoWidget(
                                    videoId:
                                        FormatStringUtils.parseVimeoUrlToID(
                                            widget.issue.details?.videoUrl ??
                                                ""),
                                    defaultImageUrl:
                                        widget.issue.details?.thumbnail ?? "",
                                    canDisplayToFullScreen: false,
                                  ),
                                  Positioned.fill(
                                      child: Center(
                                          child: IconButton(
                                    icon: const Icon(
                                      FontAwesomeIcons.play,
                                      size: 66,
                                      color: Colors.white,
                                    ),
                                    onPressed: () {},
                                  )))
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.issue.details?.subTitle ?? "",
                                    style: textTheme.displayLarge!.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: ColorsPallete.blue80),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Text(
                                    "",
                                    style: textTheme.displayMedium,
                                  ),
                                  const SizedBox(
                                    height: 8,
                                  ),
                                  Column(
                                    children: List.generate(
                                        widget.issue.details?.solutions
                                                .length ??
                                            0,
                                        (index) => Container(
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 8),
                                              child: correctionContainer(
                                                context: context,
                                                word: word,
                                                textTheme: textTheme,
                                                solution: widget.issue.details!
                                                    .solutions[index],
                                              ),
                                            )),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget correctionContainer(
      {required AppLocalizations word,
      required TextTheme textTheme,
      bool canPlay = true,
      required BuildContext context,
      required IssueSolution solution}) {
    return Container(
      width: double.maxFinite,
      decoration: BoxDecoration(
          color: ColorsPallete.blue80, borderRadius: BorderRadius.circular(16)),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: SizedBox(
                    width: 104,
                    height: 104,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: VideoWidget(
                        videoId: FormatStringUtils.parseVimeoUrlToID(
                            solution.videoUrl),
                        defaultImageUrl: solution.thumbnail,
                      ),
                    )),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      solution.title,
                      style: textTheme.displayLarge!.copyWith(
                          fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: List.generate(
                          solution.description.length,
                          (index) => Text(
                                "·\t\t${solution.description[index]}",
                                overflow: TextOverflow.clip,
                                style: textTheme.displaySmall!
                                    .copyWith(color: Colors.white),
                              )),
                    )
                  ],
                ),
              )
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Expanded(
                child: IconTextButton(
                  height: 26,
                  backgroundColor: Colors.transparent,
                  icon: Image.asset(
                    AppIconAssets.calendarIcon,
                    fit: BoxFit.cover,
                    width: 12,
                    height: 12,
                  ),
                  isUpperCase: false,
                  isExpanded: false,
                  textAlign: TextAlign.start,
                  alignment: MainAxisAlignment.start,
                  text: word.addToMyPlan,
                  style: textTheme.displaySmall!.copyWith(
                      fontSize: MediaQuery.sizeOf(context).width / 35),
                  onPressed: () {},
                  padding: EdgeInsets.zero,
                ),
              ),
              Expanded(
                child: IconTextButton(
                  height: 26,
                  icon: const Icon(
                    FontAwesomeIcons.star,
                    color: ColorsPallete.yellow80,
                    size: 12,
                  ),
                  padding: EdgeInsets.zero,
                  isUpperCase: false,
                  isExpanded: false,
                  textAlign: TextAlign.start,
                  alignment: MainAxisAlignment.end,
                  text: word.addToFavorites,
                  style: textTheme.displaySmall!.copyWith(
                      fontSize: MediaQuery.sizeOf(context).width / 35),
                  backgroundColor: Colors.transparent,
                  onPressed: () {},
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
