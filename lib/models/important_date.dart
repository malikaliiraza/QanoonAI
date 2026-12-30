/// A date the user wrote down for their own matter, for example a court
/// date printed on a notice or a date they agreed to reply by.
///
/// The app only records the date the user entered. It never calculates a
/// legal deadline, and it sends no reminder.
class ImportantDate {
  const ImportantDate({
    required this.id,
    required this.title,
    required this.date,
    this.note = '',
  });

  final String id;
  final String title;

  /// Date only. Any time part is ignored by the helpers below.
  final DateTime date;
  final String note;

  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'date': dateKey(date),
    'note': note,
  };

  static ImportantDate? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final id = raw['id'];
    final title = raw['title'];
    final date = raw['date'];
    if (id is! String || id.isEmpty) return null;
    if (title is! String || title.trim().isEmpty) return null;
    if (date is! String) return null;
    final parsed = parseDateKey(date);
    if (parsed == null) return null;
    final note = raw['note'];
    return ImportantDate(
      id: id,
      title: title.trim(),
      date: parsed,
      note: note is String ? note.trim() : '',
    );
  }

  @override
  bool operator ==(Object other) =>
      other is ImportantDate &&
      other.id == id &&
      other.title == title &&
      other.date == date &&
      other.note == note;

  @override
  int get hashCode => Object.hash(id, title, date, note);
}

/// yyyy-MM-dd for a date, ignoring any time part.
String dateKey(DateTime date) {
  final y = date.year.toString().padLeft(4, '0');
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

/// Parses a strict yyyy-MM-dd key. Returns null for anything else,
/// including impossible dates such as 2026-02-31.
DateTime? parseDateKey(String key) {
  final match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(key.trim());
  if (match == null) return null;
  final year = int.parse(match.group(1)!);
  final month = int.parse(match.group(2)!);
  final day = int.parse(match.group(3)!);
  final parsed = DateTime(year, month, day);
  if (parsed.year != year || parsed.month != month || parsed.day != day) {
    return null;
  }
  return parsed;
}

DateTime _dayOnly(DateTime date) => DateTime(date.year, date.month, date.day);

/// Whole days from [today] to [date]. Positive means the date is ahead,
/// zero means today, negative means it has passed. Time of day and
/// daylight saving shifts never change the count.
int daysFromToday(DateTime date, DateTime today) {
  final a = DateTime.utc(date.year, date.month, date.day);
  final b = DateTime.utc(today.year, today.month, today.day);
  return a.difference(b).inDays;
}

/// Upcoming dates first, soonest first. Past dates after them, most
/// recent first. Dates on the same day keep their entered order.
List<ImportantDate> sortImportantDates(
  List<ImportantDate> dates,
  DateTime today,
) {
  final indexed = dates.asMap().entries.toList();
  indexed.sort((a, b) {
    final da = daysFromToday(a.value.date, today);
    final db = daysFromToday(b.value.date, today);
    final aPast = da < 0;
    final bPast = db < 0;
    if (aPast != bPast) return aPast ? 1 : -1;
    final byDay = aPast ? db.compareTo(da) : da.compareTo(db);
    if (byDay != 0) return byDay;
    return a.key.compareTo(b.key);
  });
  return indexed.map((e) => e.value).toList();
}

/// The next date that is today or ahead, or null when there is none.
ImportantDate? nextImportantDate(List<ImportantDate> dates, DateTime today) {
  for (final entry in sortImportantDates(dates, today)) {
    if (daysFromToday(entry.date, today) >= 0) return entry;
  }
  return null;
}

/// How many recorded dates are today or ahead.
int upcomingCount(List<ImportantDate> dates, DateTime today) => dates
    .where((d) => daysFromToday(_dayOnly(d.date), today) >= 0)
    .length;
