class ProgramEndPoint {
  static const programs = "/api/programmes";

  static subPrograms({required String programUuid}) {
    return "/api/programme/$programUuid/subprogrammes";
  }

  static subProgramDetails({required String subProgramUuid}) {
    return "/api/programme/subprogrammes/details/$subProgramUuid";
  }

  static completePlan({required String subProgramUuid}) {
    return "/api/subprogramme/$subProgramUuid/complet-plan";
  }

  static stepProgram({required String programUuid}) {
    return '/api/sub-programme/complete-plan/$programUuid/steps';
  }

  static completeVideoStep({required String videoUuid}) {
    return '/api/sub-program/complete-plan/video/completed/$videoUuid';
  }

  static formSheet({required int stepPlanId}) {
    return "/api/sub-step/$stepPlanId/fiche";
  }

  static acquiredStep({required String videoUuId}) =>
      "/api/video/completed/$videoUuId";
  static uncompletedStep({required String videoUuId}) =>
      "/api/video/uncompleted/$videoUuId";
}
