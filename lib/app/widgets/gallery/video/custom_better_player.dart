import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/locked_widget.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class CustomBetterPlayer extends StatefulWidget {
  final BetterPlayerController controller;
  final bool? isDisposed;
  final String? thumbnailUrl;
  const CustomBetterPlayer({
    super.key,
    required this.controller,
    this.isDisposed = false,
    this.thumbnailUrl,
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
      Positioned.fill(
        child: LockedWidget(isLocal: true, defaultImageUrl: widget.thumbnailUrl!),
      ),
    ]);
  }
}
