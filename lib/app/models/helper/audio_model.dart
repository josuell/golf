import 'dart:io';

import 'package:path_provider/path_provider.dart';

class AudioModel {
  int? id;
  String? uuid;
  String? name;
  String? originalName;
  String? audioUrl;
  String? localPath;

  AudioModel({
    this.id,
    this.uuid,
    this.name,
    this.originalName,
    this.audioUrl,
    this.localPath,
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
  }
}
