import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/user/service/profil/profil_service.dart';
import 'package:inside_golf_mobile/app/models/profil/profil_model.dart';

class ProfilProvider with ChangeNotifier {
  bool isLoading = false;
  String errorMessage = "";
  String connectedEmail = "";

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

  void onLoading(bool isLoading) {
    this.isLoading = isLoading;
    notifyListeners();
  }

  Future<void> sendTimezone(String timezone) async{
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
}
