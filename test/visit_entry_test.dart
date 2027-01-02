import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:qanoon_ai/models/important_date.dart';
import 'package:qanoon_ai/models/visit_entry.dart';
import 'package:qanoon_ai/services/saved_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  VisitEntry entry(
    String id,
    String date, {
    String place = 'Police station',
    String person = '',
    String note = '',
    String nextStep = '',
  }) => VisitEntry(
    id: id,
    place: place,
    date: parseDateKey(date)!,
    person: person,
    note: note,
    nextStep: nextStep,
  );

  group('VisitEntry', () {
    test('json round trip keeps every field', () {
      final original = entry(
        '1',
        '2027-01-02',
        place: 'Court',
        person: 'Clerk',
        note: 'Told to come again',
        nextStep: 'Bring CNIC copy',
      );
      final restored = VisitEntry.fromJson(
        jsonDecode(jsonEncode(original.toJson())),
      );
      expect(restored, original);
    });

    test('stored values are trimmed', () {
      final restored = VisitEntry.fromJson({
        'id': ' 1 ',
        'place': '  Landlord  ',
        'date': '2027-01-02',
        'person': '  Owner ',
        'note': ' Rent discussed ',
        'nextStep': ' Pay by Friday ',
      });
      expect(restored?.id, '1');
      expect(restored?.place, 'Landlord');
      expect(restored?.person, 'Owner');
      expect(restored?.note, 'Rent discussed');
      expect(restored?.nextStep, 'Pay by Friday');
    });

    test('invalid stored entries are refused', () {
      expect(VisitEntry.fromJson(null), isNull);
      expect(VisitEntry.fromJson('not a map'), isNull);
      expect(
        VisitEntry.fromJson({'place': 'Court', 'date': '2027-01-02'}),
        isNull,
      );
      expect(
        VisitEntry.fromJson({
          'id': '  ',
          'place': 'Court',
          'date': '2027-01-02',
        }),
        isNull,
      );
      expect(
        VisitEntry.fromJson({'id': '1', 'place': '  ', 'date': '2027-01-02'}),
        isNull,
      );
      expect(
        VisitEntry.fromJson({
          'id': '1',
          'place': 'Court',
          'date': '02-01-2027',
        }),
        isNull,
      );
      expect(
        VisitEntry.fromJson({
          'id': '1',
          'place': 'Court',
          'date': '2027-02-31',
        }),
        isNull,
      );
    });

    test('optional fields default to empty when missing or wrong type', () {
      final restored = VisitEntry.fromJson({
        'id': '1',
        'place': 'Lawyer office',
        'date': '2027-01-02',
        'person': 42,
      });
      expect(restored?.person, '');
      expect(restored?.note, '');
      expect(restored?.nextStep, '');
    });
  });

  group('sorting', () {
    test('newest date first, same day most recently added first', () {
      final sorted = sortVisitEntries([
        entry('old', '2026-12-01'),
        entry('same-day-first', '2027-01-02'),
        entry('middle', '2026-12-20'),
        entry('same-day-second', '2027-01-02'),
      ]);
      expect(sorted.map((e) => e.id).toList(), [
        'same-day-second',
        'same-day-first',
        'middle',
        'old',
      ]);
    });

    test('count helper counts every entry', () {
      expect(visitEntryCount(const []), 0);
      expect(
        visitEntryCount([entry('1', '2027-01-02'), entry('2', '2027-01-01')]),
        2,
      );
    });
  });

  group('repository', () {
    test('visit entries survive a save and load', () async {
      SharedPreferences.setMockInitialValues({});
      final repo = SavedRepository(await SharedPreferences.getInstance());
      final entries = [
        entry('1', '2027-01-02', person: 'Clerk', nextStep: 'Return Monday'),
      ];
      await repo.saveVisitEntries(entries);
      expect(repo.loadVisitEntries(), entries);
    });

    test('corrupt stored log loads as empty', () async {
      SharedPreferences.setMockInitialValues({
        SavedRepository.visitLogKey: 'not json',
      });
      final repo = SavedRepository(await SharedPreferences.getInstance());
      expect(repo.loadVisitEntries(), isEmpty);
    });

    test('invalid entries are skipped, valid ones kept', () async {
      SharedPreferences.setMockInitialValues({
        SavedRepository.visitLogKey: jsonEncode([
          entry('1', '2027-01-02').toJson(),
          {'id': '2', 'place': '', 'date': '2027-01-02'},
          42,
          {'id': '3', 'place': 'Court', 'date': 'bad'},
        ]),
      });
      final repo = SavedRepository(await SharedPreferences.getInstance());
      final loaded = repo.loadVisitEntries();
      expect(loaded.length, 1);
      expect(loaded.single.id, '1');
    });

    test('clear all removes the visit log', () async {
      SharedPreferences.setMockInitialValues({});
      final repo = SavedRepository(await SharedPreferences.getInstance());
      await repo.saveVisitEntries([entry('1', '2027-01-02')]);
      await repo.clearAll();
      expect(repo.loadVisitEntries(), isEmpty);
    });
  });
}
