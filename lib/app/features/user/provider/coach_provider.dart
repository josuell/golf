import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/user/service/coach/coach_service.dart';
import 'package:inside_golf_mobile/app/models/helper/video_model.dart';
import 'package:inside_golf_mobile/app/models/profil/coach_model.dart';

class CoachProvider with ChangeNotifier {
  final CoachService _service = CoachService();

  bool isLoading = false;
  List<CoachModel> coachList = [];
  List<CoachModel> coachSearch = [];
  List<VideoModel> coachVideoList = [];

  CoachModel defaultSpeedTrainings = CoachModel();

  bool hasError = false;

  void resetError() {
    hasError = false;
    notifyListeners();
  }

  changeLoader(bool loading) {
    isLoading = loading;
    notifyListeners();
  }

  Future<void> getAllCoaches() async {
    try {
      changeLoader(true);
      List<CoachModel> list = await _service.getAllCoaches();
      coachList = list;
      coachSearch = list;
    } catch (error) {
      hasError = true;
    } finally {
      changeLoader(false);
    }
  }

  void searchCoach(String value) {
    coachSearch = coachList
        .where(
          (element) =>
              element.firstname!.toLowerCase().contains(value.toLowerCase()) ||
              element.lastname!.toLowerCase().contains(value.toLowerCase()),
        )
        .toList();
    notifyListeners();
  }

  Future<void> getCoachVideos(CoachModel coachModel) async {
    try {
      changeLoader(true);
      coachModel.videos = await _service.getCoachVideos(coachModel.uuid!);
      setCoachVideoList(coachModel);
    } catch (error) {
      hasError = true;
    } finally {
      changeLoader(false);
    }
  }

  void setCoachVideoList(CoachModel coachModel) {
    coachVideoList.clear();
    coachVideoList = coachModel.videos!;
    notifyListeners();
  }
}
