import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/screen/user/profil/tabs/subscription/subscription_screen.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/locked_widget.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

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
        visible: widget.isLocked!,
        child: Positioned.fill(
          child: LockedWidget(
            borderRadius: BorderRadius.zero,
            defaultImageUrl: widget.thumbnailUrl,
            onLockedClicked: () {
              pushWithoutNavBar(
                context,
                MaterialPageRoute(
                  builder: (_) => const SubscriptionScreen(
                    showReturnButton: true,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    ]);
  }
}
