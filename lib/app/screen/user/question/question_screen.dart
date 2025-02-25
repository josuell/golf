import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/app/constants/constant_value.dart';
import 'package:inside_golf_mobile/app/features/user/provider/question_provider.dart';
import 'package:inside_golf_mobile/app/models/question/question_model.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_form/fifth_question_form.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_form/first_question_form.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_form/fourth_question_form.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_form/second_question_form.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_form/third_question_form.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:provider/provider.dart';

class QuestionScreen extends StatefulWidget {
  final QuestionModel questionModel;
  final void Function() onCallback;
  const QuestionScreen({
    super.key,
    required this.questionModel,
    required this.onCallback,
  });

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late ScrollController scrollController = ScrollController();

  int questionIndex = 0;
  bool isValidate = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    TextTheme textTheme = Theme.of(context).textTheme;
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: const TextScaler.linear(.95),
      ),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Consumer<QuestionProvider>(builder: (context, userProvider, _) {
          return LoaderWrapper(
            isLoading: userProvider.isLoading,
            child: AlertDialog(
              insetPadding: const EdgeInsets.all(24),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Center(
                child: Text(
                  word.questionWithParams(questionIndex + 1),
                  textAlign: TextAlign.center,
                  style: textTheme.titleMedium!.copyWith(
                    color: ColorsPallete.blue80,
                  ),
                ),
              ),
              contentPadding: EdgeInsets.zero,
              surfaceTintColor: Colors.white,
              elevation: 0,
              content: SizedBox(
                height: double.maxFinite,
                width: double.maxFinite,
                child: RawScrollbar(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 16,
                    ),
                    child: SingleChildScrollView(
                      controller: scrollController,
                      primary: false,
                      child: currentQuestion(userProvider, widget.questionModel),
                    ),
                  ),
                ),
              ),
              actions: [
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: CustomTextButton(
                    text: questionIndex < ConstantValue.questionNumber - 1 ? word.next : word.send,
                    backgroundColor: nextButtonColorStatus(userProvider),
                    onPressed: () async {
                      setState(() {
                        if (questionIndex < (ConstantValue.questionNumber - 1)) {
                          nextButtonAction(userProvider);
                          _resetScroll();
                        } else {
                          if (activeSendResponseButton(userProvider)) {
                            userProvider.postQuestionResponse().then((value) {
                              _controller.reverse();
                              Navigator.of(context).pop();
                              widget.onCallback();
                            }).onError((error, stackTrace) {
                              DialogUtils.showMessageDialog(
                                context,
                                text: word.unexpectedError,
                                dialogType: DialogType.error,
                              );
                            });
                          }
                        }
                      });
                    },
                  ),
                ),
                const SizedBox(
                  height: 25,
                ),
                Visibility(
                  visible: questionIndex > 0,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: CustomTextButton(
                      text: word.previous,
                      backgroundColor: ColorsPallete.gray40,
                      onPressed: () {
                        setState(() {
                          if (questionIndex > 0) {
                            questionIndex--;
                          }
                          _resetScroll();
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant QuestionScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    _resetScroll();
  }

  void _resetScroll() {
    Future.delayed(const Duration(milliseconds: 500), () {
      if (scrollController.hasClients) {
        scrollController.jumpTo(0);
      }
    });
  }

  void nextButtonAction(QuestionProvider userProvider) {
    if (questionIndex == 0) {
      if (userProvider.objectifResponse > 0) {
        questionIndex++;
      }
    } else if (questionIndex == 1) {
      if (userProvider.trainingDayResponse.isNotEmpty) {
        questionIndex++;
      }
    } else if (questionIndex == 4) {
      if (userProvider.technicResponse.isNotEmpty && userProvider.tacticResponse.isNotEmpty && userProvider.mentalResponse.isNotEmpty) {
        questionIndex++;
      }
    } else {
      questionIndex++;
    }
  }

  Color nextButtonColorStatus(QuestionProvider userProvider) {
    if (questionIndex == 0) {
      if (userProvider.objectifResponse > 0) {
        return ColorsPallete.green60;
      } else {
        return ColorsPallete.gray60;
      }
    } else if (questionIndex == 1) {
      if (userProvider.trainingDayResponse.isNotEmpty) {
        return ColorsPallete.green60;
      } else {
        return ColorsPallete.gray60;
      }
    } else if (questionIndex == 4) {
      if (userProvider.technicResponse.isNotEmpty && userProvider.tacticResponse.isNotEmpty && userProvider.mentalResponse.isNotEmpty) {
        return ColorsPallete.green60;
      } else {
        return ColorsPallete.gray60;
      }
    } else {
      return ColorsPallete.green60;
    }
  }

  bool activeSendResponseButton(QuestionProvider userProvider) {
    return (userProvider.technicResponse.isNotEmpty && userProvider.tacticResponse.isNotEmpty && userProvider.mentalResponse.isNotEmpty);
  }

  Widget currentQuestion(QuestionProvider userProvider, QuestionModel questionModel) {
    List<Widget> questionListScreen = [
      FirstQuestionForm(
        question: questionModel.questionParameters!.section1!.sectionQuestion!,
        objectives: questionModel.objectives!,
        hcp: questionModel.hcp!,
        videoUrl: questionModel.questionParameters!.section1!.sectionVideoUrl,
      ),
      SecondQuestionForm(
        question: questionModel.questionParameters!.section2!.sectionQuestion!,
        trainingDayTime: questionModel.trainingDay!,
        videoUrl: questionModel.questionParameters!.section2!.sectionVideoUrl!,
      ),
      ThirdQuestionForm(
        question: questionModel.questionParameters!.section3!.sectionQuestion!,
        trainingTimeValue: questionModel.trainingTimeValue!,
        trainingDay: questionModel.trainingDay!,
        trainingTimeResponse: userProvider.trainingDayResponse,
        videoUrl: questionModel.questionParameters!.section3!.sectionVideoUrl!,
      ),
      FourthQuestionForm(
        question: questionModel.questionParameters!.section4!.sectionQuestion!,
        videoUrl: questionModel.questionParameters!.section4!.sectionVideoUrl!,
      ),
      FifthQuestionForm(
        question: questionModel.questionParameters!.section5!.sectionQuestion!,
        improvementTechnic: questionModel.improvementTechnic!,
        improvementPhysic: questionModel.improvementPhysic!,
        improvementPhysicValue: questionModel.improvementPhysicValue!,
        improvementTactic: questionModel.improvementTactic!,
        improvementMental: questionModel.improvementMental!,
        videoUrl: questionModel.questionParameters!.section5!.sectionVideoUrl!,
      )
    ];

    return questionListScreen[questionIndex];
  }
}
