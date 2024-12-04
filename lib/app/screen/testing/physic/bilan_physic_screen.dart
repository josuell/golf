import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/screen/testing/physic/speed_balance_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/booster_page.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/evaluated_physic.dart';
import 'package:inside_golf_mobile/app/widgets/slider/slider_progression.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../../utils/common.dart';
import '../../../widgets/avatar/network_circle_avatar.dart';
import '../../../widgets/bar/custom_app_bar.dart';

class BilanPhysicScreen extends StatefulWidget {
  final String title;
  final int totalHcpLevel;
  final bool isVitesse;

  const BilanPhysicScreen({required this.title, required this.totalHcpLevel, required this.isVitesse, super.key});

  @override
  State<BilanPhysicScreen> createState() => _BilanPhysicScreenState();
}

class _BilanPhysicScreenState extends State<BilanPhysicScreen> {
  int totalHcp = 0;

  @override
  void initState() {
    super.initState();
    totalHcp = widget.totalHcpLevel;
  }

  @override
  Widget build(BuildContext context) {
  TextTheme textTheme = Theme.of(context).textTheme;
  AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
          child: Column(
                  children: [
          SizedBox(
            width: MediaQuery.of(context).size.width,
            child: CustomAppBar(
              title: widget.title,
            ),
          ),
          const Gap(24),
          Expanded(
            child: Container(
              color: ColorsPallete.blue80,
              child:  Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListTile(
                          title: Text('Conseil du pro',style: textTheme.displayLarge!.copyWith(fontWeight: FontWeight.bold),),
                          subtitle: Text(
                              "Vous êtes un joueur souple, cependant vous pourrez améliorer certaine rotation....",style: textTheme.displaySmall!,maxLines: 2,overflow: TextOverflow.ellipsis,),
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
                    const SliderProgression(45, 3),
                    ListView.builder(
                      itemCount: 4,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (BuildContext context, int index) {
                        return  Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: EvaluatedPhysic(index+1, "resultat")
                        );
                      },
                    )
                  ],
                ),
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
                )),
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
                        SliderProgression(45, totalHcp),
                        (widget.isVitesse)
                            ? const SpeedBalanceScreen()
                            : ListView.builder(
                                itemCount: 4,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) {
                                  return Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 16.0), child: EvaluatedPhysic(index + 1, "resultat"));
                                },
                              )
                      ],
                    ),
                  ),
                ),
                const Visibility(
                  visible: false,
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: BoosterPage(
                      nameTest: '',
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
