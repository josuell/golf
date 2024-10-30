class AudioModel {
  int? id;
  String? uuid;
  String? name;
  String? originalName;
  String? audioUrl;
  String? localPath;
  String? audioKey;
  int? duration;

  AudioModel({
    this.id,
    this.uuid,
    this.name,
    this.originalName,
    this.audioUrl,
    this.localPath,
    this.audioKey = "",
    this.duration = 0,
  });

  String _setAudioKey(String url) {
    String key = url.split("/").last;
    return "$key.wav";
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
    localPath = "";
    audioKey = _setAudioKey(json["url"] ?? "");
    duration = json["playtimeSecond"] ?? 0;
  }
}
