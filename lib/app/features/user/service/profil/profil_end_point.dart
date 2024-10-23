class ProfilEndPoint {
  static String profil = "/api/user/profile";
  static String editProfilImage = "/api/user/edit/image";
  static String sendTimezone = "/api/user/update/timezone";
  static String getNotes = "/api/progression/note";
  static String sendNotes = "/api/progression/note/post";
  static String deleteAudioNotes(String uuid) =>
      "/api/progression/note/audio/remove/$uuid/";

  static String deleteVideoNotes(String uuid, String noteUuid) =>
      "/api/progression/note/video/remove/$uuid/$noteUuid";

  static String getFavorite = "/api/video/favorites";
  static String addToFavorite = "/api/video/favorite";
  static String removeFavorite = "/api/remove/video/favorites";
}
