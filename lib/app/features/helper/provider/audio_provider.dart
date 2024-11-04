import 'package:audioplayers/audioplayers.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:path_provider/path_provider.dart';

class AudioProvider with ChangeNotifier {
  AudioPlayer audioPlayer = AudioPlayer();
  bool isDownloading = false;
  String audioKey = "";

  void setAudioKey(String audioKey) {
    this.audioKey = audioKey;
    notifyListeners();
  }

  Future<void> setAudioSource(String path, String audioKey) async {
    setAudioKey(audioKey);
    notifyListeners();
  }

  Future<void> playPause() async {
    if (audioPlayer.state == PlayerState.playing) {
      await pause();
    } else {
      await play();
    }
  }

  Future<void> play() async {
    var temp = await getTemporaryDirectory();
    await audioPlayer.play(
      DeviceFileSource("${temp.path}/$audioKey"),
    );
  }

  Future<void> pause() async {
    await audioPlayer.pause();
  }

  Future<void> stop() async {
    audioKey = "";
    await audioPlayer.stop();
    notifyListeners();
  }

  Future<void> downloadAudio(
    BuildContext context, {
    required String audioUrl,
    required String savePath,
  }) async {
    Dio dio = Dio();
    try {
      isDownloading = true;
      notifyListeners();
      await dio.download(
        audioUrl,
        savePath,
      );
      setAudioSource(savePath, audioKey);
      await playPause();
    } catch (e) {
      ScaffoldMessenger.maybeOf(context)!.showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.errorOccuredWhilePlayingAudio,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
          backgroundColor: ColorsPallete.red70,
        ),
      );
      throw Exception();
    } finally {
      isDownloading = false;
      notifyListeners();
    }
  }
}
