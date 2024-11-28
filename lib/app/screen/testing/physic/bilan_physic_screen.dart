import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/booster_page.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/evaluated_physic.dart';
import 'package:inside_golf_mobile/app/widgets/slider/slider_progression.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

import '../../../widgets/avatar/network_circle_avatar.dart';
import '../../../widgets/bar/custom_app_bar.dart';

class BilanPhysicScreen extends StatefulWidget {
  final String title;

  const BilanPhysicScreen(this.title, {super.key});

  @override
  State<BilanPhysicScreen> createState() => _BilanPhysicScreenState();
}

class _BilanPhysicScreenState extends State<BilanPhysicScreen> {
  @override
  Widget build(BuildContext context) {
  TextTheme textTheme = Theme.of(context).textTheme;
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
                    const SliderProgression(45, 3),
                    /*todo : boucle un nom de test et appel evaluated_physic*/
                    const Row(
                      children: [
                        Expanded(child: Padding(
                          padding: EdgeInsets.all(10.0),
                          child: EvaluatedPhysic(1,"Test "),
                        )),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: BoosterPage(recommandations: null, nameTest: '',),
          ),
                  ],
                )),
    );
  }
}
