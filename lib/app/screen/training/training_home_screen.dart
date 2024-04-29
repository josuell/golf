import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/training/widget/program_card.dart';
import 'package:inside_golf_mobile/app/features/user/provider/user_provider.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_screen.dart';
import 'package:inside_golf_mobile/app/widgets/button/custom_text_button.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:inside_golf_mobile/app/widgets/search_text_field/search_text_field.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:provider/provider.dart';

class TrainingHomeScreen extends StatefulWidget {
  const TrainingHomeScreen({super.key});

  @override
  State<TrainingHomeScreen> createState() => _TrainingHomeScreenState();
}

class _TrainingHomeScreenState extends State<TrainingHomeScreen> {
  bool isQuestionOnScreen = false;

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Consumer<UserProvider>(builder: (context, userProvider, _) {
      showQuestionDialog(userProvider);
      return LoaderWrapper(
        isLoading: userProvider.isLoading,
        child: Scaffold(
          body: Container(
            padding: const EdgeInsets.symmetric(vertical: 36.0),
            decoration: const BoxDecoration(color: ColorsPallete.blue80),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SearchTextField(
                      hintText: 'Trouve ton programme / ta séance'),
                  const SizedBox(
                    height: 29.0,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Tous nos programmes',
                        style: textTheme.headlineSmall!.copyWith(
                            color: ColorsPallete.white,
                            fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(
                        width: 24,
                      ),
                      Expanded(
                          child: CustomTextButton(
                        text: 'Voir',
                        onPressed: () {},
                        backgroundColor: ColorsPallete.white,
                        foregroundColor: ColorsPallete.green60,
                      )),
                    ],
                  ),
                  const SizedBox(
                    height: 21,
                  ),
                  ProgramCard()
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  void showQuestionDialog(UserProvider userProvider) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (userProvider.questionModel != null &&
          !isQuestionOnScreen &&
          !userProvider.questionModel!.isAnsweredQuestion!) {
        isQuestionOnScreen = true;
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => QuestionScreen(
            questionModel: userProvider.questionModel!,
          ),
        );
      }
    });
  }
}
