import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/screen/testing/course/course_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/physics/physics_home_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/practice_home_screen.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_model.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_view.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class TestingHomeScreen extends StatefulWidget {
  const TestingHomeScreen({super.key});

  @override
  State<TestingHomeScreen> createState() => _TestingHomeScreenState();
}

class _TestingHomeScreenState extends State<TestingHomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: ColorsPallete.blue80,
      body: Stack(
        children: [
          Positioned.fill(
            child: Column(
              children: [
                const SizedBox(
                  height: 425,
                ),
                Expanded(
                  child: Container(
                    height: double.maxFinite,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Positioned.fill(
            child: CustomTabView(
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
            ),
          ),
        ],
      ),
    );
  }
}
