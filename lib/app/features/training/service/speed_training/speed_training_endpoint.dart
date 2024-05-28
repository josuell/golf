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
}
