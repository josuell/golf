import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/features/profil/service/profil_service.dart';
import 'package:inside_golf_mobile/app/models/profil/profil_model.dart';
import 'package:inside_golf_mobile/utils/common.dart';

class ProfilProvider with ChangeNotifier {
  bool isLoading = false;
  String errorMessage = "";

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
      subscription: "");
  final ProfilService _service = ProfilService();

  void onLoading(bool isLoading) {
    this.isLoading = isLoading;
    notifyListeners();
  }

  Future<void> getProfil(BuildContext context) async {
    try {
      onLoading(true);
      profil = await _service.getProfil();
    } catch (error) {
      // errorMessage = AppLocalizations.of(context)!.unexpectedError;
      throw Exception();
    } finally {
      onLoading(false);
    }
  }
}
