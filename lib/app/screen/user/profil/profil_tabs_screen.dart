import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/profil_screen.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/progression_screen.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_model.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_view.dart';

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            child: CustomTabView(
      items: [
        TabItem(
            text: "PROFIL",
            widget: const Center(
              child: ProfilTab(),
            )),
        TabItem(text: "MA PROGRESSION", widget: const ProgressionTab()),
        TabItem(
            text: "ABONNEMENT",
            widget: const Center(
              child: Text("CHILD"),
            ))
      ],
    )));
  }
}
