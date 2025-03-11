import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_home_provider.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_provider.dart';
import 'package:inside_golf_mobile/app/screen/testing/course/course_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/physics_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/practice_home_screen.dart';
import 'package:inside_golf_mobile/app/widgets/dialog/message_dialog.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_model.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_view.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:inside_golf_mobile/utils/dialog_utils.dart';
import 'package:provider/provider.dart';

class TestingHomeScreen extends StatefulWidget {
  const TestingHomeScreen({super.key});

  @override
  State<TestingHomeScreen> createState() => _TestingHomeScreenState();
}

class _TestingHomeScreenState extends State<TestingHomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  Future<void> getData() async {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      TestingHomeProvider provider = Provider.of<TestingHomeProvider>(context, listen: false);
      await provider.getTestingHomeData(context);
    });
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    getData();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer<TestingHomeProvider>(builder: (context, provider, _) {
      SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
        if (provider.hasError) {
          provider.setErrorState(false);
          DialogUtils.showMessageDialog(
            context,
            text: word.unexpectedError,
            dialogType: DialogType.error,
            primaryButtonColor: ColorsPallete.green60,
            secondaryButtonText: word.no,
            primaryButtonAction: (ctx) {
              getData();
            },
          );
        }
      });
      return Scaffold(
        // resizeToAvoidBottomInset: false,
        backgroundColor: ColorsPallete.white,
        body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light,
          child: Consumer<TestingProvider>(
            builder: (context, testingProvider, _) {
              return CustomTabView(
                controller: _tabController,
                items: [
                  TabItem(
                    text: word.practice,
                    widget: const PracticeHomeScreen(),
                  ),
                  TabItem(
                    text: word.course,
                    widget: const CourseHomeScreen(),
                  ),
                  TabItem(
                    text: word.physical,
                    widget: const PhysicsHomeScreen(),
                  ),
                ],
              );
            },
          ),
        ),
      );
    });
  }
}
