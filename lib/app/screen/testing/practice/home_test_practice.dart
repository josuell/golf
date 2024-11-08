import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/starting_test_practice_screen.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../models/testing/test_model.dart';
import '../../../widgets/bar/custom_app_bar.dart';

class HomeTestPractice extends StatefulWidget {
  final List<TestModel> testType;
  const HomeTestPractice(this.testType,{super.key});

  @override
  State<HomeTestPractice> createState() => _HomeTestPracticeState();
}

class _HomeTestPracticeState extends State<HomeTestPractice> {
  late List<TestModel> testType;

  @override
  void initState() {
    super.initState();
    testType = widget.testType;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 13.0),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: const CustomAppBar(
                    // isWhite: true,
                    title: "Choisissez votre test",
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top:60.0,left: 8,right: 8),
              child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 5.0,
                    mainAxisSpacing: 5.0,
                  ),
                  shrinkWrap: true,
                  itemCount: testType.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: InkWell(
                        onTap: (){
                          pushScreenWithNavBar(context,StartingTestPracticeScreen(testType[index]));
                        },
                        child: Container(
                          height: 130,
                          width: 358,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: ColorsPallete.blue80),

                          ),
                          child: Column(
                            children: [
                              Expanded(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Image.asset('assets/images/putter-2.png'),
                                     Padding(
                                      padding: const EdgeInsets.only(bottom: 8.0),
                                      child: Center(
                                        child: Text(
                                          testType[index].name,
                                          maxLines: 2,
                                          textAlign: TextAlign.center,
                                          softWrap: true,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              wordSpacing: 2.0,
                                              color: ColorsPallete.blue80, fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
            )
          ],
        ),
      ),
    );
  }
}
