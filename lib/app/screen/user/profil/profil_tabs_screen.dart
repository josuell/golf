import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/user/profil_screen.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/progression/progression_screen.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/subscription/subscription_screen.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_model.dart';
import 'package:inside_golf_mobile/app/widgets/nav/custom_tab_view.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:provider/provider.dart';

class ProfilTabsScreen extends StatefulWidget {
  final int? tabIndex;
  const ProfilTabsScreen({super.key, this.tabIndex});

  @override
  State<ProfilTabsScreen> createState() => _ProfilTabsScreenState();
}

class _ProfilTabsScreenState extends State<ProfilTabsScreen> with SingleTickerProviderStateMixin {
  bool tabIsStack = false;
  late TabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 3, vsync: this);
    final provider = Provider.of<HelperProvider>(context, listen: false);
    provider.tabController = _controller;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (provider.defaultTabIndex != null) {
        provider.jumpToTab(provider.defaultTabIndex!);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations word = AppLocalizations.of(context)!;
    return Consumer<HelperProvider>(builder: (context, provider, child) {
      return Scaffold(
          body: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.dark,
        child: CustomTabView(
          controller: _controller,
          tabIsStack: tabIsStack,
          stackContent: Image.asset(
            AppImageAssets.photo2,
            fit: BoxFit.cover,
          ),
          stackHeight: 300,
          onIndexChanged: (index) {
            setState(() {
              tabIsStack = index == 2;
            });
          },
          items: [
            TabItem(
              text: word.profil,
              widget: const ProfilScreen(),
            ),
            TabItem(
              text: word.progression,
              widget: const ProgressionScreen(),
            ),
            TabItem(
              text: word.subscription,
              widget: const SubscriptionScreen(),
            )
          ],
        ),
      ));
    });
  }
}
