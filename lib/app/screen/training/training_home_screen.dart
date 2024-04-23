import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:inside_golf_mobile/app/features/user/provider/user_provider.dart';
import 'package:inside_golf_mobile/app/screen/user/question/question_screen.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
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
    return Consumer<UserProvider>(builder: (context, userProvider, _) {
      showQuestionDialog(userProvider);
      return LoaderWrapper(
        isLoading: userProvider.isLoading,
        child: const Scaffold(
          body: Center(
            child: Text("Training screen"),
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
