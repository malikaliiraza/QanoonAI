import 'important_date.dart';

/// A visit or call the user recorded for their own matter, for example
/// going to a police station or court, or speaking to a landlord or a
/// lawyer's office.
///
/// The app only records what the user writes. It does not contact anyone
/// and does not check what was said. This is general information only,
/// not legal advice.
class VisitEntry {
  const VisitEntry({
    required this.id,
    required this.place,
    required this.date,
    this.person = '',
    this.note = '',
    this.nextStep = '',
  });

  final String id;

  /// Place or office visited, or who was called. Required.
  final String place;

  /// Date only. Any time part is ignored by the helpers below.
  final DateTime date;

  /// Person met or spoken to, if the user noted one.
  final String person;

  /// What was said or happened, in the user's own words.
  final String note;

  /// Next step the user noted for themselves.
  final String nextStep;

  Map<String, Object?> toJson() => {
    'id': id,
    'place': place,
    'date': dateKey(date),
    'person': person,
    'note': note,
    'nextStep': nextStep,
  };

  static VisitEntry? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final id = raw['id'];
    final place = raw['place'];
    final date = raw['date'];
    if (id is! String || id.trim().isEmpty) return null;
    if (place is! String || place.trim().isEmpty) return null;
    if (date is! String) return null;
    final parsed = parseDateKey(date);
    if (parsed == null) return null;
    final person = raw['person'];
    final note = raw['note'];
    final nextStep = raw['nextStep'];
    return VisitEntry(
      id: id.trim(),
      place: place.trim(),
      date: parsed,
      person: person is String ? person.trim() : '',
      note: note is String ? note.trim() : '',
      nextStep: nextStep is String ? nextStep.trim() : '',
    );
  }

  @override
  bool operator ==(Object other) =>
      other is VisitEntry &&
      other.id == id &&
      other.place == place &&
      other.date == date &&
      other.person == person &&
      other.note == note &&
      other.nextStep == nextStep;

  @override
  int get hashCode => Object.hash(id, place, date, person, note, nextStep);
}

/// Newest date first. Entries on the same day show most recently added
/// first, so the latest thing the user recorded for that day is on top.
List<VisitEntry> sortVisitEntries(List<VisitEntry> entries) {
  final indexed = entries.asMap().entries.toList();
  indexed.sort((a, b) {
    final byDay =
        DateTime.utc(
          b.value.date.year,
          b.value.date.month,
          b.value.date.day,
        ).compareTo(
          DateTime.utc(a.value.date.year, a.value.date.month, a.value.date.day),
        );
    if (byDay != 0) return byDay;
    return b.key.compareTo(a.key);
  });
  return indexed.map((e) => e.value).toList();
}

/// How many visits or calls are recorded in total.
int visitEntryCount(List<VisitEntry> entries) => entries.length;
