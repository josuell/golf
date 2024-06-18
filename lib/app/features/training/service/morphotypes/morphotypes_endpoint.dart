class MorphotypesEndpoint {
  static const categories = "/api/training/categories";
  static morphotypes({required int categoryId}) {
    return "/api/training/category/$categoryId/morphotypes";
  }

  static trajectories({required int morphotypeId}) {
    return "/api/training/morphotype/$morphotypeId/trajectories";
  }

  static details({required int trajectoryId}) {
    return "/api/training/morphotype/trajectory/$trajectoryId/morphotype-details";
  }
}
