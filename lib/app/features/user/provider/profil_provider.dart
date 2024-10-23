import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/enum.dart';
import 'package:inside_golf_mobile/app/features/user/service/profil/profil_service.dart';
import 'package:inside_golf_mobile/app/models/profil/favorite_model.dart';
import 'package:inside_golf_mobile/app/models/profil/profil_model.dart';
import 'package:inside_golf_mobile/app/models/progression/progression_note_model.dart';

class ProfilProvider with ChangeNotifier {
  bool isLoading = false;
  String errorMessage = "";
  String connectedEmail = "";
  bool hasError = false;

  ProfilModel profil = ProfilModel(
      email: "",
      firstname: "",
      lastname: "",
      uuid: "",
      phone: "",
      imageUrl: "",
      age: 0,
      city: "",
      country: "",
      subscription: "",
      userParameters: {"hcp": 0});
  final ProfilService _service = ProfilService();

  List<ProgressionNoteModel> progressionNoteList = [];
  void setError(bool hasError) {
    this.hasError = hasError;
    notifyListeners();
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

  Future<void> getProfil(BuildContext context) async {
    try {
      onLoading(true);
      profil = await _service.getProfil();
      connectedEmail = profil.email;
    } catch (error) {
      // errorMessage = AppLocalizations.of(context)!.unexpectedError;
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
        city: "",
        country: "",
        subscription: "",
        userParameters: {"hcp": 0});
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

  Future<void> getNote(GameSector sector) async {
    try {
      onLoading(true);
      var progression = await _service.getNote(sector);
      progressionNoteList = progression;
      notifyListeners();
    } catch (error) {
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> sendNote(
    FormData data, {
    bool fetchError = true,
  }) async {
    try {
      onLoading(true);
      await _service.sendNote(data);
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

  Future<void> deleteAudioNote(String uuid) async {
    try {
      onLoading(true);
      await _service.deleteAudioNote(uuid);
      notifyListeners();
    } catch (error) {
      hasError = true;
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> deleteVideoNote(String uuid, String noteUuid) async {
    try {
      onLoading(true);
      await _service.deleteVideoNote(uuid, noteUuid);
      notifyListeners();
    } catch (error) {
      hasError = true;
      throw Exception(error);
    } finally {
      onLoading(false);
    }
  }

  Future<void> getFavorites({required bool isTraining}) async {
    try {
      onLoading(true);
      var favorites = await _service.getFavorite(isTraining: isTraining);
      if (isTraining) {
        trainingFavoriteList = favorites;
      } else {
        videoAnalyzerFavoriteList = favorites;
      }
      notifyListeners();
    } catch (error) {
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
      Map<String, dynamic> data = {
        "uuid": uuidList,
        "type": trainingType.trainingTypeString
      };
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
    required List<String> uuidList,
    bool fetchError = true,
  }) async {
    try {
      onLoading(true);
      Map<String, dynamic> data = {
        "uuid": uuidList,
      };
      await _service.removeFavorite(data);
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
}
