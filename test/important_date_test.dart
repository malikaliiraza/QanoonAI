import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:qanoon_ai/models/important_date.dart';
import 'package:qanoon_ai/services/saved_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final today = DateTime(2026, 12, 30);

  ImportantDate entry(String id, String date, {String note = ''}) =>
      ImportantDate(
        id: id,
        title: 'Date $id',
        date: parseDateKey(date)!,
        note: note,
      );

  group('ImportantDate', () {
    test('json round trip keeps title, date and note', () {
      final original = entry('1', '2027-01-15', note: 'Bring CNIC copy');
      final restored = ImportantDate.fromJson(
        jsonDecode(jsonEncode(original.toJson())),
      );
      expect(restored, original);
    });

    test('invalid stored entries are refused', () {
      expect(ImportantDate.fromJson(null), isNull);
      expect(ImportantDate.fromJson({'id': '1'}), isNull);
      expect(
        ImportantDate.fromJson({'id': '1', 'title': '  ', 'date': '2027-01-15'}),
        isNull,
      );
      expect(
        ImportantDate.fromJson({
          'id': '1',
          'title': 'Court',
          'date': '15-01-2027',
        }),
        isNull,
      );
    });

    test('impossible calendar dates are refused', () {
      expect(parseDateKey('2026-02-31'), isNull);
      expect(parseDateKey('2026-13-01'), isNull);
      expect(parseDateKey('2028-02-29'), DateTime(2028, 2, 29));
    });
  });

  group('daysFromToday', () {
    test('today, tomorrow and yesterday', () {
      expect(daysFromToday(today, today), 0);
      expect(daysFromToday(DateTime(2026, 12, 31), today), 1);
      expect(daysFromToday(DateTime(2026, 12, 29), today), -1);
    });

    test('crosses month and year boundaries', () {
      expect(daysFromToday(DateTime(2027, 1, 9), today), 10);
      expect(daysFromToday(DateTime(2026, 12, 20), today), -10);
    });

    test('time of day never changes the count', () {
      expect(
        daysFromToday(DateTime(2026, 12, 31, 23, 59), DateTime(2026, 12, 30, 1)),
        1,
      );
    });
  });

  group('sorting', () {
    test('upcoming soonest first, then past most recent first', () {
      final sorted = sortImportantDates([
        entry('past-old', '2026-12-01'),
        entry('later', '2027-02-01'),
        entry('past-recent', '2026-12-29'),
        entry('soon', '2027-01-02'),
        entry('today', '2026-12-30'),
      ], today);
      expect(sorted.map((d) => d.id).toList(), [
        'today',
        'soon',
        'later',
        'past-recent',
        'past-old',
      ]);
    });

    test('next date and upcoming count ignore past dates', () {
      final dates = [
        entry('past', '2026-12-01'),
        entry('later', '2027-02-01'),
        entry('soon', '2027-01-02'),
      ];
      expect(nextImportantDate(dates, today)?.id, 'soon');
      expect(upcomingCount(dates, today), 2);
      expect(nextImportantDate([entry('past', '2026-12-01')], today), isNull);
    });
  });

  group('repository', () {
    test('important dates survive a save and load', () async {
      SharedPreferences.setMockInitialValues({});
      final repo = SavedRepository(await SharedPreferences.getInstance());
      final dates = [entry('1', '2027-01-15', note: 'Notice reply')];
      await repo.saveImportantDates(dates);
      expect(repo.loadImportantDates(), dates);
    });

    test('corrupt stored dates load as empty', () async {
      SharedPreferences.setMockInitialValues({
        SavedRepository.importantDatesKey: 'not json',
      });
      final repo = SavedRepository(await SharedPreferences.getInstance());
      expect(repo.loadImportantDates(), isEmpty);
    });

    test('clear all removes important dates', () async {
      SharedPreferences.setMockInitialValues({});
      final repo = SavedRepository(await SharedPreferences.getInstance());
      await repo.saveImportantDates([entry('1', '2027-01-15')]);
      await repo.clearAll();
      expect(repo.loadImportantDates(), isEmpty);
    });
  });
}
