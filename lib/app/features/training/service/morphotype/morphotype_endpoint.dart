class MorphotypeEndPoint {
  static const morphotypes = "/api/training/categories";
  static morphotypeCategory({required int categoryId}) {
    return "/api/training/category/$categoryId/morphotypes";
  }

  static subMorphotypeTrajectories({required int subMorphotypeId}) {
    return "/api/training/morphotype/$subMorphotypeId/trajectories";
  }

  static subMorphotypeCategoryDetails({required int subMorphotypeId}) {
    return "/api/training/morphotype/trajectory/$subMorphotypeId/morphotype-details";
  }
}
