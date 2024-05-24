class TrainingEndpoint {
  static const programs = "/api/programmes";
  static subPrograms({required int programId}) {
    return "/api/programme/${programId}/subprogrammes";
  }
}
