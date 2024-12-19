import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inside_golf_mobile/app/constants/app_image_assets.dart';
import 'package:inside_golf_mobile/app/widgets/gallery/custom_cached_image.dart';

class CustomBetterPlayer extends StatefulWidget {
  final GlobalKey? widgetKey;
  final BetterPlayerController controller;
  final bool? isDisposed;
  final String? thumbnailUrl;
  final bool? autoInitialized;
  final bool? isPortrait;
  final double? aspectRatio;
  const CustomBetterPlayer({
    super.key,
    required this.controller,
    this.isDisposed = false,
    this.widgetKey,
    this.thumbnailUrl,
    this.autoInitialized = true,
    this.isPortrait = false,
    this.aspectRatio = 16 / 9,
  });

  @override
  State<CustomBetterPlayer> createState() => _CustomBetterPlayerState();
}

class _CustomBetterPlayerState extends State<CustomBetterPlayer> {
  late BetterPlayerController _betterPlayerController;
  bool _isInitialized = true;

  @override
  void initState() {
    super.initState();
    _isInitialized = widget.autoInitialized!;
    _betterPlayerController = widget.controller;
    _betterPlayerController.setOverriddenFit(BoxFit.contain);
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
    return AspectRatio(
      aspectRatio: widget.aspectRatio!,
      child: _isInitialized
          ? BetterPlayer(
              key: widget.widgetKey,
              controller: _betterPlayerController,
            )
          : Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: CustomCachedImage(
                    imageUrl: widget.thumbnailUrl!,
                    defaultImageErrorPath: AppImageAssets.swing,
                  ),
                ),
                SizedBox(
                  height: 80,
                  width: 80,
                  child: IconButton(
                    style: IconButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                      backgroundColor: Colors.white.withOpacity(.5),
                    ),
                    onPressed: () {
                      setState(() {
                        _isInitialized = true;
                      });
                      _betterPlayerController.play();
                    },
                    iconSize: 35,
                    icon: const Icon(
                      FontAwesomeIcons.play,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
