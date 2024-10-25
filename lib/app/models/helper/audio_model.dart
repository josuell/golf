import 'dart:io';

import 'package:path_provider/path_provider.dart';

class AudioModel {
  int? id;
  String? uuid;
  String? name;
  String? originalName;
  String? audioUrl;
  String? localPath;
  int? duration;

  AudioModel({
    this.id,
    this.uuid,
    this.name,
    this.originalName,
    this.audioUrl,
    this.localPath,
    this.duration = 0,
  });

  String _localPath(String url) {
    String localPath = url.split("/").last;
    String tempPath = "";
    getTemporaryDirectory().then((value) {
      tempPath = value.path;
      if (File("$tempPath/$localPath").existsSync()) {
        return "$tempPath/$localPath";
      }
    });
    return "";
  }

  set setLocalPath(String localPath) {
    this.localPath = localPath;
  }

  AudioModel.fromJson(Map<String, dynamic> json) {
    id = json["id"] ?? 0;
    uuid = json["uuid"] ?? "";
    name = json["name"] ?? "";
    originalName = json["originalName"] ?? "";
    audioUrl = json["url"] ?? "";
    localPath = _localPath(json["url"] ?? "");
    duration = json["playtimeSecond"] ?? 0;
  }
}
