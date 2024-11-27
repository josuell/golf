import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/features/testing/provider/testing_provider.dart';
import 'package:inside_golf_mobile/app/screen/testing/practice/starting_test_practice_screen.dart';
import 'package:inside_golf_mobile/app/widgets/loader/loader_wrapper.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../../utils/common.dart';
import '../../../../utils/dialog_utils.dart';
import '../../../constants/practice_constants.dart';
import '../../../models/testing/test_model.dart';
import '../../../widgets/bar/custom_app_bar.dart';
import '../../../widgets/dialog/message_dialog.dart';

class HomeTestPractice extends StatefulWidget {
  const HomeTestPractice({super.key});

  @override
  State<HomeTestPractice> createState() => _HomeTestPracticeState();
}

class _HomeTestPracticeState extends State<HomeTestPractice> {
  late List<TestModel> testType;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      TestingProvider provider = Provider.of(context, listen: false);
      provider.getPracticeHomeList();
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
        appBar: AppBar(
          toolbarHeight: 0,
        ),
        body: Consumer<TestingProvider>(
          builder: (
            BuildContext context,
            TestingProvider testingProvider,
            Widget? child,
          ) {
            SchedulerBinding.instance.addPostFrameCallback(
              (timeStamp) {
                if (testingProvider.hasError) {
                  testingProvider.resetErrorValue();
                  DialogUtils.showMessageDialog(
                    context,
                    text: word.taskUnresolved,
                    dialogType: DialogType.error,
                    primaryButtonText: word.ok,
                    autoCloseOnPrimaryButtonClicked: true,
                  );
                }
              },
            );
            return LoaderWrapper(
              isLoading: testingProvider.isLoading,
              child: SafeArea(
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
                          child: CustomAppBar(
                            // isWhite: true,
                            title: word.chooseYourTest,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 60.0, left: 8, right: 8),
                      child: GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 5.0,
                            mainAxisSpacing: 5.0,
                            mainAxisExtent: 130,
                          ),
                          shrinkWrap: true,
                          itemCount: testingProvider.practiceHomeList.length,
                          itemBuilder: (BuildContext context, int index) {
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border:
                                      Border.all(color: ColorsPallete.blue80),
                                ),
                                child: InkWell(
                                  onTap: () {
                                    testingProvider.gameId = index;
                                    if (index == PracticeConstants.drivingId) {
                                      testingProvider.isTeeShot = true;
                                    }
                                    redirectOnTest(
                                        testingProvider
                                            .practiceHomeList[index].link,
                                        testingProvider
                                            .practiceHomeList[index].icon);
                                  },
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: SizedBox(
                                            height: 75,
                                            width: 75,
                                            child: Image.network(testingProvider
                                                .practiceHomeList[index].icon)),
                                      ),
                                      Center(
                                        child: Text(
                                          testingProvider
                                              .practiceHomeList[index].title,
                                          maxLines: 2,
                                          textAlign: TextAlign.center,
                                          softWrap: true,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              wordSpacing: 2.0,
                                              color: ColorsPallete.blue80,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      const Gap(10),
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
          },
        ));
  }

  redirectOnTest(String testType, String urlImage) async {
    var provider = Provider.of<TestingProvider>(context, listen: false);
    await provider.getTest(testType);
    if (provider.executedTest != null) {
      provider.executedTest?.nameTest = testType;
      pushWithoutNavBar(
          context,
          MaterialPageRoute(
              builder: (_) =>
                  StartingTestPracticeScreen(provider.executedTest!)));
    }
  }
}
