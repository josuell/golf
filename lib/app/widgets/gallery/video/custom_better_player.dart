import 'dart:async';
import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';

class CustomBetterPlayer extends StatefulWidget {
  final BetterPlayerController controller;
  final bool? isDisposed;
  const CustomBetterPlayer(
      {super.key, required this.controller, this.isDisposed = false});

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
    _betterPlayerController.setBetterPlayerControlsConfiguration(
      const BetterPlayerControlsConfiguration(
        enableQualities: true,
        enablePip: false,
        // customControlsBuilder: (controller, onPlayerVisibilityChanged) {
        //   return CustomPlayerControl(
        //     controller: controller,
        //   );
        // },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BetterPlayer(controller: _betterPlayerController);
  }
}

class CustomPlayerControl extends StatefulWidget {
  final BetterPlayerController controller;
  const CustomPlayerControl({super.key, required this.controller});

  @override
  State<CustomPlayerControl> createState() => _CustomPlayerControlState();
}

class _CustomPlayerControlState extends State<CustomPlayerControl> {
  bool _isPlaying = true;
  bool _isMuted = false;
  bool _showControls = false;
  Timer? _hideControlsTimer;
  Timer? debounceTimer;
  late BetterPlayerController _betterPlayerController;

  @override
  void initState() {
    super.initState();
    _betterPlayerController = widget.controller;
  }

  void _timerHandlerEvent(BetterPlayerEvent event) async {
    if (event.betterPlayerEventType == BetterPlayerEventType.play) {
      _startHideControlsTimer();
    }
  }

  void _startHideControlsTimer() {
    _hideControlsTimer?.cancel();
    _hideControlsTimer = Timer(const Duration(seconds: 3), () {
      setState(() {
        _showControls = false;
      });
    });
  }

  void _resetHideControlsTimer() {
    setState(() {
      _showControls = true; // Show controls
    });
    _startHideControlsTimer();
  }

  void _togglePlayPause() {
    if (_betterPlayerController.isPlaying()!) {
      _betterPlayerController.pause();
      setState(() {
        _isPlaying = false;
      });
    } else {
      if (_betterPlayerController.videoPlayerController!.value.position ==
          _betterPlayerController.videoPlayerController!.value.duration) {
        _betterPlayerController.seekTo(Duration.zero);
      }
      _betterPlayerController.play();
      setState(() {
        _isPlaying = true;
      });
    }
    _resetHideControlsTimer();
  }

  void _seekForward() {
    final currentPosition =
        _betterPlayerController.videoPlayerController?.value.position;
    _betterPlayerController.pause();
    setState(() {
      _isPlaying = false;
    });
    if (currentPosition != null) {
      _betterPlayerController
          .seekTo(currentPosition + const Duration(seconds: 10))
          .then((_) {
        _betterPlayerController.play();
        setState(() {
          _isPlaying = true;
        });
      });
    }
    _resetHideControlsTimer();
  }

  void _seekBackward() {
    final currentPosition =
        _betterPlayerController.videoPlayerController?.value.position;
    _betterPlayerController.pause();
    setState(() {
      _isPlaying = false;
    });
    if (currentPosition != null) {
      _betterPlayerController
          .seekTo(currentPosition - const Duration(seconds: 10))
          .then((_) {
        _betterPlayerController.play();
        setState(() {
          _isPlaying = true;
        });
      });
    }
    _resetHideControlsTimer();
  }

  void _toggleMute() {
    if (_isMuted) {
      _betterPlayerController.setVolume(1.0);
      setState(() {
        _isMuted = false;
      });
    } else {
      _betterPlayerController.setVolume(0.0);

      setState(() {
        _isMuted = true;
      });
    }
    _resetHideControlsTimer();
  }

  void _toggleFullScreen() {
    _betterPlayerController.toggleFullScreen();
    _resetHideControlsTimer();
  }

