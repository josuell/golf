class SpeedTrainingEndpoint {
  static const programs = "/api/programmes";
  static subPrograms({required int programId}) {
    return "/api/programme/${programId}/subprogrammes";
  }

  static subProgramDetails({required int subProgramId}) {
    return "/api/programme/subprogrammes/details/$subProgramId";
  }

  static completePlan({required int subProgramId}) {
    return "/api/subprogramme/$subProgramId/complet-plan";
  }

  static const speedTrainings = "/api/speed-trainings";
  static subTheme({required int speedTraining}) {
    return "/api/speed-training/$speedTraining/sub-theme";
  }

  static issues({required int subTheme}) {
    return "/api/speed-trainings/sub-theme/$subTheme/issues";
  }

  static issueDetails({required int issue}) {
    return "/api/speed-trainings/sub-theme/issues/$issue";
  }
}
