import 'package:inside_golf_mobile/app/models/plan/plan_created_model.dart';

class PlanEndpoint {
  static const planDuration = "/api/plan/training-time/parameters";
  static const sectornThemePlan = "/api/plan/training-sector/parameters";
  static const listImportVideo = "/api/plan/training/parameters/import/menu";
  static const weekPlans = "/api/training/plans/user/week";
  static const dayPlan = "/api/training/plans/user/day";
  static const deletePlans = "/api/training/plans/user/delete";

  static listVideoCategory({required String videoTypeUuid}) {
    return "/api/plan/training/parameters/import/videos/categories?uuid=$videoTypeUuid";
  }

  static listSubThemeVideoCategory(
      {required String uuid, required String category}) {
    return "/api/plan/training/parameters/import/videos/sub-theme?uuid=$uuid&category=$category";
  }

  static listStepPlan({required String uuid, required String category}) {
    return "/api/plan/training/parameters/import/videos/under/sub-theme?uuid=$uuid&category=$category";
  }

  static createPlan({required PlanCreatedModel plan}) {
    return "/api/training/plan/create-plan";
  }
}
