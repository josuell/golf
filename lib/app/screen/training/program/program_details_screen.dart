import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/models/training/program_model.dart';
import 'package:inside_golf_mobile/app/screen/training/program/complete_program_screen.dart';
import 'package:inside_golf_mobile/app/widgets/avatar/network_circle_avatar.dart';
import 'package:inside_golf_mobile/app/widgets/bloc/expanded_text_bloc.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_column_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/format_string_utils.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

class ProgramDetailsScreen extends StatefulWidget {
  final SubProgramModel subProgram;
  const ProgramDetailsScreen({
    super.key,
    required this.subProgram,
  });

  @override
  State<ProgramDetailsScreen> createState() => _ProgramDetailsScreenState();
}

class _ProgramDetailsScreenState extends State<ProgramDetailsScreen> {
  bool onError = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      fetchDetails();
    });
  }

  fetchDetails({bool refetch = false}) async {
    if (widget.subProgram.details == null || refetch == true) {
      try {
        var provider = Provider.of<ProgramProvider>(context, listen: false);
        await provider.getSubProgramDetails(widget.subProgram);
      } catch (error) {
        setState(() {
          onError = true;
        });
      }
    }
  }

  int? maxLines = 6;
  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<ProgramProvider>(builder: (context, provider, child) {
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
                      fetchDetails(refetch: true);
                    },
                  ));
        }
      });
      return LoaderWrapper(
        isLoading: provider.isOnLoading,
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      fetchDetails(refetch: true);
                    },
                    color: Colors.white,
                    backgroundColor: ColorsPallete.green60,
                    displacement: 50,
                    edgeOffset: 10,
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Stack(
                                  alignment: Alignment.center,
                                  // fit: StackFit.expand,
                                  children: [
                                    VideoWidget(
                                      videoId:
                                          FormatStringUtils.parseVimeoUrlToID(
                                              widget.subProgram.details?.video
                                                      .videoUrl ??
                                                  ""),
                                      defaultImageUrl: widget.subProgram.details
                                              ?.video.thumbnail ??
                                          "",
                                    ),
                                    Positioned(
                                        top: 0,
                                        child: Container(
                                          padding:
                                              const EdgeInsets.only(top: 30),
                                          width:
                                              MediaQuery.of(context).size.width,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            children: [
                                              const Padding(
                                                padding: EdgeInsets.all(8.0),
                                                child: CustomBackButton(
                                                  isTransparent: true,
                                                ),
                                              ),
                                              Expanded(
                                                child: Text(
                                                  widget.subProgram.name[0]
                                                          .toUpperCase() +
                                                      widget.subProgram.name
                                                          .substring(1)
                                                          .toLowerCase(),
                                                  style: textTheme.titleSmall!
                                                      .copyWith(
                                                          color: Colors.white),
                                                  textAlign: TextAlign.center,
                                                ),
                                              )
                                            ],
                                          ),
                                        ))
                                  ]),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        "${word.welcome2} ${widget.subProgram.name}",
                                        overflow: TextOverflow.clip,
                                        style: textTheme.titleSmall!.copyWith(
                                            fontSize: 24,
                                            overflow: TextOverflow.clip),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 20,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CustomColumnButton(
                                            leading: SvgPicture.asset(
                                              AppIconAssets.blueCalendarIcon,
                                              height: 35,
                                              width: 35,
                                              fit: BoxFit.cover,
                                            ),
                                            text: Text(word.finished,
                                                style: textTheme.displayMedium!
                                                    .copyWith(
                                                        color: ColorsPallete
                                                            .blue80,
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.bold))),
                                        const SizedBox(
                                          width: 20,
                                        ),
                                        CustomColumnButton(
                                            leading: SvgPicture.asset(
                                              AppIconAssets.shareIcon,
                                              height: 35,
                                              width: 35,
                                              fit: BoxFit.cover,
                                            ),
                                            text: Text(word.share,
                                                style: textTheme.displayMedium!
                                                    .copyWith(
                                                        color: ColorsPallete
                                                            .blue80,
                                                        fontSize: 10,
                                                        fontWeight:
                                                            FontWeight.bold))),
                                      ],
                                    )
                                  ],
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                LayoutBuilder(builder: (context, constaints) {
                                  // var text =
                                  //     "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.\nContrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC, making it over 2000 years old. Richard McClintock, a Latin professor at Hampden-Sydney College in Virginia, looked up one of the more obscure Latin words, consectetur, from a Lorem Ipsum passage, and going through the cites of the word in classical literature, discovered the undoubtable source. Lorem Ipsum comes from sections 1.10.32 and 1.10.33 of de Finibus Bonorum et Malorum (The Extremes of Good and Evil) by Cicero, written in 45 BC. This book is a treatise on the theory of ethics, very popular during the Renaissance. The first line of Lorem Ipsum, Lorem ipsum dolor sit amet comes from a line in section 1.10.32.";
                                  var text = widget.subProgram.description;
                                  var textSpan = TextSpan(
                                    text: text,
                                    style: textTheme.displaySmall!.copyWith(
                                        color: ColorsPallete.blue80,
                                        fontWeight: FontWeight.bold),
                                  );
                                  var textPainter = TextPainter(
                                    text: textSpan,
                                    textDirection: TextDirection.ltr,
                                  );

                                  textPainter.layout(
                                      maxWidth: constaints.maxWidth);

                                  var lineMetrics =
                                      textPainter.computeLineMetrics();
                                  int lineCount = lineMetrics.length;
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        text,
                                        style: textTheme.displaySmall!.copyWith(
                                            color: ColorsPallete.blue80,
                                            fontWeight: FontWeight.bold),
                                        maxLines: maxLines,
                                        overflow: TextOverflow.clip,
                                      ),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      Visibility(
                                        visible: lineCount > 6,
                                        child: GestureDetector(
                                          onTap: () {
                                            if (maxLines == null) {
                                              setState(() {
                                                maxLines = 6;
                                              });
                                            } else {
                                              setState(() {
                                                maxLines = null;
                                              });
                                            }
                                          },
                                          child: Text(
                                            maxLines == null
                                                ? word.seeLess
                                                : word.seeMore,
                                            style: textTheme.displayMedium!
                                                .copyWith(
                                                    decoration: TextDecoration
                                                        .underline,
                                                    fontWeight:
                                                        FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                }),
                                const SizedBox(
                                  height: 15,
                                ),
                                Container(
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                      color: ColorsPallete.blue80,
                                      borderRadius: BorderRadius.circular(16)),
                                  padding: const EdgeInsets.all(20),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        word.informations.toUpperCase(),
                                        style: textTheme.titleSmall!.copyWith(
                                          color: Colors.white,
                                          fontSize: 20,
                                        ),
                                      ),
                                      ExpandedTextsBloc(
                                          addDivider: false,
                                          leading: Text(
                                            word.goal,
                                            style: textTheme.displayMedium!
                                                .copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          ending: Text(
                                            widget.subProgram.details
                                                    ?.objectif ??
                                                "",
                                            style: textTheme.displayMedium!
                                                .copyWith(
                                              color: ColorsPallete.grey10,
                                              fontSize: 14,
                                            ),
                                          )),
                                      ExpandedTextsBloc(
                                          addDivider: false,
                                          leading: Text(
                                            word.level,
                                            style: textTheme.displayMedium!
                                                .copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          ending: Text(
                                            widget.subProgram.details
                                                    ?.playerLevel ??
                                                "",
                                            style: textTheme.displayMedium!
                                                .copyWith(
                                              color: ColorsPallete.grey10,
                                              fontSize: 14,
                                            ),
                                          )),
                                      ExpandedTextsBloc(
                                          addDivider: false,
                                          leading: Text(
                                            word.duration,
                                            style: textTheme.displayMedium!
                                                .copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          ending: Text(
                                            widget.subProgram.details
                                                    ?.duration ??
                                                "",
                                            style: textTheme.displayMedium!
                                                .copyWith(
                                              color: ColorsPallete.grey10,
                                              fontSize: 14,
                                            ),
                                          )),
                                      Text(
                                        word.needs,
                                        style:
                                            textTheme.displayMedium!.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: List.generate(
                                            widget
                                                    .subProgram
                                                    .details
                                                    ?.needsAndMaterials
                                                    .length ??
                                                0,
                                            (index) => Text(
                                                  widget.subProgram.details
                                                              ?.needsAndMaterials[
                                                          index] ??
                                                      "",
                                                  style: textTheme
                                                      .displayMedium!
                                                      .copyWith(
                                                    color: ColorsPallete.grey10,
                                                    fontSize: 12,
                                                  ),
                                                )),
                                      ),
                                      const SizedBox(
                                        height: 32,
                                      ),
                                      Text(
                                        word.coachs.toUpperCase(),
                                        style: textTheme.titleSmall!
                                            .copyWith(color: Colors.white),
                                      ),
                                      const SizedBox(
                                        height: 16,
                                      ),
                                      SizedBox(
                                        height: 60,
                                        child: ListView.builder(
                                          itemCount: widget.subProgram.details
                                                  ?.coachs.length ??
                                              0,
                                          itemBuilder: (context, index) {
                                            var coach = widget.subProgram
                                                .details!.coachs[index];
                                            return Column(
                                              children: [
                                                NetworkCircleAvatar(
                                                  borderColor:
                                                      Colors.transparent,
                                                  imageUrl: coach.imageUrl,
                                                ),
                                                Text(
                                                  coach.name,
                                                  style: textTheme
                                                      .displayMedium!
                                                      .copyWith(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                )
                                              ],
                                            );
                                          },
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  height: 192,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(.18),
                          spreadRadius: 5,
                          blurRadius: 7,
                          offset: const Offset(0, -8))
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomTextButton(
                            text: word.viewFullProgram,
                            onPressed: () => pushWithNavBar(context,
                                    MaterialPageRoute(builder: (_) {
                                  return CompleteProgram(
                                    programModel: widget.subProgram,
                                  );
                                }))),
                        const SizedBox(
                          height: 16,
                        ),
                        CustomTextButton(
                            text: word.buyProgram,
                            backgroundColor: ColorsPallete.blue80,
                            onPressed: () {}),
                        // onPressed: () => pushWithNavBar(context,
                        //         MaterialPageRoute(builder: (_) {
                        //       return const CompleteProgram();
                        //     })))
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      );
    });
  }
}
