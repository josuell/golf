class HelperEndPoint {
  static const onBoarding = "/api/parameter/homepage";
  static const shareLink = "/api/utils/sharelink";
  static viewedVideo(String uuid) {
    return "/api/sub-program/complete-plan/video/$uuid";
  }
}
