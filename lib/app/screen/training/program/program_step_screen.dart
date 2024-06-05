import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:inside_golf_mobile/app/constants/app_icon_assets.dart';
import 'package:inside_golf_mobile/app/features/training/provider/program_provider.dart';
import 'package:inside_golf_mobile/app/models/training/program/program_model.dart';
import 'package:inside_golf_mobile/app/screen/training/widgets/coach_container.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_back_button.dart';
import 'package:inside_golf_mobile/app/widgets/button/icon_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/video/video_widget.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:provider/provider.dart';

class ProgramStepScreen extends StatefulWidget {
  final dynamic completeProgramNstep;

  const ProgramStepScreen({
    super.key,
    required this.completeProgramNstep,
  });

  @override
  State<ProgramStepScreen> createState() => _ProgramStepScreenState();
}

class _ProgramStepScreenState extends State<ProgramStepScreen> {
  bool onError = false;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      getStepList();
    });
  }

  getStepList() async {
    try {
      var provider = Provider.of<ProgramProvider>(context, listen: false);
      await provider.getStepPlanList(widget.completeProgramNstep);
    } catch (error) {
      setState(() {
        onError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;

    return Consumer<ProgramProvider>(builder: (context, provider, child) {
      SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
        // print("provider value : ${provider.stepPrograms}");
        // if (onError) {
        //   showDialog(
        //       context: context,
        //       builder: (_) => MessageDialog(
        //             text: word.errorOnLoadingPrograms,
        //             dialogType: DialogType.error,
        //             primaryButtonText: word.yes,
        //             primaryButtonColor: ColorsPallete.green60,
        //             secondaryButtonText: word.no,
        //             autoCloseOnPrimaryButtonClicked: true,
        //             autoCloseOnSencondButtonClicked: true,
        //             primaryButtonAction: () {
        //               getStepList();
        //             },
        //           ));
        // }
      });
      return LoaderWrapper(
        isLoading: provider.isOnLoading,
        child: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: 177,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const CustomCachedImage(imageUrl: ""),
                      Positioned.fill(
                          child: Center(
                        child: Container(
                          padding: const EdgeInsets.only(top: 30),
                          width: MediaQuery.of(context).size.width,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: CustomBackButton(
                                  isWhite: true,
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Expanded(
                                child: Center(
                                  child: Text(
                                    "Plan étape 1",
                                    style: textTheme.titleSmall!
                                        .copyWith(color: Colors.white),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ))
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${provider.stepPrograms["description"]}",
                        overflow: TextOverflow.clip,
                        style: textTheme.displayMedium!
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: ColorsPallete.blue),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                const Expanded(
                                    child: CoachContainer(
                                  coaches: [],
                                )),
                                verticalDivider(),
                                const SizedBox(
                                  width: 8,
                                ),
                                Text(
                                  "Leçons : ${(provider.stepPrograms["videos"] as List).length}",
                                  style: textTheme.displayLarge!.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                verticalDivider(),
                                const SizedBox(
                                  width: 8,
                                ),
                                SvgPicture.asset(
                                  AppIconAssets.browserIcon,
                                  height: 15,
                                  width: 17,
                                  fit: BoxFit.cover,
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Text(
                                  "45 mins",
                                  style: textTheme.displayLarge!.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(word.realize,
                                    style: textTheme.displayLarge),
                                Expanded(
                                    child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      "50%",
                                      style: textTheme.displayMedium!.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: ColorsPallete.orange60,
                                      ),
                                    ),
                                    LinearPercentIndicator(
                                      lineHeight: 15,
                                      backgroundColor: Colors.white,
                                      percent: 0.5,
                                      barRadius: const Radius.circular(8),
                                      progressColor: ColorsPallete.orange60,
                                    )
                                  ],
                                )),
                                Text(word.realize2,
                                    style: textTheme.displayLarge),
                              ],
                            )
                          ],
                        ),
                      ),
                      Column(
                        children: List.generate(
                            10,
                            (index) => Container(
                                margin: const EdgeInsets.symmetric(vertical: 8),
                                child: lessonContainer(
                                    textTheme: textTheme, word: word))),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget verticalDivider() {
    return Container(
      height: 20,
      width: 1,
      color: ColorsPallete.blue80,
    );
  }

  Widget lessonContainer(
      {required TextTheme textTheme, required AppLocalizations word}) {
    return SizedBox(
      height: 104,
      child: Row(
        children: [
          SizedBox(
            width: 104,
            height: 104,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: const VideoWidget(
                defaultImageUrl: "",
                videoId: "",
                isLocked: false,
                canDisplayToFullScreen: true,
                lockIconSize: 25,
              ),
            ),
            // child: Stack(
            //   children: [
            //     ClipRRect(
            //       borderRadius: BorderRadius.circular(8),
            //       child: const CustomCachedImage(
            //         imageUrl: "",
            //       ),
            //     ),
            //     Positioned.fill(
            //       child: Visibility(
            //         visible: true,
            //         child: Container(
            //           decoration: BoxDecoration(
            //               borderRadius: BorderRadius.circular(8),
            //               color: ColorsPallete.blue80.withOpacity(.6)),
            //           child: Center(
            //             child: SvgPicture.asset(AppIconAssets.lockIcon2),
            //           ),
            //         ),
            //       ),
            //     )
            //   ],
            // ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Compétences de l'étape 1",
                    style: textTheme.displayMedium!
                        .copyWith(fontWeight: FontWeight.bold),
                    overflow: TextOverflow.clip,
                  ),
                  Row(
                    children: [
                      Expanded(
                          child: Row(
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                width: 30,
                                child: Checkbox(
                                  value: true,
                                  onChanged: (value) {},
                                  activeColor: ColorsPallete.green60,
                                ),
                              ),
                              Text(
                                word.view,
                                style: textTheme.displaySmall,
                              ),
                            ],
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          Row(
                            children: [
                              SizedBox(
                                width: 30,
                                child: Checkbox(
                                  value: true,
                                  onChanged: (value) {},
                                  activeColor: ColorsPallete.green60,
                                ),
                              ),
                              Text(
                                word.acquired,
                                style: textTheme.displaySmall,
                              ),
                            ],
                          ),
                        ],
                      )),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SizedBox(
                            width: 70,
                            child: IconTextButton(
                              backgroundColor: Colors.transparent,
                              foregroundColor: ColorsPallete.grey60,
                              iconHeight: 15,
                              icon: Image.asset(
                                AppIconAssets.eyeIcon,
                                fit: BoxFit.cover,
                              ),
                              isUpperCase: false,
                              isExpanded: false,
                              textAlign: TextAlign.start,
                              alignment: MainAxisAlignment.start,
                              text: word.form,
                              overflow: TextOverflow.clip,
                              style: textTheme.displaySmall!.copyWith(
                                  fontSize:
                                      MediaQuery.sizeOf(context).width / 35),
                              onPressed: () {},
                              padding: EdgeInsets.zero,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: IconTextButton(
                            backgroundColor: Colors.transparent,
                            foregroundColor: ColorsPallete.grey60,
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
                            overflow: TextOverflow.clip,
                            style: textTheme.displaySmall!.copyWith(
                                fontSize:
                                    MediaQuery.sizeOf(context).width / 35),
                            onPressed: () {},
                            padding: EdgeInsets.zero,
                          ),
                        ),
                        IconTextButton(
                          width: 75,
                          backgroundColor: Colors.transparent,
                          foregroundColor: ColorsPallete.grey60,
                          icon: SvgPicture.asset(
                            AppIconAssets.starIcon,
                            fit: BoxFit.cover,
                            width: 12,
                            height: 12,
                          ),
                          isUpperCase: false,
                          isExpanded: false,
                          textAlign: TextAlign.start,
                          alignment: MainAxisAlignment.start,
                          text: "Favoris",
                          style: textTheme.displaySmall!.copyWith(
                              fontSize: MediaQuery.sizeOf(context).width / 35),
                          onPressed: () {},
                          padding: EdgeInsets.zero,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
