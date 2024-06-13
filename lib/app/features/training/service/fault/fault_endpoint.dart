class FaultEndpoint {
  static const String list = "/api/training-faults";
  static String details ({required int faultId}) => "/api/training-faults/faults/$faultId";
}
