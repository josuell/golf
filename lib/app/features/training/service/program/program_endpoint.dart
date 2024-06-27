class ProgramEndPoint {
  static const programs = "/api/programmes";

  static subPrograms({required int programId}) {
    return "/api/programme/$programId/subprogrammes";
  }

  static subProgramDetails({required int subProgramId}) {
    return "/api/programme/subprogrammes/details/$subProgramId";
  }

  static completePlan({required int subProgramId}) {
    return "/api/subprogramme/$subProgramId/complet-plan";
  }

  static stepProgram({required int programId}) {
    return '/api/sub-programme/complete-plan/$programId/steps';
  }

  static completeVideoStep({required int videoUuid}) {
    return '/api/sub-program/complete-plan/video/completed/$videoUuid';
  }

  static formSheet({required int stepPlanId}) {
    return "/api/sub-step/$stepPlanId/fiche";
  }

  static acquiredStep({required String videoUuId}) => "http://54.37.227.218:5001/api/video/completed/$videoUuId";
}
