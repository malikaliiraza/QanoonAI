import 'package:flutter_test/flutter_test.dart';
import 'package:qanoon_ai/data/guides.dart';

void main() {
  group('Guides data integrity', () {
    test('at least 15 guides exist', () {
      expect(kGuides.length, greaterThanOrEqualTo(15));
    });

    test('guide ids are unique', () {
      final ids = kGuides.map((g) => g.id).toList();
      expect(ids.toSet().length, ids.length);
    });

    test('every guide has non-empty EN and UR fields', () {
      for (final g in kGuides) {
        expect(g.titleEn.trim(), isNotEmpty, reason: g.id);
        expect(g.titleUr.trim(), isNotEmpty, reason: g.id);
        expect(g.categoryEn.trim(), isNotEmpty, reason: g.id);
        expect(g.categoryUr.trim(), isNotEmpty, reason: g.id);
        expect(g.summaryEn.trim(), isNotEmpty, reason: g.id);
        expect(g.summaryUr.trim(), isNotEmpty, reason: g.id);
        expect(g.cautionEn.trim(), isNotEmpty, reason: g.id);
        expect(g.cautionUr.trim(), isNotEmpty, reason: g.id);
      }
    });

    test('every guide has matching EN/UR steps and documents', () {
      for (final g in kGuides) {
        expect(g.stepsEn.length, greaterThanOrEqualTo(4), reason: g.id);
        expect(g.stepsUr.length, g.stepsEn.length, reason: g.id);
        expect(g.documentsEn.length, greaterThanOrEqualTo(3), reason: g.id);
        expect(g.documentsUr.length, g.documentsEn.length, reason: g.id);
        for (final step in [...g.stepsEn, ...g.stepsUr]) {
          expect(step.trim(), isNotEmpty, reason: g.id);
        }
      }
    });

    test('every guide has English, Roman Urdu and Urdu-script keywords', () {
      final urduScript = RegExp(r'[\u0600-\u06FF]');
      for (final g in kGuides) {
        expect(g.keywords.length, greaterThanOrEqualTo(8), reason: g.id);
        expect(
          g.keywords.any((k) => urduScript.hasMatch(k)),
          isTrue,
          reason: '${g.id} needs an Urdu-script keyword',
        );
        expect(
          g.keywords.any((k) => !urduScript.hasMatch(k)),
          isTrue,
          reason: '${g.id} needs a Latin-script keyword',
        );
      }
    });

    test('required topics are all present', () {
      final ids = kGuides.map((g) => g.id).toSet();
      expect(
        ids,
        containsAll(<String>{
          'fir-police-complaint',
          'arrest-rights',
          'tenant-landlord-rent',
          'cheque-dishonour',
          'consumer-complaint',
          'unpaid-salary-workplace',
          'family-maintenance-khula',
          'traffic-challan',
          'online-fraud-cybercrime',
          'harassment',
          'property-written-agreements',
          'court-notice-summons',
          'inheritance-basics',
          'cnic-nadra-correction',
          'utility-bill-dispute',
        }),
      );
    });

    test('guideById finds guides and returns null for unknown ids', () {
      expect(guideById('traffic-challan')?.id, 'traffic-challan');
      expect(guideById('does-not-exist'), isNull);
    });
  });
}
