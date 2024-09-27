import 'package:better_player/better_player.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';

class CustomBetterPlayer extends StatefulWidget {
  final BetterPlayerController controller;
  const CustomBetterPlayer({super.key, required this.controller});

  @override
  State<CustomBetterPlayer> createState() => _CustomBetterPlayerState();
}

class _CustomBetterPlayerState extends State<CustomBetterPlayer> {
  late BetterPlayerController _betterPlayerController;
  bool _isPlaying = true;
  bool _isMuted = false;
  bool _isFullScreen = false;
  Duration _currentPosition = Duration.zero;
  Duration _totalDuration = Duration.zero;

  @override
  void initState() {
    super.initState();

    _betterPlayerController = widget.controller;
    _betterPlayerController.videoPlayerController?.addListener(_updatePosition);
  }

  void _updatePosition() async {
    final currentPosition =
        await _betterPlayerController.videoPlayerController?.position;
    final totalDuration =
        _betterPlayerController.videoPlayerController?.value.duration;
    setState(() {
      _currentPosition = currentPosition ?? Duration.zero;
      _totalDuration = totalDuration ?? Duration.zero;
    });
  }

  void _togglePlayPause() {
    if (_betterPlayerController.isPlaying() == true) {
      _betterPlayerController.pause();
      setState(() {
        _isPlaying = false;
      });
    } else {
      _betterPlayerController.play();
      setState(() {
        _isPlaying = true;
      });
    }
  }

  void _seekForward() {
    final currentPosition =
        _betterPlayerController.videoPlayerController?.value.position;
    if (currentPosition != null) {
      _betterPlayerController.seekTo(currentPosition + Duration(seconds: 10));
    }
  }

  void _seekBackward() {
    final currentPosition =
        _betterPlayerController.videoPlayerController?.value.position;
    if (currentPosition != null) {
      _betterPlayerController.seekTo(currentPosition - Duration(seconds: 10));
    }
  }

  void _toggleMute() {
    if (_isMuted) {
      _betterPlayerController.setVolume(1.0);
    } else {
      _betterPlayerController.setVolume(0.0);
    }
    setState(() {
      _isMuted = !_isMuted;
    });
  }

  void _toggleFullScreen() {
    if (_isFullScreen) {
      _betterPlayerController.exitFullScreen();
    } else {
      _betterPlayerController.enterFullScreen();
    }
    setState(() {
      _isFullScreen = !_isFullScreen;
    });
  }

  void _showQualitySelection() {
    final tracks = _betterPlayerController.betterPlayerAsmsTracks;
    tracks.sort((b, a) => a.height!.compareTo(b.height!));
    if (tracks.isNotEmpty) {
      showModalBottomSheet(
        context: context,
        builder: (context) {
          return ListView.builder(
            itemCount: tracks.length,
            itemBuilder: (context, index) {
              final track = tracks[index];
              return ListTile(
                title: Text(
                  "${track.height}p - ${track.bitrate! ~/ 1000} kbps",
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(
                        fontWeight: (track ==
                                _betterPlayerController.betterPlayerAsmsTrack!)
                            ? FontWeight.bold
                            : FontWeight.w300,
                        color: ColorsPallete.blue80,
                      ),
                ),
                onTap: () {
                  _betterPlayerController.setTrack(track);
                  Navigator.of(context).pop();
                },
              );
            },
          );
        },
      );
    }
  }

  @override
  void dispose() {
    _betterPlayerController.videoPlayerController
        ?.removeListener(_updatePosition);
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
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        children: [
          BetterPlayer(controller: _betterPlayerController),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              color: Colors.black54,
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  // Progress Bar with Duration
                  Row(
                    children: [
                      Text(
                        _formatDuration(_currentPosition),
                        style: TextStyle(color: Colors.white),
                      ),
                      Expanded(
                        child: Slider(
                          value: _currentPosition.inSeconds.toDouble(),
                          min: 0,
                          max: _totalDuration.inSeconds.toDouble(),
                          onChanged: (value) {
                            _betterPlayerController
                                .seekTo(Duration(seconds: value.toInt()));
                          },
                        ),
                      ),
                      Text(
                        _formatDuration(_totalDuration),
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      // Seek backward 10 seconds
                      IconButton(
                        icon: Icon(Icons.replay_10, color: Colors.white),
                        onPressed: _seekBackward,
                      ),
                      // Play/Pause button
                      IconButton(
                        icon: Icon(
                          _isPlaying ? Icons.pause : Icons.play_arrow,
                          color: Colors.white,
                        ),
                        onPressed: _togglePlayPause,
                      ),
                      // Seek forward 10 seconds
                      IconButton(
                        icon: Icon(Icons.forward_10, color: Colors.white),
                        onPressed: _seekForward,
                      ),
                      // Mute/Unmute button
                      IconButton(
                        icon: Icon(
                          _isMuted ? Icons.volume_off : Icons.volume_up,
                          color: Colors.white,
                        ),
                        onPressed: _toggleMute,
                      ),
                      // Full-Screen button
                      IconButton(
                        icon: Icon(
                          _isFullScreen
                              ? Icons.fullscreen_exit
                              : Icons.fullscreen,
                          color: Colors.white,
                        ),
                        onPressed: _toggleFullScreen,
                      ),
                      // Video Qualities button
                      IconButton(
                        icon: Icon(Icons.high_quality, color: Colors.white),
                        onPressed: _showQualitySelection,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
