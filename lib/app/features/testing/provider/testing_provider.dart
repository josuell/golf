import 'package:flutter/cupertino.dart';
import 'package:inside_golf_mobile/app/models/testing/boost_model.dart';
import 'package:inside_golf_mobile/app/models/testing/practice/practice_home_model.dart';
import '../../../constants/game_constants.dart';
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
  int typeId = 0;
  int optionId = 0;
  bool isTestReadyToFinish = false;
  BoostModel? recommendations;

  bool isLoading = false;
  bool hasError = false;
  bool? isTeeShot;
  int? gameId;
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
    recommendations = null;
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

  void setGameTypeOption() {
    String typeOption = "$typeId$optionId";
    gameTypeOption = int.parse(typeOption);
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
    isLoading = true;
    notifyListeners();
  }

  void startLoading() {
    isLoading = true;
    notifyListeners();
  }

  void stopLoading() {
    isLoading = false;
    notifyListeners();
  }

  double getPercentage() {
    return optionModel != null ? (points / optionModel!.maxScore!) : 0;
  }

  int getTotalPoints(List<int> scores) =>
      scores.fold(0, (sum, score) => sum + score);

  double _getHCPMeters(List<int> scores, List<double> hcpValues) {
    int totalPoints = getTotalPoints(scores);
    return totalPoints < hcpValues.length
        ? hcpValues[totalPoints]
        : hcpValues.last;
  }

  double _getHCPHoles(List<int> scores, Map<int, double> hcpValues,
      int minPoints, int maxPoints,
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

  double getHCPPutting1m(List<int> scores) =>
      _getHCPMeters(scores, hcpPutting1m);

  double getHCPPutting2m(List<int> scores) =>
      _getHCPMeters(scores, hcpPutting2m);

  double getHCPPutting3m9m(List<int> scores) =>
      _getHCPMeters(scores, hcpPutting3m9m);

  double getHCPPuttingSlopes(List<int> scores) =>
      _getHCPMeters(scores, hcpPuttingSlopes);

  double getHCPPutting10mMore(List<int> scores) =>
      _getHCPMeters(scores, hcpPutting10m);

  double getHCPPutting9Holes(List<int> scores) =>
      _getHCPHoles(scores, hcpPutting9H, 21, 21);

  double getHCPPutting18Holes(List<int> scores) =>
      _getHCPHoles(scores, hcpPutting18H, 23, 41);

  double getHCPRollingChip10m(List<int> scores) =>
      _getHCPMeters(scores, hcpRollingChip10m);

  double getHCPRollingChip20m30m(List<int> scores) =>
      _getHCPMeters(scores, hcpRollingChip20m30m);

  double getHCPHighChip(List<int> scores) => _getHCPMeters(scores, hcpHighChip);

  double getHCPHighChipRough(List<int> scores) =>
      _getHCPMeters(scores, hcpHighChipRough);

  double getHCPLobChip(List<int> scores) => _getHCPMeters(scores, hcpLobChip);

  double getHCPWedging(List<int> scores) => _getHCPMeters(scores, hcpWedging);

  double getHCPBunker10mLess(List<int> scores) =>
      _getHCPMeters(scores, hcpBunker10mLess);

  double getHCPBunker10mPlus(List<int> scores) =>
      _getHCPMeters(scores, hcpBunker10mPlus);

  double getHCPAroundTheGreen9Holes(List<int> scores) =>
      _getHCPHoles(scores, hcpAroundTheGreen9Holes, 0, 150,
          defaultMinHcp: -8, defaultMaxHcp: 39);

  double getHCPSwing(List<int> scores) => _getHCPHoles(scores, hcpSwing, 1, 14);

  double getHCPHolesSwing(List<int> scores) =>
      _getHCPHoles(scores, hcpSwingHoles, 1, 15);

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

  double getHCPTeeShot(List<int> scores) =>
      _getHCPHoles(scores, hcpTeeShot, 1, 14);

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

  Future<BoostModel> saveTesting() async {
    try {
      startLoading();
      recommendations = await testService.saveTesting(optionModel!);
      return recommendations!;
    } catch (e) {
      hasError = true;
      rethrow;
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

  void actionOnScoreValid(Map<String, int> selectedScores) {
    List<int> scores = selectedScores.values.toList();
    setHCPByGame(scores);
    setPoints(scores);
    optionModel!.selectedScores = selectedScores;
    setTestReadyToFinish();
    print("HCP :  ${optionModel!.hcp}");
    print("ready :  isTestReadyToFinish}");
    saveTesting();
  }

  void setHCPByGame(List<int> scores) {
    print("scores $scores");
    print("gameType $gameTypeOption");
    switch (gameId) {
      case puttingId:
        setHCPPutting(scores);
        break;
      case chippingId:
        setHCPChipping(scores);
        break;
      case bunkerId:
        setHCPBunker(scores);
        break;
      case wedgingId:
        setHCP(getHCPWedging(scores));
        break;
      case swingId:
        setHCPSwing(scores);
        break;
      case drivingId:
        setHCPSwing(scores);
        break;
    }
  }

  void setHCPPutting(List<int> scores) {
    switch (gameTypeOption) {
      case putting1mId:
      case putting1m5Id:
        print("ID putting1mId");
        setHCP(getHCPPutting1m(scores));
        break;
      case putting2mId:
      case putting3mId:
        print("ID putting2mId");
        setHCP(getHCPPutting2m(scores));
        break;
      case putting3m9mId:
        print("ID 3 à 9");
        setHCP(getHCPPutting3m9m(scores));
        break;
      case puttingSlopesId:
        print("ID Putt en pentes");
        setHCP(getHCPPuttingSlopes(scores));
        break;
      case putting10mMoreId:
        print("ID plus de 10");
        setHCP(getHCPPutting10mMore(scores));
        break;
      case putting9HolesId:
        print("ID circuit 9 trous");
        setHCP(getHCPPutting9Holes(scores));
        break;
      case putting18HolesId:
        print("ID circuit 18 trous");
        setHCP(getHCPPutting18Holes(scores));
        break;
    }
  }

  void setHCPChipping(List<int> scores) {
    String situationKey = optionModel!.situationKey!;
    bool isRough = situationKey == roughKey;
    switch (gameTypeOption) {
      case rollingChip10m:
        setHCP(getHCPRollingChip10m(scores));
        break;
      case rollingChip20m:
      case rollingChip30m:
        setHCP(getHCPRollingChip20m30m(scores));
        break;
      case highChip10m:
      case highChip20m:
        setHCP(isRough ? getHCPHighChipRough(scores) : getHCPHighChip(scores));
        break;
      case highChip15m:
        setHCP(getHCPHighChipRough(scores));
        break;
      case highChip25m:
        setHCP(getHCPHighChip(scores));
        break;
      case lobChip10m:
      case lobChip15m:
      case lobChip20m:
        setHCP(getHCPLobChip(scores));
        break;
    }
  }

  void setHCPBunker(List<int> scores) {
    switch (gameTypeOption) {
      case bunker5mId:
      case bunker10mId:
        setHCP(getHCPBunker10mLess(scores));
        break;
      case bunker15mId:
      case bunker20mId:
      case bunker25mId:
      case bunker30mId:
        setHCP(getHCPBunker10mPlus(scores));
        break;
    }
  }

  void setHCPWedging(List<int> scores) {
    switch (gameTypeOption) {
      case wedging30m:
        setHCP(getHCPBunker10mLess(scores));
        break;
      case bunker10mId:
        setHCP(getHCPBunker10mLess(scores));
        break;
      case bunker15mId:
      case bunker20mId:
      case bunker25mId:
      case bunker30mId:
        setHCP(getHCPBunker10mPlus(scores));
        break;
    }
  }

  void setHCPSwing(List<int> scores) {
    print("TypeId $typeId");
    setHCP(typeId == 0 ? getHCPSwing(scores) : getHCPHolesSwing(scores));
  }
}
