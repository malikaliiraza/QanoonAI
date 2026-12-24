import 'package:flutter_test/flutter_test.dart';
import 'package:qanoon_ai/models/province.dart';
import 'package:qanoon_ai/services/saved_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('province data', () {
    test('has the four provinces plus three regions, unique ids', () {
      expect(kProvinces.length, 7);
      expect(kProvinces.map((p) => p.id).toSet().length, 7);
      expect(
        kProvinces.map((p) => p.id),
        containsAll([
          'punjab',
          'sindh',
          'khyber-pakhtunkhwa',
          'balochistan',
          'gilgit-baltistan',
          'azad-jammu-kashmir',
          'islamabad',
        ]),
      );
    });

    test('every province has English and Urdu name and note', () {
      for (final province in kProvinces) {
        expect(province.nameEn, isNotEmpty, reason: province.id);
        expect(province.nameUr, isNotEmpty, reason: province.id);
        expect(province.noteEn.length, greaterThan(80), reason: province.id);
        expect(province.noteUr.length, greaterThan(80), reason: province.id);
        expect(province.name(false), province.nameEn);
        expect(province.name(true), province.nameUr);
        expect(province.note(false), province.noteEn);
        expect(province.note(true), province.noteUr);
      }
    });

    test('notes stay general, with no fees or promised outcomes', () {
      for (final province in kProvinces) {
        final note = province.noteEn.toLowerCase();
        expect(note, isNot(contains('rs.')), reason: province.id);
        expect(note, isNot(contains('guarantee')), reason: province.id);
        expect(note, contains('confirm'), reason: province.id);
      }
    });

    test('provinceById resolves valid ids and rejects unknown ones', () {
      expect(provinceById('punjab')?.nameEn, 'Punjab');
      expect(provinceById('islamabad')?.nameUr, 'اسلام آباد');
      expect(provinceById(null), isNull);
      expect(provinceById(''), isNull);
      expect(provinceById('not-a-province'), isNull);
    });
  });

  group('province persistence', () {
    test('selection is saved, loaded and cleared', () async {
      SharedPreferences.setMockInitialValues({});
      final repo = SavedRepository(await SharedPreferences.getInstance());
      expect(repo.loadProvinceId(), isNull);

      await repo.saveProvinceId('sindh');
      expect(repo.loadProvinceId(), 'sindh');
      expect(provinceById(repo.loadProvinceId())?.nameEn, 'Sindh');

      await repo.saveProvinceId(null);
      expect(repo.loadProvinceId(), isNull);
    });

    test('unknown stored id loads as no selection through provinceById',
        () async {
      SharedPreferences.setMockInitialValues({
        SavedRepository.provinceKey: 'old-unknown-value',
      });
      final repo = SavedRepository(await SharedPreferences.getInstance());
      expect(provinceById(repo.loadProvinceId()), isNull);
    });
  });
}
