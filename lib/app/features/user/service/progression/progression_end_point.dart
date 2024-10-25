class ProgressionEndPoint {
  static String getNotes = "/api/progression/note";
  static String sendNotes = "/api/progression/note/post";
  static String deleteAudioNotes(String uuid) =>
      "/api/progression/note/audio/remove/$uuid/";

  static String deleteVideoNotes(String uuid, String noteUuid) =>
      "/api/progression/note/video/remove/$uuid/$noteUuid";

  static String getObjectives = "/api/progression/scoring/objective/get";
}
