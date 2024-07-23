class FaultEndpoint {
  static const String list = "/api/training-faults";
  static String details({required String faultUuid}) =>
      "/api/training-faults/faults/$faultUuid";
}
