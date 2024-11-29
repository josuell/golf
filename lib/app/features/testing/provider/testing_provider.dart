import 'package:flutter/cupertino.dart';
import 'package:inside_golf_mobile/app/models/testing/boost_model.dart';
import 'package:inside_golf_mobile/app/models/testing/practice/practice_home_model.dart';
import '../../../constants/practice_constants.dart';
import '../../../constants/hcp_constants.dart';
import '../../../models/testing/level_model.dart';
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

  String getHCPString() {
    String hcpString = getHCP().toString();
    if (gameId == PracticeConstants.swingId || gameId == PracticeConstants.drivingId) {
      hcpString = getHCPSwingHolesLabel();
    }
    return hcpString;
  }

  double getHCPFontSize() {
    double fontSize = 28;
    if (getHCP() != null && getHCP()! >= 36.0) {
      fontSize = 22;
    }
    return fontSize;
  }

  void resetTestOptions() {
    optionModel = null;
    hcpString = "-";
    points = 0;
    // int typeId = 0;
    // int optionId = 0;
    gameTypeOption = 0;
    isTestReadyToFinish = false;
    recommendations = null;
    isTeeShot = null;
    notifyListeners();
  }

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

  void setupTestOptions(LevelModel situation, int typeId, int optionId, String nameTest) {
    if (gameId == PracticeConstants.chippingId && typeId == 3) {
      optionModel!.nbTour = 5;
    }
    if (gameId == PracticeConstants.drivingId) {
      isTeeShot = true;
    }
    optionModel!.uuid = situation.uuid;
    this.typeId = typeId;
    this.optionId = optionId;
    setGameTypeOption();
    optionModel!.setMaxScore();
    setNameTest(nameTest);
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

  void setPoints(List<int?> scores) {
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
    if(optionModel!=null) {
      int maxScore = optionModel!.maxScore!;
      if (isSwingFixingDistance()) {
        maxScore = maxScore * 2;
      }
      return optionModel != null ? (points / maxScore) : 0;
    }
    return 0;
  }

  int getTotalPoints(List<int?> scores) {
    int totalPoints = scores.fold(0, (sum, score) => sum + score!);
    totalPoints = getPointsForSwing(totalPoints);
    return totalPoints;
  }

  double _getHCPMeters(List<int?> scores, List<double> hcpValues) {
    int totalPoints = getTotalPoints(scores);
    return totalPoints < hcpValues.length ? hcpValues[totalPoints] : hcpValues.last;
  }

  double _getHCPHoles(List<int?> scores, Map<int, double> hcpValues, int minPoints, int maxPoints,
      {double defaultMinHcp = -7, double defaultMaxHcp = 36}) {
    late double hcpResult;
    int totalPoints = getTotalPoints(scores);
    print("totalPoindeddedt $totalPoints ");
    print("hcpValues ${hcpValues[4]} ");

    if (totalPoints >= maxPoints) {
      hcpResult = hcpValues[maxPoints] ?? defaultMinHcp;
    } else if (totalPoints < minPoints) {
      hcpResult = hcpValues[minPoints] ?? defaultMaxHcp;
    } else {
      hcpResult = hcpValues[totalPoints] ?? defaultMaxHcp;
    }
    return hcpResult;
  }

  double getHCPPutting1m(List<int?> scores) => _getHCPMeters(scores, HCPConstants.hcpPutting1m);

  double getHCPPutting2m(List<int?> scores) => _getHCPMeters(scores, HCPConstants.hcpPutting2m);

  double getHCPPutting3m9m(List<int?> scores) => _getHCPMeters(scores, HCPConstants.hcpPutting3m9m);

  double getHCPPuttingSlopes(List<int?> scores) => _getHCPMeters(scores, HCPConstants.hcpPuttingSlopes);

  double getHCPPutting10mMore(List<int?> scores) => _getHCPMeters(scores, HCPConstants.hcpPutting10m);

  double getHCPPutting9Holes(List<int?> scores) => _getHCPHoles(scores, HCPConstants.hcpPutting9H, 9, 21);

  double getHCPPutting18Holes(List<int?> scores) => _getHCPHoles(scores, HCPConstants.hcpPutting18H, 23, 41);

  double getHCPRollingChip10m(List<int?> scores) => _getHCPMeters(scores, HCPConstants.hcpRollingChip10m);

  double getHCPRollingChip20m30m(List<int?> scores) => _getHCPMeters(scores, HCPConstants.hcpRollingChip20m30m);

  double getHCPHighChip(List<int?> scores) => _getHCPMeters(scores, HCPConstants.hcpHighChip);

  double getHCPHighChipRough(List<int?> scores) => _getHCPMeters(scores, HCPConstants.hcpHighChipRough);

  double getHCPLobChip(List<int?> scores) => _getHCPMeters(scores, HCPConstants.hcpLobChip);

  double getHCPWedging(List<int?> scores) => _getHCPMeters(scores, HCPConstants.hcpWedging);

  double getHCPBunker10mLess(List<int?> scores) => _getHCPMeters(scores, HCPConstants.hcpBunker10mLess);

  double getHCPBunker10mPlus(List<int?> scores) => _getHCPMeters(scores, HCPConstants.hcpBunker10mPlus);

  double getHCPAroundTheGreen9Holes(List<int?> scores) =>
      _getHCPHoles(scores, HCPConstants.hcpAroundTheGreen9Holes, 0, 150, defaultMinHcp: -8, defaultMaxHcp: 39);

  double getHCPSwing(List<int?> scores) => _getHCPHoles(scores, HCPConstants.hcpSwing, 1, 15);

  double getHCPHolesSwing(List<int?> scores) => _getHCPHoles(scores, HCPConstants.hcpSwingHoles, 1, 15);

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

  double getHCPTeeShot(List<int?> scores) => _getHCPHoles(scores, HCPConstants.hcpTeeShot, 1, 14);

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

  void actionOnScoreValid(List<Map<String, int?>> listSelectedScores) {
    List<int?> scores = [];
    for (var map in listSelectedScores) {
      scores.addAll(map.values);
    }
    setHCPByGame(scores);
    setPoints(scores);
    optionModel!.listSelectedScores = listSelectedScores;
    setTestReadyToFinish();
    print("HCP :  ${optionModel!.hcp}");
    print("ready :  isTestReadyToFinish}");
    saveTesting();
  }

  void setHCPByGame(List<int?> scores) {
    print("scores $scores");
    print("gameType $gameTypeOption");
    switch (gameId) {
      case PracticeConstants.puttingId:
        setHCPPutting(scores);
        break;
      case PracticeConstants.chippingId:
        setHCPChipping(scores);
        break;
      case PracticeConstants.bunkerId:
        setHCPBunker(scores);
        break;
      case PracticeConstants.wedgingId:
        setHCP(getHCPWedging(scores));
        break;
      case PracticeConstants.swingId:
        setHCPSwing(scores);
        break;
      case PracticeConstants.drivingId:
        setHCP(getHCPTeeShot(scores));
        break;
    }
  }

  void setHCPPutting(List<int?> scores) {
    switch (gameTypeOption) {
      case PracticeConstants.putting1mId:
      case PracticeConstants.putting1m5Id:
        print("ID putting1mId");
        setHCP(getHCPPutting1m(scores));
        break;
      case PracticeConstants.putting2mId:
      case PracticeConstants.putting3mId:
        print("ID putting2mId");
        setHCP(getHCPPutting2m(scores));
        break;
      case PracticeConstants.putting3m9mId:
        print("ID 3 à 9");
        setHCP(getHCPPutting3m9m(scores));
        break;
      case PracticeConstants.puttingSlopesId:
        print("ID Putt en pentes");
        setHCP(getHCPPuttingSlopes(scores));
        break;
      case PracticeConstants.putting10mMoreId:
        print("ID plus de 10");
        setHCP(getHCPPutting10mMore(scores));
        break;
      case PracticeConstants.putting9HolesId:
        print("ID circuit 9 trous");
        setHCP(getHCPPutting9Holes(scores));
        break;
      case PracticeConstants.putting18HolesId:
        print("ID circuit 18 trous");
        setHCP(getHCPPutting18Holes(scores));
        break;
    }
  }

  void setHCPChipping(List<int?> scores) {
    String? situationKey = optionModel!.situationKey;
    bool isRough = situationKey == PracticeConstants.roughKey;
    switch (gameTypeOption) {
      case PracticeConstants.rollingChip10m:
        setHCP(getHCPRollingChip10m(scores));
        break;
      case PracticeConstants.rollingChip20m:
      case PracticeConstants.rollingChip30m:
        setHCP(getHCPRollingChip20m30m(scores));
        break;
      case PracticeConstants.highChip10m:
      case PracticeConstants.highChip20m:
        setHCP(isRough ? getHCPHighChipRough(scores) : getHCPHighChip(scores));
        break;
      case PracticeConstants.highChip15m:
        setHCP(getHCPHighChipRough(scores));
        break;
      case PracticeConstants.highChip25m:
        setHCP(getHCPHighChip(scores));
        break;
      case PracticeConstants.lobChip10m:
      case PracticeConstants.lobChip15m:
      case PracticeConstants.lobChip20m:
        setHCP(getHCPLobChip(scores));
        break;
      case PracticeConstants.chip9T:
        setHCP(getHCPAroundTheGreen9Holes(scores));
    }
  }

  void setHCPBunker(List<int?> scores) {
    switch (gameTypeOption) {
      case PracticeConstants.bunker5mId:
      case PracticeConstants.bunker10mId:
        setHCP(getHCPBunker10mLess(scores));
        break;
      case PracticeConstants.bunker15mId:
      case PracticeConstants.bunker20mId:
      case PracticeConstants.bunker25mId:
      case PracticeConstants.bunker30mId:
        setHCP(getHCPBunker10mPlus(scores));
        break;
    }
  }

  void setHCPWedging(List<int?> scores) {
    switch (gameTypeOption) {
      case PracticeConstants.wedging30m:
        setHCP(getHCPBunker10mLess(scores));
        break;
      case PracticeConstants.bunker10mId:
        setHCP(getHCPBunker10mLess(scores));
        break;
      case PracticeConstants.bunker15mId:
      case PracticeConstants.bunker20mId:
      case PracticeConstants.bunker25mId:
      case PracticeConstants.bunker30mId:
        setHCP(getHCPBunker10mPlus(scores));
        break;
    }
  }

  bool isSwingFixingDistance() {
    return gameId == PracticeConstants.swingId && typeId == 1;
  }

  int getPointsForSwing(int points) {
    if (isSwingFixingDistance()) {
      points = points * 2;
    }
    return points;
  }

  void setHCPSwing(List<int?> scores) {
    setHCP(typeId == 0 ? getHCPSwing(scores) : getHCPHolesSwing(scores));
  }
}
