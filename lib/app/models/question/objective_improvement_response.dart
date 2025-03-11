class ObjectiveImprovementResponse {
  int gameSectorID;
  int responseImprovementID;

  ObjectiveImprovementResponse({
    required this.gameSectorID,
    required this.responseImprovementID,
  });

  set setParameters(ObjectiveImprovementResponse parameters) {
    gameSectorID = parameters.gameSectorID;
    responseImprovementID = parameters.responseImprovementID;
  }
}
