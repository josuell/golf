import 'package:inside_golf_mobile/app/screen/testing/models/tube_chart_model.dart';

class PracticeConstantData {
  static final List<TubeChartModel> dataValues = [
    TubeChartModel(
      value: 15,
      xDownLabel: "30m\n-\n50m ",
      xUpLabel: -2,
      index: "hcp",
    ),
    TubeChartModel(
      value: 30,
      xDownLabel: "50m\n-\n70m ",
      xUpLabel: -2,
      index: "hcp",
    ),
    TubeChartModel(
      value: 5,
      xDownLabel: "30m\n-\n50m ",
      xUpLabel: -2,
      index: "hcp",
    ),
    TubeChartModel(
      value: 2,
      xDownLabel: "30m\n-\n50m ",
      xUpLabel: -2,
      index: "hcp",
    ),
    TubeChartModel(
      value: 16,
      xDownLabel: "30m\n-\n50m ",
      xUpLabel: -2,
      index: "hcp",
    ),
    TubeChartModel(
      value: 18,
      xDownLabel: "30m\n-\n50m ",
      xUpLabel: -2,
      index: "hcp",
    ),
    TubeChartModel(
      value: 28,
      xDownLabel: "30m\n-\n50m ",
      xUpLabel: -2,
      index: "hcp",
    ),
    TubeChartModel(
      value: 2,
      xDownLabel: "30m\n-\n50m ",
      xUpLabel: -2,
      index: "hcp",
    ),
  ];

  static final List<int> referenceValues = [0, 5, 10, 15, 20, 25, 30];

  final maxYAxisValue = 36;
  final minYAxisValue = -7;
}
