import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/training_fault_provider.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/training_fault_model.dart';
import 'package:inside_golf_mobile/app/models/training/training_faults/section_training_faults_model.dart';
import 'package:inside_golf_mobile/app/screen/training/training_fault/training_fault_details_screen.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/network_circle_avatar.dart';
import 'package:inside_golf_mobile/app/widgets/bar/custom_app_bar.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/text_field/custom_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';
// import 'package:inside_golf_mobile/utils/common.dart';

class TrainingFaultsListScreen extends StatefulWidget {
  const TrainingFaultsListScreen({super.key});

  @override
  State<TrainingFaultsListScreen> createState() =>
      _TrainingFaultsListScreenState();
}

class _TrainingFaultsListScreenState extends State<TrainingFaultsListScreen> {
  List<SectionTrainingFaultModel>? fromSearch;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      _fetchData();
    });
  }

  _fetchData({bool refetch = false}) async {
    var provider = Provider.of<TrainingFaultProvider>(context, listen: false);
    if (provider.foulGeneralParameter == null || refetch) {
      await provider.getTrainingFaults();
    }
  }

  _searchFault(String value) {
    List<SectionTrainingFaultModel> newSections = [];
    var provider = Provider.of<TrainingFaultProvider>(context, listen: false);
    if (provider.foulGeneralParameter != null &&
        provider.foulGeneralParameter!.sections != null) {
      var sections = provider.foulGeneralParameter!.sections;
      for (var section in sections!) {
        var checkIf = section.title.toLowerCase().contains(
              value.toLowerCase(),
            );
        var checkFaults = _deepSearch(
          section,
          value,
        );

        if (checkFaults.isEmpty && checkIf) {
          newSections.add(section);
        } else if (checkFaults.isNotEmpty) {
          newSections.add(
            SectionTrainingFaultModel(
                title: section.title, faults: checkFaults),
          );
        }
      }
    }
    setState(() {
      fromSearch = newSections;
    });
  }

  List<TrainingFaultModel> _deepSearch(
    SectionTrainingFaultModel section,
    String value,
  ) {
    return section.faults
        .where(
          (fault) => fault.title.toLowerCase().contains(
                value.toLowerCase(),
              ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<TrainingFaultProvider>(
      builder: (context, provider, child) {
        SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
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
                primaryButtonAction: () {
                  _fetchData();
                },
              ),
            );
          }
        });
        return LoaderWrapper(
          isLoading: provider.onLoading,
          child: Scaffold(
            body: SafeArea(
              child: Column(
                children: [
                  const CustomAppBar(
                    title: "Training fautes",
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    child: CustomTextField(
                      hintText: "Recherche une faute",
                      onChange: (value) {
                        if (value.isNotEmpty) {
                          _searchFault(value);
                        }
                      },
                      validator: (validator) => null,
                      prefixIcon: Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 5),
                        padding: const EdgeInsets.all(5),
                        height: 38,
                        width: 38,
                        child: SvgPicture.asset(
                          AppIconAssets.searchIcon,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 24,
                  ),
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: () async {
                        _fetchData(refetch: true);
                      },
                      color: Colors.white,
                      backgroundColor: ColorsPallete.green60,
                      displacement: 50,
                      edgeOffset: 10,
                      child: ListView(
                        children: [
                          VideoWidget(
                            videoId: FormatStringUtils.parseVimeoUrlToID(
                              provider.foulGeneralParameter?.videoUrl ?? "",
                            ),
                            defaultImageUrl:
                                provider.foulGeneralParameter?.thumbnail ?? "",
                            videoUuid: "",
                          ),
                          const SizedBox(
                            height: 24,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                Text(
                                  provider.foulGeneralParameter?.description ??
                                      "",
                                  style: textTheme.displayLarge!.copyWith(
                                    color: ColorsPallete.blue80,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(
                                  height: 24,
                                ),
                                Column(
                                  children: List.generate(
                                    fromSearch != null
                                        ? fromSearch!.length
                                        : (provider.foulGeneralParameter
                                                ?.sections?.length ??
                                            0),
                                    (index) {
                                      var section = (fromSearch ??
                                          provider.foulGeneralParameter!
                                              .sections!)[index];
                                      return foulSection(
                                        section,
                                      );
                                    },
                                  ),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  foulSection(SectionTrainingFaultModel section) {
    return Container(
      margin: const EdgeInsets.symmetric(
        vertical: 8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            section.title,
            style: Theme.of(context).textTheme.titleSmall!.copyWith(
                  fontSize: 20,
                ),
          ),
          const SizedBox(
            height: 16,
          ),
          SizedBox(
            height: 141,
            child: ListView.builder(
              itemCount: section.faults.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return foulWidget(
                  section.faults[index],
                );
              },
            ),
          )
        ],
      ),
    );
  }

  foulWidget(TrainingFaultModel foul) {
    return GestureDetector(
      onTap: () {
        pushScreenWithNavBar(
            context,
            FaultDetailsScreen(
              fault: foul,
            ));
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            Expanded(
              child: LayoutBuilder(builder: (context, constraints) {
                var height = constraints.maxHeight;
                return NetworkCircleAvatar(
                  size: height,
                  borderColor: Colors.transparent,
                  imageUrl: foul.poster,
                );
              }),
            ),
            const SizedBox(
              height: 7,
            ),
            Text(
              foul.title,
              style: Theme.of(context).textTheme.titleSmall!.copyWith(
                    fontSize: 14,
                  ),
            )
          ],
        ),
      ),
    );
  }
}
