import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/profil_screen.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/progression_screen.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/subscription_screen.dart';
import 'package:inside_golf_mobile/app/utils/common.dart';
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
    AppLocalizations word = AppLocalizations.of(context)!;
    return Scaffold(
        body: SafeArea(
            child: CustomTabView(
      items: [
        TabItem(
            text: word.profilTabTitle,
            widget: const Center(
              child: ProfilTab(),
            )),
        TabItem(text: word.progressionTabTitle, widget: const ProgressionTab()),
        TabItem(
            text: word.subscriptionTabTitle,
            widget: const Center(
              child: SubscriptionScreen(),
            ))
      ],
    )));
  }
}
