import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_provider.dart';
import 'package:inside_golf_mobile/app/screen/testing/course/course_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/physics/physics_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/practice_home_screen.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_model.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_view.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class TestingHomeScreen extends StatefulWidget {
  const TestingHomeScreen({super.key});

  @override
  State<TestingHomeScreen> createState() => _TestingHomeScreenState();
}

class _TestingHomeScreenState extends State<TestingHomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Future<void> getData() async {
  //   TestingProvider testingProvider = Provider.of<TestingProvider>(context, listen: false);
  // }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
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
  }
}
