import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:inside_golf_mobile/core/theme/color_pallete.dart';
import 'package:inside_golf_mobile/utils/common.dart';
import 'package:just_audio/just_audio.dart';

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
    audioPlayer.setAudioSource(
      AudioSource.file(
        path,
      ),
    );
    notifyListeners();
  }

  Future<void> playPause() async {
    if (audioPlayer.playing) {
      await pause();
    } else {
      await play();
    }
  }

  Future<void> play() async {
    await audioPlayer.play();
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