  void _showQualitySelection() {
    List<BetterPlayerAsmsTrack> tracks = [
      _betterPlayerController.betterPlayerAsmsTracks.first
    ];
    final tracksAvailable = _betterPlayerController.betterPlayerAsmsTracks
        .where((element) => element.height! > 0)
        .toList();
    tracksAvailable.sort((b, a) => a.height!.compareTo(b.height!));
    tracks.addAll(tracksAvailable);
    _resetHideControlsTimer();
    if (tracks.isNotEmpty) {
      showModalBottomSheet(
        context: context,
        builder: (context) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
              itemCount: tracks.length,
              itemBuilder: (context, index) {
                final track = tracks[index];
                return ListTile(
                  title: Text(
                    index == 0
                        ? "Auto"
                        : "${track.height}p - ${track.bitrate! ~/ 1000} kbps",
                    style: Theme.of(context).textTheme.displayMedium!.copyWith(
                          fontWeight: fontWeight(index, track),
                          color: ColorsPallete.blue80,
                        ),
                  ),
                  onTap: () {
                    _betterPlayerController.setTrack(track);
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          );
        },
      );
    }
  }

  FontWeight fontWeight(int index, BetterPlayerAsmsTrack track) {
    if (_betterPlayerController.betterPlayerAsmsTrack != null) {
      if (track == _betterPlayerController.betterPlayerAsmsTrack!) {
        return FontWeight.bold;
      }
    } else if (index == 0) {
      return FontWeight.bold;
    }

    return FontWeight.normal;
  }

  @override
  void dispose() {
    _hideControlsTimer?.cancel();
    _betterPlayerController.removeEventsListener(_timerHandlerEvent);
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: InkWell(
            onTap: () {
              _resetHideControlsTimer();
            },
            child: _showControls
                ? Container(
                    color: Colors.black54,
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.end,
                        //   children: [
                        //     IconButton(
                        //       icon: const Icon(
                        //         Icons.high_quality,
                        //         color: Colors.white,
                        //         size: 30,
                        //       ),
                        //       onPressed: _showQualitySelection,
                        //     ),
                        //   ],
                        // ),
                        Container(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.replay_10,
                                color: Colors.white,
                                size: 30,
                              ),
                              onPressed: _seekBackward,
                            ),
                            // Play/Pause button
                            IconButton(
                              icon: Icon(
                                _isPlaying &&
                                        _betterPlayerController.isPlaying()!
                                    ? Icons.pause
                                    : Icons.play_arrow,
                                color: Colors.white,
                                size: 50,
                              ),
                              onPressed: _togglePlayPause,
                            ),
                            // Seek forward 10 seconds
                            IconButton(
                              icon: const Icon(
                                Icons.forward_10,
                                color: Colors.white,
                                size: 30,
                              ),
                              onPressed: _seekForward,
                            ),
                          ],
                        ),
                        ValueListenableBuilder(
                            valueListenable:
                                _betterPlayerController.videoPlayerController!,
                            builder: (context, value, _) {
                              return Row(
                                children: [
                                  IconButton(
                                    icon: Icon(
                                      _isMuted
                                          ? Icons.volume_off
                                          : Icons.volume_up,
                                      color: Colors.white,
                                      size: 30,
                                    ),
                                    onPressed: _toggleMute,
                                  ),
                                  SizedBox(
                                    width: 45,
                                    child: Text(
                                      _formatDuration(value.position),
                                      style:
                                          const TextStyle(color: Colors.white),
                                    ),
                                  ),
                                  Expanded(
                                    child: VideoScrubber(
                                      playerValue: value,
                                      controller: _betterPlayerController,
                                      onChange: () {
                                        _resetHideControlsTimer();
                                      },
                                    ),
                                  ),
                                  SizedBox(
                                    width: 50,
                                    child: Text(
                                      _formatDuration(
                                          value.duration ?? Duration.zero),
                                      style:
                                          const TextStyle(color: Colors.white),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.crop_free_rounded,
                                      color: Colors.white,
                                      size: 30,
                                    ),
                                    onPressed: _toggleFullScreen,
                                  ),
                                ],
                              );
                            }),
                      ],
                    ),
                  )
                : Container(),
          ),
        ),
        Positioned.fill(
          child: Visibility(
            visible: !_betterPlayerController.isVideoInitialized()! ||
                (_betterPlayerController.isPlaying()! &&
                    _betterPlayerController.isBuffering()!),
            child: const Center(
              child: CircularProgressIndicator(
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class VideoScrubber extends StatefulWidget {
  const VideoScrubber({
    required this.playerValue,
    required this.controller,
    super.key,
    this.onChange,
  });
  final VideoPlayerValue playerValue;
  final BetterPlayerController controller;
  final void Function()? onChange;

  @override
  VideoScrubberState createState() => VideoScrubberState();
}

class VideoScrubberState extends State<VideoScrubber> {
  double _value = 0;
  double _pValue = 0;
  bool isChanging = false;

  @override
  void didUpdateWidget(covariant VideoScrubber oldWidget) {
    super.didUpdateWidget(oldWidget);
    int position = oldWidget.playerValue.position.inSeconds;
    setState(() {
      _value = position.toDouble();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SfSlider(
      min: 0.0,
      max: widget.playerValue.duration != null
          ? widget.playerValue.duration!.inSeconds.toDouble()
          : 1.0,
      value: isChanging ? _pValue : _value,
      showTicks: false,
      showLabels: false,
      activeColor: Colors.white,
      inactiveColor: ColorsPallete.grey40,
      enableTooltip: false,
      minorTicksPerInterval: 1,
      onChangeStart: (newValue) {
        setState(() {
          isChanging = true;
        });
        if (widget.controller.isPlaying()!) {
          widget.controller.pause();
        }
      },
      onChanged: (newValue) {
        setState(() {
          _pValue = newValue;
        });
        widget.onChange!();
      },
      onChangeEnd: (newValue) {
        widget.controller.seekTo(Duration(seconds: newValue.toInt())).then((_) {
          widget.controller.play();
        });

        if (!widget.controller.isPlaying()!) {
          widget.controller.play();
        }
        Future.delayed(const Duration(milliseconds: 500), () {
          setState(() {
            isChanging = false;
          });
        });
      },
    );
  }
}
