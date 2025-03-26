import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/user/service/profil/profil_service.dart';
import 'package:inside_golf_mobile/app/models/profil/favorite_model.dart';
import 'package:inside_golf_mobile/app/models/profil/profil_model.dart';
import 'package:inside_golf_mobile/app/models/progression/progression_note_model.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfilProvider with ChangeNotifier {
  bool isLoading = false;
  String errorMessage = "";
  String connectedEmail = "";
  bool hasError = false;

  bool loadingTraining = false;
  bool loadingAnalyse = false;

  bool isSuppressionDone = false;

  ProfilModel profil = ProfilModel();
  final ProfilService _service = ProfilService();

  List<ProgressionNoteModel> progressionNoteList = [];
  void setError(bool hasError) {
    this.hasError = hasError;
    notifyListeners();
  }

  Future<void> launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception('Could not launch $url');
    }
  }

  List<FavoriteModel> trainingFavoriteList = [];
  List<FavoriteModel> videoAnalyzerFavoriteList = [];

  void onLoading(bool isLoading) {
    this.isLoading = isLoading;
    notifyListeners();
  }

  Future<void> sendTimezone(String timezone) async {
    try {
      await _service.sendTimezone(timezone);
    } catch (e) {
      throw Exception(e);
    }
  }

  void setProfil(ProfilModel profil) {
    this.profil = ProfilModel(
      email: profil.email,
      imageUrl: profil.imageUrl,
      lastname: profil.lastname,
      firstname: profil.firstname,
      birthDate: profil.birthDate,
      age: profil.age,
      phone: profil.phone,
      countryCode: profil.countryCode,
      city: profil.city,
      createdAt: profil.createdAt,
      trainingElapsedTime: profil.trainingElapsedTime,
      trainingCount: profil.trainingCount,
      userParameters: UserParametersModel(
        hcp: profil.userParameters!.hcp,
      ),
    );
    notifyListeners();
  }

  Future<void> getProfil(BuildContext context) async {
    try {
      onLoading(true);
      profil = await _service.getProfil();
      connectedEmail = profil.email;
    } catch (error) {
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  resetProfil() {
    profil = ProfilModel(
      email: "",
      firstname: "",
      lastname: "",
      uuid: "",
      phone: "",
      imageUrl: "",
      age: 0,
      birthDate: "",
      city: "",
      countryCode: "",
      subscription: "",
      userParameters: UserParametersModel(hcp: 1.0),
    );
  }

  Future<void> editProfilImage(String imagePath) async {
    try {
      onLoading(true);
      var imageUrl = await _service.editProfilImage(imagePath);
      profil.imageUrl = imageUrl;
      notifyListeners();
    } catch (error) {
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> editProfil(Map<String, dynamic> data, {ProfilModel? profil}) async {
    try {
      onLoading(true);
      await _service.editProfil(data).then((onValue) {
        setProfil(profil!);
      });
    } catch (error) {
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> getFavorites({required bool isTraining}) async {
    try {
      loadingTraining = isTraining;
      loadingAnalyse = !isTraining;
      trainingFavoriteList.clear();
      videoAnalyzerFavoriteList.clear();
      onLoading(true);
      var favorites = await _service.getFavorite(isTraining: isTraining);
      if (isTraining) {
        trainingFavoriteList = favorites;
        loadingTraining = false;
      } else {
        videoAnalyzerFavoriteList = favorites;
        loadingAnalyse = false;
      }
      notifyListeners();
    } catch (error) {
      hasError = true;
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> addToFavorite({
    required List<String> uuidList,
    required TrainingType trainingType,
    bool fetchError = true,
  }) async {
    try {
      onLoading(true);
      Map<String, dynamic> data = {"uuid": uuidList, "type": trainingType.trainingTypeKey};
      await _service.addToFavorite(data);
      notifyListeners();
    } catch (error) {
      if (fetchError) {
        hasError = true;
      }
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> removeFavorite({
    required List<Map<TrainingType, String>> data,
    bool fetchError = true,
  }) async {
    try {
      onLoading(true);
      List<Map<String, dynamic>> body = [];
      body = data
          .map((element) => {
                "uuid": element.values.first,
              })
          .toList();

      await _service.removeFavorite(body);
      notifyListeners();
    } catch (error) {
      if (fetchError) {
        hasError = true;
      }
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  void resetSuppressionState() {
    isSuppressionDone = false;
    notifyListeners();
  }

  Future<void> sendMailToRequestDeletion() async {
    try {
      onLoading(true);
      await _service.sendMailToRequestDeletion();
    } catch (error) {
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> confirmAccountDeletion(BuildContext context, {required String confirmationToken}) async {
    try {
      onLoading(true);
      await _service.confirmAccountDeletion(confirmationToken);
      isSuppressionDone = true;
      onLoading(false);
    } on DioException catch (error) {
      if ((error.response!.statusCode! >= 400)) {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.linkExpired;
      } else {
        // ignore: use_build_context_synchronously
        errorMessage = AppLocalizations.of(context)!.unexpectedError;
      }
      hasError = true;
      onLoading(false);
      throw Exception(error);
    } catch (error) {
      // ignore: use_build_context_synchronously
      errorMessage = AppLocalizations.of(context)!.unexpectedError;
      hasError = true;
      onLoading(false);
    } finally {
      onLoading(false);
    }
  }
}
