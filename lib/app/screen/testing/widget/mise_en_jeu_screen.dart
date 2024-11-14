import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:inside_golf_mobile/app/models/testing/type_question_model.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/index_screen.dart';
import 'package:inside_golf_mobile/app/screen/testing/widget/point_mis_en_jeu_screen.dart';

import '../../../../core/theme/color_pallete.dart';
import '../../../widgets/button/custom_button.dart';
import 'expansion_tile_question.dart';

class MiseEnJeuScreen extends StatefulWidget {
  const MiseEnJeuScreen({super.key});

  @override
  State<MiseEnJeuScreen> createState() => _MiseEnJeuScreenState();
}

class _MiseEnJeuScreenState extends State<MiseEnJeuScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorsPallete.blue80,
      child: Column(
        children: [
          ExpansionTileQuestion(
              "Connaissez vous votre niveau de jeu au Putting?", [
            TypeQuestionModel(1, '1. Choisir un test'),
            TypeQuestionModel(2,
                '2. Réaliser et noter vos scores en quelques instant'),
            TypeQuestionModel(
                1, '3. Profitez des corrections personnalisés'),
            TypeQuestionModel(4,
                '4. Votre test sera visible sur l\'ecran d\'accueil practice '),
          ]),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: IndexScreen(),
          ),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: PointMisEnJeuScreen(),
          ),
          const Gap(9),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CustomButton(
                backgroundColor: ColorsPallete.green80,
                borderColor: Colors.transparent,
                text: Text(
                  "Démarrer".toUpperCase(),
                  style: Theme.of(context).textTheme.displayLarge!.copyWith(color: Colors.white,fontWeight: FontWeight.bold),
                ),
                onPressed: (){}),
          ),
          const Gap(8.5)
        ],
      ),
    );
  }
}
