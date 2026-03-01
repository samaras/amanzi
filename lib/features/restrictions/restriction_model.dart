enum RestrictionLevel { none, level1, level2, level3, level4, level5 }

class WaterRestriction {
  final String municipality;
  final String province;
  final RestrictionLevel currentLevel;
  final DateTime effectiveDate;
  final List<String> rules;
  final DateTime nextReviewDate;
  final String waterBoard;
  final String contact;

  WaterRestriction({
    required this.municipality,
    required this.province,
    required this.currentLevel,
    required this.effectiveDate,
    required this.rules,
    required this.nextReviewDate,
    required this.waterBoard,
    required this.contact,
  });
}
