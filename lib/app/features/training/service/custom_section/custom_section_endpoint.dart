class CustomSectionEndpoint {
  static const String list = '/api/training/homepage/sections';
  static String customVideoCategory(int videoCateId) =>
      '/api/training/homepage/sections/$videoCateId/categories';
}
