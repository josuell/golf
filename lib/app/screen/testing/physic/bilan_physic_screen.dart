import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/speed_balance_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/booster_page.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/evaluated_physic.dart';
import 'package:inside_golf_mobile/app/widgets/slider/slider_progression.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../../utils/common.dart';
import '../../../models/testing/physic/test_step.dart';
import '../../../widgets/avatar/network_circle_avatar.dart';
import '../../../widgets/bar/custom_app_bar.dart';

class BilanPhysicScreen extends StatefulWidget {
  final String title;
  final List<String> totalHcpLevel;
  final List<TestStep>? allSteps;
  final bool isVitesse;

  const BilanPhysicScreen({required this.title, required this.totalHcpLevel, required this.isVitesse,this.allSteps, super.key});

  @override
  State<BilanPhysicScreen> createState() => _BilanPhysicScreenState();
}

class _BilanPhysicScreenState extends State<BilanPhysicScreen> {
  List<String> totalHcp = [];
  List<TestStep> steps = [];
double averageSteps =0;
  @override
  void initState() {
    super.initState();
    totalHcp = widget.totalHcpLevel;
    if(widget.allSteps!=null) {
      steps = widget.allSteps!;
    }
    averageSteps = steps.fold(0.0, (sum, step) => sum + step.score)/steps.length;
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
                                style: textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),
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
                                itemCount: steps.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) {
                                  return Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 8.0), child: EvaluatedPhysic(test:steps[index]));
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
                    child: BoosterPage(suggestionMessage: word.subscriptionApp, recommendations: null,),
                  ),
                ),
                            ],
                          ),
              ))),
    );
  }
}
