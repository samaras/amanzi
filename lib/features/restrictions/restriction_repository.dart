import 'restriction_model.dart';

class RestrictionRepository {
  static List<WaterRestriction> loadRestrictions() {
    final now = DateTime.now();
    return [
      WaterRestriction(
        municipality: 'City of Johannesburg',
        province: 'Gauteng',
        currentLevel: RestrictionLevel.level1,
        effectiveDate: now.subtract(Duration(days: 10)),
        rules: [
          'No hosepipe watering between 6am-6pm',
          'Car washing with bucket only',
        ],
        nextReviewDate: now.add(Duration(days: 20)),
        waterBoard: 'Rand Water',
        contact: '011-123-4567',
      ),
      WaterRestriction(
        municipality: 'City of Tshwane',
        province: 'Gauteng',
        currentLevel: RestrictionLevel.level1,
        effectiveDate: now.subtract(Duration(days: 5)),
        rules: [
          'No hosepipe watering between 6am-6pm',
          'Car washing with bucket only',
        ],
        nextReviewDate: now.add(Duration(days: 25)),
        waterBoard: 'Rand Water',
        contact: '012-987-6543',
      ),
      WaterRestriction(
        municipality: 'Ekurhuleni',
        province: 'Gauteng',
        currentLevel: RestrictionLevel.level2,
        effectiveDate: now.subtract(Duration(days: 15)),
        rules: [
          'No garden watering except Tue/Thu before 9am',
          'Car washing with bucket only',
        ],
        nextReviewDate: now.add(Duration(days: 15)),
        waterBoard: 'Rand Water',
        contact: '011-222-3333',
      ),
      WaterRestriction(
        municipality: 'City of Cape Town',
        province: 'Western Cape',
        currentLevel: RestrictionLevel.level2,
        effectiveDate: now.subtract(Duration(days: 20)),
        rules: [
          'No garden watering except Tue/Thu before 9am',
          'Car washing with bucket only',
        ],
        nextReviewDate: now.add(Duration(days: 40)),
        waterBoard: 'DWS',
        contact: '021-555-1234',
      ),
      WaterRestriction(
        municipality: 'eThekwini',
        province: 'KwaZulu-Natal',
        currentLevel: RestrictionLevel.level1,
        effectiveDate: now.subtract(Duration(days: 8)),
        rules: [
          'No hosepipe watering between 6am-6pm',
          'Car washing with bucket only',
        ],
        nextReviewDate: now.add(Duration(days: 22)),
        waterBoard: 'Umgeni Water',
        contact: '031-777-8888',
      ),
      WaterRestriction(
        municipality: 'Buffalo City',
        province: 'Eastern Cape',
        currentLevel: RestrictionLevel.level3,
        effectiveDate: now.subtract(Duration(days: 30)),
        rules: ['No outdoor water use', 'Pool top-up prohibited'],
        nextReviewDate: now.add(Duration(days: 60)),
        waterBoard: 'Amatola Water',
        contact: '043-321-4321',
      ),
    ];
  }
}
