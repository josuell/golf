import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/constants/tab_bar_constants.dart';
import 'package:inside_golf_mobile/app/features/helper/provider/helper_provider.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/locked_widget.dart';
import 'package:provider/provider.dart';

class CustomBetterPlayer extends StatefulWidget {
  final BetterPlayerController controller;
  final bool? isDisposed;
  final String? thumbnailUrl;
  final bool? isLocked;
  const CustomBetterPlayer({
    super.key,
    required this.controller,
    this.isDisposed = false,
    this.thumbnailUrl = "",
    this.isLocked = false,
  });

  @override
  State<CustomBetterPlayer> createState() => _CustomBetterPlayerState();
}

class _CustomBetterPlayerState extends State<CustomBetterPlayer> {
  late BetterPlayerController _betterPlayerController;

  @override
  void initState() {
    super.initState();
    _betterPlayerController = widget.controller;
    _betterPlayerController.setOverriddenFit(BoxFit.contain);
    _betterPlayerController.setVolume(0);
    _betterPlayerController.setBetterPlayerControlsConfiguration(
      const BetterPlayerControlsConfiguration(
        enableQualities: true,
        playerTheme: BetterPlayerTheme.material,
        enablePip: false,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      BetterPlayer(
        controller: _betterPlayerController,
      ),
      Visibility(
        //visible: widget.isLocked!,
        visible: false,
        child: Positioned.fill(
          child: LockedWidget(
            borderRadius: BorderRadius.zero,
            defaultImageUrl: widget.thumbnailUrl,
            onLockedClicked: () {
              var provider = Provider.of<HelperProvider>(context, listen: false);
              var tabController = provider.persistentTabController;
              if (tabController != null) {
                provider.jumpToTab(
                  ProfilTabbarConstants.subscribe,
                );
                tabController.jumpToTab(
                  BottomTabbarConstants.profil,
                );
              }
            },
          ),
        ),
      ),
    ]);
  }
}
