import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/speed_balance_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/booster_page.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/evaluated_physic.dart';
import 'package:inside_golf_mobile/app/widgets/slider/slider_progression.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:provider/provider.dart';

import '../../../../utils/common.dart';
import '../../../features/testing/provider/physic_test_provider.dart';
import '../../../models/testing/physic/test_step.dart';
import '../../../widgets/avatar/network_circle_avatar.dart';
import '../../../widgets/bar/custom_app_bar.dart';

class PhysicReportScreen extends StatefulWidget {
  final String title;
  final List<String> totalHcpLevel;
  final bool isVitesse;

  const PhysicReportScreen(
      {required this.title,
      required this.totalHcpLevel,
      required this.isVitesse,
      super.key});

  @override
  State<PhysicReportScreen> createState() => _PhysicReportScreenState();
}

class _PhysicReportScreenState extends State<PhysicReportScreen> {
  List<String> totalHcp = [];
  List<TestStep> testSteps = [];
  double averageSteps = 0;

  @override
  void initState() {
    super.initState();
    PhysicTestProvider provider = Provider.of<PhysicTestProvider>(context, listen: false);
    totalHcp = widget.totalHcpLevel;
    testSteps = provider.stepList;
    print(" first ${testSteps[0]}");
    print(" all ${testSteps}");
    averageSteps =
        testSteps.fold(0.0, (sum, step) => sum + step.score!) / testSteps.length;
  }

  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
      body: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.dark,
          child: SafeArea(
              child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: CustomAppBar(
                    title: widget.title,
                  ),
                ),
                const Gap(24),
                Container(
                  color: ColorsPallete.blue80,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ListTile(
                              title: Text(
                                'Conseil du pro',
                                style: textTheme.displayLarge!
                                    .copyWith(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Text(
                                "Vous êtes un joueur souple, cependant vous pourrez améliorer certaine rotation....",
                                style: textTheme.displaySmall!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              leading: const Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  NetworkCircleAvatar(
                                    size: 37,
                                    borderColor: ColorsPallete.blue80,
                                    imageUrl: "",
                                  ),
                                  Text("Tamby")
                                ],
                              ),
                            ),
                          ),
                        ),
                        const Gap(32),
                        SliderProgression(averageSteps, totalHcp),
                        const Gap(16),
                        (widget.isVitesse)
                            ? const SpeedBalanceScreen()
                            : ListView.builder(
                                itemCount: testSteps.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) {
                                  return Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                                      child: EvaluatedPhysic(test: testSteps[index]));
                                },
                              )
                      ],
                    ),
                  ),
                ),
                Visibility(
                  visible: false,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: BoosterPage(
                      suggestionMessage: word.subscriptionApp,
                      recommendations: null,
                    ),
                  ),
                ),
              ],
            ),
          ))),
    );
  }
}
