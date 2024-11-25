import 'package:flutter/cupertino.dart';
import 'package:inside_golf_mobile/app/models/testing/practice/practice_home_model.dart';
import 'package:inside_golf_mobile/app/models/testing/recommendation-model.dart';
import '../../../constants/hcp_constants.dart';
import '../../../models/testing/option_model.dart';
import '../../../models/testing/test_model.dart';
import '../service/testing_service.dart';

class TestingProvider with ChangeNotifier {
  TestModel? executedTest;
  OptionModel? optionModel;
  String hcpString = "-";
  int points = 0;
  int gameTypeOption = 0;
  bool isTestReadyToFinish = false;
  List<RecommendationModel> recommandations = [];
  bool isLoading = false;
  bool hasError = false;
  String? imageUrl;
  final TestingService testService = TestingService();

  List<PracticeHomeModel> _practiceHomeList = [];
  List<PracticeHomeModel> get practiceHomeList => _practiceHomeList;

  changeLoading(bool onLoading) {
    isLoading = onLoading;
    notifyListeners();
  }

  Future<void> getPracticeHomeList() async {
    try {
      changeLoading(true);
      _practiceHomeList = await testService.getPracticeHomeList();
    } on Exception catch (e) {
      throw Exception(e);
    } finally {
      changeLoading(false);
    }
  }

  void resetTesting() {
    points = 0;
    gameTypeOption = 0;
    isTestReadyToFinish = false;
    optionModel = null;
    recommandations = [];
    notifyListeners();
  }

  void setHCPString(String hcpString) {
    this.hcpString = hcpString;
    notifyListeners();
  }

  void resetTestReadyState() {
    isTestReadyToFinish = false;
    notifyListeners();
  }

  void setTestReadyToFinish() {
    isTestReadyToFinish = true;
    notifyListeners();
  }

  void setGameTypeOption(String gameTypeOption) {
    this.gameTypeOption = int.parse(gameTypeOption);
    notifyListeners();
  }

  void setHCP(double hcp) {
    optionModel!.hcp = hcp;
    notifyListeners();
  }

  void setNameTest(String name) {
    optionModel!.nameTestSelected = name;
    notifyListeners();
  }

  double? getHCP() {
    return optionModel?.hcp;
  }

  void setPoints(List<int> scores) {
    points = getTotalPoints(scores);
    notifyListeners();
  }

  void fin() {
    this.isLoading = true;
    notifyListeners();
  }

  void startLoading() {
    this.isLoading = true;
    notifyListeners();
  }

  void stopLoading() {
    this.isLoading = false;
    notifyListeners();
  }

  double getPercentage() {
    return optionModel != null ? (points / optionModel!.maxScore!) : 0;
  }

  int getTotalPoints(List<int> scores) => scores.fold(0, (sum, score) => sum + score);

  double _getHCPMeters(List<int> scores, List<double> hcpValues) {
    int totalPoints = getTotalPoints(scores);
    return totalPoints < hcpValues.length ? hcpValues[totalPoints] : hcpValues.last;
  }

  double _getHCPHoles(List<int> scores, Map<int, double> hcpValues, int minPoints, int maxPoints,
      {double defaultMinHcp = -7, double defaultMaxHcp = 36}) {
    late double hcpResult;
    int totalPoints = getTotalPoints(scores);

    if (totalPoints >= maxPoints) {
      hcpResult = hcpValues[maxPoints] ?? defaultMinHcp;
    } else if (totalPoints < minPoints) {
      hcpResult = hcpValues[minPoints] ?? defaultMaxHcp;
    } else {
      hcpResult = hcpValues[totalPoints] ?? defaultMaxHcp;
    }
    return hcpResult;
  }

  double getHCPPutting1m(List<int> scores) => _getHCPMeters(scores, hcpPutting1m);

  double getHCPPutting2m(List<int> scores) => _getHCPMeters(scores, hcpPutting2m);

  double getHCPPutting3m9m(List<int> scores) => _getHCPMeters(scores, hcpPutting3m9m);

  double getHCPPuttingSlopes(List<int> scores) => _getHCPMeters(scores, hcpPuttingSlopes);

  double getHCPPutting10mMore(List<int> scores) => _getHCPMeters(scores, hcpPutting10m);

  double getHCPPutting9Holes(List<int> scores) => _getHCPHoles(scores, hcpPutting9H, 21, 21);

  double getHCPPutting18Holes(List<int> scores) => _getHCPHoles(scores, hcpPutting18H, 23, 41);

  String getHCPSwingHolesLabel() {
    double hcp = getHCP()!;
    String hcpLabel = hcp.toString();
    if (hcp >= 36) {
      hcpLabel = "36-54";
    } else if (hcp < 0) {
      hcpLabel = "Pro";
    }
    return hcpLabel;
  }

  double getHCPSwing(List<int> scores) => _getHCPHoles(scores, hcpSwing, 1, 14);

  double getHCPHolesSwing(List<int> scores) => _getHCPHoles(scores, hcpSwingHoles, 1, 15);

  double getHCPWedging(List<int> scores) => _getHCPMeters(scores, hcpWedging);

  double getHCPRollingChip10m(List<int> scores) => _getHCPMeters(scores, hcpRollingChip10m);

  double getHCPRollingChip20m30m(List<int> scores) => _getHCPMeters(scores, hcpRollingChip20m30m);

  double getHCPHighChip(List<int> scores) => _getHCPMeters(scores, hcpHighChip);

  double getHCPHighChipRough(List<int> scores) => _getHCPMeters(scores, hcpHighChipRough);

  double getHCPLobChip(List<int> scores) => _getHCPMeters(scores, hcpLobChip);

  double getHCPBunker10mLess(List<int> scores) => _getHCPMeters(scores, hcpBunker10mLess);

  double getHCPBunker10mPlus(List<int> scores) => _getHCPMeters(scores, hcpBunker10mPlus);

  double getHCPAroundTheGreen9Holes(List<int> scores) => _getHCPHoles(scores, hcpAroundTheGreen9Holes, 0, 150, defaultMinHcp: -8, defaultMaxHcp: 39);

  double getHCPTeeShot(List<int> scores) => _getHCPHoles(scores, hcpTeeShot, 1, 14);

  Future<void> getTest(String nameTest) async {
    try {
      startLoading();
      executedTest = await testService.getParameterTest(nameTest);
    } catch (e) {
      hasError = true;
      throw Exception(e);
    } finally {
      stopLoading();
    }
  }

  Future<List<RecommendationModel>> saveTesting(String uuid) async {
    try {
      startLoading();
      recommandations = await testService.saveTesting(optionModel!);
      /*if (isTestReadyToFinish) {
        recommandations = await testService.getRecommendation(uuid);
      }*/
      return recommandations;
    } catch (e) {
      hasError = true;
      rethrow;
      //  throw Exception(e);
    } finally {
      stopLoading();
    }
  }

  resetErrorValue() {
    hasError = !hasError;
  }

  Future<void> getTestDetail(String uuid) async {
    try {
      startLoading();
      optionModel = await testService.getTestDetail(uuid);
    } catch (e) {
      hasError = true;
      throw Exception(e);
    } finally {
      stopLoading();
    }
  }
}
