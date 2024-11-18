import 'package:inside_golf_mobile/app/models/testing/test_model.dart';

import '../../../../models/testing/putting_model.dart';
import '../../../../models/testing/bunker_model.dart';
import '../../../../models/testing/chipping_model.dart';
import '../../../../models/testing/level_model.dart';
import '../../../../models/testing/exercise_model.dart';
import '../../../../models/testing/mise_en_jeu_model.dart';
import '../../../../models/testing/option_model.dart';
import '../../../../models/testing/situation_model.dart';
import '../../../../models/testing/swing_model.dart';
import '../../../../models/testing/type_exercise_model.dart';
import '../../../../models/testing/type_question_model.dart';
import '../../../../models/testing/wedging_model.dart';

class TestData{
  static final List<TestModel> testing = [
    PuttingModel(
        "Test putting",[],[]
    ),
    ChippingModel(
        "Test chipping",[],[],
        countTour: 4),
    BunkerModel(
        "Test bunker",[],[]
    ),
    WedgingModel(
        "Test wedging",[],[]
    ),
    SwingModel(
        "Test swing",[],[]
    ),
    MiseEnJeuModel(
        "Test driving",[],[]),
  ];
 /* static final List<TestModel> testing = [
    PuttingModel(
        "Test putting",
        TypeExerciseModel(
            ExerciseModel(
                "Connaissez vous votre niveau de jeu au Putting?",
                [
                  TypeQuestionModel(1, '1. Choisir un test'),
                  TypeQuestionModel(1, '2. Réaliser et noter vos scores en quelques instant'),
                  TypeQuestionModel(1, '3. Profitez des corrections personnalisés'),
                  TypeQuestionModel(1, '4. Votre test sera visible sur l\'ecran d\'accueil practice '),
                ],
                false),
            [
              OptionModel("Distance", "url", situations: [
                SituationModel("1M",
                    situationType: ["plat", "pentes"],
                    distance: List<int>.generate(10, (index) => (index + 1) * 10),
                    level: [
                      LevelModel("0"),
                      LevelModel("1"),
                      LevelModel("2"),
                    ]),
                SituationModel("3M",
                    situationType: ["plat", "pentes"],
                    distance: List<int>.generate(10, (index) => (index + 1) * 10),
                    level: [
                      LevelModel("0"),
                      LevelModel("1"),
                      LevelModel("2"),
                    ]),
                SituationModel("Pentes",
                    situationType: ["pentes"],
                    distance: List<int>.generate(10, (index) => (index + 1) * 10),
                    level: [
                      LevelModel("0"),
                      LevelModel("1"),
                      LevelModel("2"),
                      LevelModel("4"),
                    ]),
              ]),
              OptionModel(
                "Circuit 9T ou 18T sur un green",
                "url",
                situations: [
                  SituationModel("Circuit 9T",
                      situationType: ["plat", "pentes"],
                      distance: List<int>.generate(10, (index) => (index + 1) * 10),
                      level: [
                        LevelModel("0"),
                        LevelModel("1"),
                        LevelModel("2"),
                      ]),
                  SituationModel("Circuit 18T",
                      situationType: ["plat", "pentes"],
                      distance: List<int>.generate(10, (index) => (index + 1) * 10),
                      level: [
                        LevelModel("0"),
                        LevelModel("1"),
                        LevelModel("2"),
                      ]),
                ],
              ),
              OptionModel("Stroke gained", "url"),
            ])),
    ChippingModel(
        "Test chipping",
        TypeExerciseModel(
            ExerciseModel(
                "Connaissez vous votre niveau de jeu au Chipping?",
                [
                  TypeQuestionModel(1, '1. Choisir un test'),
                  TypeQuestionModel(1, '2. Réaliser et noter vos scores en quelques instants'),
                  TypeQuestionModel(1, '3. Votre niveau de jeu s’affichera pour ensuite être présent sur l’écran d’accueil.'),
                  TypeQuestionModel(1, '4. 2 moyens de vous tester : '),
                ],
                false),
            [
              OptionModel("Test chip roulé", "url", situations: [
                SituationModel("10 M",
                    situationType: ["rough", "fairway"],
                    distance: List<int>.generate(10, (index) => (index + 1) * 10),
                    level: [
                      LevelModel("0"),
                      LevelModel("1"),
                      LevelModel("2"),
                    ]),
                SituationModel("15 M",
                    situationType: ["rough", "fairway"],
                    distance: List<int>.generate(10, (index) => (index + 1) * 10),
                    level: [
                      LevelModel("0"),
                      LevelModel("1"),
                      LevelModel("2"),
                    ]),
                SituationModel("30 M",
                    situationType: ["rough", "fairway"],
                    distance: List<int>.generate(10, (index) => (index + 1) * 10),
                    level: [
                      LevelModel("0"),
                      LevelModel("1"),
                      LevelModel("2"),
                    ]),
              ]),
              OptionModel("Test chip levé", "url", situations: [
                SituationModel("10 M",
                    situationType: ["rough", "fairway"],
                    distance: List<int>.generate(10, (index) => (index + 1) * 10),
                    level: [
                      LevelModel("0"),
                      LevelModel("1"),
                      LevelModel("2"),
                    ]),
                SituationModel("15 M",
                    situationType: ["rough", "fairway"],
                    distance: List<int>.generate(10, (index) => (index + 1) * 10),
                    level: [
                      LevelModel("0"),
                      LevelModel("1"),
                      LevelModel("2"),
                    ]),
                SituationModel("30 M",
                    situationType: ["rough", "fairway"],
                    distance: List<int>.generate(10, (index) => (index + 1) * 10),
                    level: [
                      LevelModel("0"),
                      LevelModel("1"),
                      LevelModel("2"),
                    ]),
              ]),
              OptionModel("Test chip lobé", "url", situations: [
                SituationModel("10 M",
                    situationType: ["rough", "fairway"],
                    distance: List<int>.generate(10, (index) => (index + 1) * 10),
                    level: [
                      LevelModel("0"),
                      LevelModel("1"),
                      LevelModel("2"),
                    ]),
                SituationModel("15 M",
                    situationType: ["rough", "fairway"],
                    distance: List<int>.generate(10, (index) => (index + 1) * 10),
                    level: [
                      LevelModel("0"),
                      LevelModel("1"),
                      LevelModel("2"),
                    ]),
                SituationModel("30 M",
                    situationType: ["rough", "fairway"],
                    distance: List<int>.generate(10, (index) => (index + 1) * 10),
                    level: [
                      LevelModel("0"),
                      LevelModel("1"),
                      LevelModel("2"),
                    ]),
              ]),
              OptionModel(
                "Circuit 9 trous",
                "url",
                situations: [
                  SituationModel("Circuit 9T",
                      situationType: ["rough", "fairway"],
                      distance: List<int>.generate(10, (index) => (index + 1) * 10),
                      nbTour: 4,
                      level: [
                        LevelModel("0"),
                        LevelModel("1"),
                        LevelModel("2"),
                      ]),
                ],
              ),
            ]),
        countTour: 4),
    BunkerModel(
      "Test bunker",
      TypeExerciseModel(
          ExerciseModel(
              "Connaissez vous votre niveau de jeu au Bunker?",
              [
                TypeQuestionModel(1, '1. Choisir un test'),
                TypeQuestionModel(1, '2. Réaliser et noter vos scores en quelques instants'),
                TypeQuestionModel(1, '3. Votre niveau de jeu s’affichera pour ensuite être présent sur l’écran d’accueil.'),
                TypeQuestionModel(1, '4. 2 moyens de vous tester : '),
              ],
              false),
          [
            OptionModel("Test bunker", "url", situations: [
              SituationModel("10 M",
                  situationType: ["plat", "pente"],
                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                  level: [
                    LevelModel("0"),
                    LevelModel("1"),
                    LevelModel("2"),
                  ]),
              SituationModel("15 M",
                  situationType: ["plat", "pente"],
                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                  level: [
                    LevelModel("0"),
                    LevelModel("1"),
                    LevelModel("2"),
                  ]),
              SituationModel("30 M",
                  situationType: ["plat", "pente"],
                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                  level: [
                    LevelModel("0"),
                    LevelModel("1"),
                    LevelModel("2"),
                  ]),
            ]),
          ]),
    ),
    WedgingModel(
      "Test wedging",
      TypeExerciseModel(
          ExerciseModel(
              "Connaissez vous votre niveau de jeu au Wedging?",
              [
                TypeQuestionModel(1, '1. Choisir un test'),
                TypeQuestionModel(1, '2. Réaliser et noter vos scores en quelques instants'),
                TypeQuestionModel(1, '3. Votre niveau de jeu s’affichera pour ensuite être présent sur l’écran d’accueil.'),
                TypeQuestionModel(1, '4. 2 moyens de vous tester : '),
              ],
              false),
          [
            OptionModel("Test de wedging entre 30m et 50 M", "url", situations: [
              SituationModel("30 M",
                  situationType: ["rough", "fairway"],
                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                  level: [
                    LevelModel("0"),
                    LevelModel("1"),
                    LevelModel("2"),
                  ]),
              SituationModel("40 M",
                  situationType: ["rough", "fairway"],
                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                  level: [
                    LevelModel("0"),
                    LevelModel("1"),
                    LevelModel("2"),
                  ]),
              SituationModel("50 M",
                  situationType: ["rough", "fairway"],
                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                  level: [
                    LevelModel("0"),
                    LevelModel("1"),
                    LevelModel("2"),
                  ]),
            ]),
            OptionModel("Test de wedging variation distance", "url", situations: [
              SituationModel("Test de 50m à 70M",
                  situationType: ["rough", "fairway"],
                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                  level: [
                    LevelModel("0"),
                    LevelModel("1"),
                    LevelModel("2"),
                  ]),
              SituationModel("Test de 70 à 90M",
                  situationType: ["rough", "fairway"],
                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                  level: [
                    LevelModel("0"),
                    LevelModel("1"),
                    LevelModel("2"),
                  ]),
              SituationModel("70 M",
                  situationType: ["rough", "fairway"],
                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                  level: [
                    LevelModel("0"),
                    LevelModel("1"),
                    LevelModel("2"),
                  ]),
            ]),
          ]),
    ),
    SwingModel(
      "Test swing",
      TypeExerciseModel(
          ExerciseModel(
              "Connaissez vous votre niveau de jeu au Swing fer?",
              [
                TypeQuestionModel(1, '1. Choisir un test'),
                TypeQuestionModel(1, '2. Réaliser et noter vos scores en quelques instants'),
                TypeQuestionModel(1, '3. Votre niveau de jeu s’affichera pour ensuite être présent sur l’écran d’accueil.'),
              ],
              false),
          [
            OptionModel("Test de variation de distance : 100m -200m", "url", situations: [
              SituationModel("test 1",
                  situationType: ["rough", "fairway"],
                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                  level: [
                    LevelModel("0"),
                    LevelModel("1"),
                    LevelModel("2"),
                  ]),
              SituationModel("test 2",
                  situationType: ["rough", "fairway"],
                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                  level: [
                    LevelModel("0"),
                    LevelModel("1"),
                    LevelModel("2"),
                  ]),
              SituationModel("test 3",
                  situationType: ["rough", "fairway"],
                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                  level: [
                    LevelModel("0"),
                    LevelModel("1"),
                    LevelModel("2"),
                  ]),
            ]),
            OptionModel("Test en fixant une distance sur 10 balles", "url", situations: [
              SituationModel("100 M",
                  situationType: ["rough", "fairway"],
                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                  level: [
                    LevelModel("0"),
                    LevelModel("1"),
                    LevelModel("2"),
                  ]),
              SituationModel("105 M",
                  situationType: ["rough", "fairway"],
                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                  level: [
                    LevelModel("0"),
                    LevelModel("1"),
                    LevelModel("2"),
                  ]),
              SituationModel("110 M",
                  situationType: ["rough", "fairway"],
                  distance: List<int>.generate(10, (index) => (index + 1) * 10),
                  level: [
                    LevelModel("0"),
                    LevelModel("1"),
                    LevelModel("2"),
                  ]),
            ]),
          ]),
    ),
    MiseEnJeuModel(
        "Test driving",
        TypeExerciseModel(
            ExerciseModel(
                "Connaissez vous votre niveau de jeu au Putting?",
                [
                  TypeQuestionModel(1, '1. Choisir un test'),
                  TypeQuestionModel(1, '2. Réaliser et noter vos scores en quelques instants'),
                  TypeQuestionModel(1, '3. Votre niveau de jeu s’affichera pour ensuite être présent sur l’écran d’accueil.'),
                  TypeQuestionModel(1, ' 2 moyens de vous tester :'),
                  TypeQuestionModel(4, '. Test de votre Hcp '),
                  TypeQuestionModel(4, '. Test stroke-gained ( voir la vidéo explications )'),
                ],
                true),
            [
              OptionModel("Démarrer le teste mise en jeu", "url", situations: [
                SituationModel("test driver", level: [
                  LevelModel("0"),
                  LevelModel("1"),
                  LevelModel("2"),
                ]),
              ])
            ])),
  ];*/
}