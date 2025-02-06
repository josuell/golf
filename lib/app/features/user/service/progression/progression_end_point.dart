class ProgressionEndPoint {
  static String getNotes = "/api/progression/note";
  static String sendNotes = "/api/progression/note/post";
  static String deleteAudioNotes = "/api/progression/note/audio/remove";
  static String deleteVideoNotes = "/api/progression/note/video/remove";
  static String getObjectives = "/api/progression/scoring/objective/get";
  static String sendObjective = "/api/progression/scoring/objective/post";
  static String getVideoSwing = "/api/progression/swing/moment/get";
  static String uploadVideo = "/api/progression/swing/moment/post";
  static String removeVideo = "/api/progression/swing/moment/video/remove";
  static String getCurveProgressionStats = "/api/testing/user/progress/curve";
  static String getCurrentHCP = "/api/testing/user/current/handicap";
}
