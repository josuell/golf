import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/models/testing/practice/boost_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/speed_balance_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/booster_page.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/evaluated_physic.dart';
import 'package:inside_golf_mobile/app/widgets/slider/slider_progression.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:provider/provider.dart';

import '../../../../utils/common.dart';
import '../../../features/testing/provider/physic_testing_provider.dart';
import '../../../models/testing/physic/physic_report.dart';
import '../../../models/testing/physic/test_step.dart';
import '../../../widgets/avatar/network_circle_avatar.dart';
import '../../../widgets/bar/custom_app_bar.dart';

class PhysicReportScreen extends StatefulWidget {
  final String title;
  final List<String> totalHcpLevel;
  final bool isSpeed;

  const PhysicReportScreen(
      {required this.title,
      required this.totalHcpLevel,
      required this.isSpeed,
      super.key});

  @override
  State<PhysicReportScreen> createState() => _PhysicReportScreenState();
}

class _PhysicReportScreenState extends State<PhysicReportScreen> {
  List<String> totalHcp = [];
  late PhysicTestingProvider provider;
  late PhysicReport physicReport;
  BoostModel? boostModel;

  @override
  void initState() {
    super.initState();
    provider = Provider.of<PhysicTestingProvider>(context, listen: false);
    totalHcp = widget.totalHcpLevel;
    physicReport = provider.physicReport!;
    boostModel = BoostModel(recommendation: physicReport.recommendation);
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
                _buildAppBar(context),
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
                                word.proAdvice,
                                style: textTheme.displayLarge!
                                    .copyWith(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Text(
                                physicReport.proTips.tips,
                                style: textTheme.displaySmall!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              leading: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _profileImage(physicReport.proTips.imageUrl),
                                  Text(physicReport.proTips.name)
                                ],
                              ),
                            ),
                          ),
                        ),
                        const Gap(32),
                        _buildSliderProgression(textTheme),
                        const Gap(16),
                        (widget.isSpeed) ? const SpeedBalanceScreen() : buildReportList()
                      ],
                    ),
                  ),
                ),
                Visibility(
                  visible: boostModel!=null,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: BoosterPage(
                      suggestionMessage: word.subscriptionApp,
                      recommendations: boostModel,
                    ),
                  ),
                ),
              ],
            ),
          ))),
    );
  }

  Padding _buildSliderProgression(TextTheme textTheme) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center
        ,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text("0%", style: textTheme.labelSmall!.copyWith(color: Colors.white)),
          Expanded(child: SliderProgression(physicReport.reportAverageInPercent, totalHcp),),
          Text("100%", style: textTheme.labelSmall!.copyWith(color: Colors.white)),
        ],
      ),
    );
  }

  SizedBox _buildAppBar(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: CustomAppBar(
        title: widget.title,
      ),
    );
  }

  NetworkCircleAvatar _profileImage(String imageUrl) {
    return NetworkCircleAvatar(
      size: 37,
      borderColor: ColorsPallete.blue80,
      imageUrl: imageUrl,
    );
  }

  ListView buildReportList() {
    List<TestStep> testSteps = physicReport.casesResult;
    return ListView.builder(
      itemCount: testSteps.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: EvaluatedPhysic(test: testSteps[index]));
      },
    );
  }
}
