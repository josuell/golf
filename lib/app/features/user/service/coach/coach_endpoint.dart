class CoachEndPoint {
  static const listCoach = "/api/user/coach";

  static String videoCoach(String uuid) {
    return "/api/video/coach/$uuid";
  }
}
