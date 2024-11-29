enum SituationType { plat, pente, rough, fairway }

extension SituationTypeExtenstion on SituationType {
  int get gameSectorIndex {
    switch (this) {
      case SituationType.plat:
        return 1;
      case SituationType.pente:
        return 2;
      case SituationType.rough:
        return 3;
      case SituationType.fairway:
        return 4;
      default:
        return 1;
    }
  }
}
