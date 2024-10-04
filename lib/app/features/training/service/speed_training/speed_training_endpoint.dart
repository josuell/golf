class SpeedTrainingEndPoint {
  static const speedTrainings = "/api/speed-trainings";
  static subTheme({required String speedTraining}) {
    return "/api/speed-trainings/$speedTraining/sub-theme";
  }

  static issues({required String subTheme}) {
    return "/api/speed-trainings/sub-theme/$subTheme/issues";
  }

  static issueDetails({required int issue}) {
    return "/api/speed-trainings/sub-theme/issues/$issue";
  }
}
