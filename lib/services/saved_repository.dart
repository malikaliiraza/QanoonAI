import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/important_date.dart';
import '../models/visit_entry.dart';
import 'guide_checklist.dart';

/// A question the user asked, kept in history with the guide it matched.
class SavedQuestion {
  const SavedQuestion({
    required this.question,
    required this.guideId,
    required this.askedAt,
  });

  final String question;

  /// Id of the best-matching guide, or null when nothing matched.
  final String? guideId;
  final DateTime askedAt;

  Map<String, Object?> toJson() => {
    'q': question,
    'g': guideId,
    't': askedAt.toIso8601String(),
  };

  static SavedQuestion? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final q = raw['q'];
    final t = raw['t'];
    if (q is! String || q.isEmpty || t is! String) return null;
    final parsed = DateTime.tryParse(t);
    if (parsed == null) return null;
    final g = raw['g'];
    return SavedQuestion(
      question: q,
      guideId: g is String ? g : null,
      askedAt: parsed,
    );
  }
}

/// Persists bookmarks, question history, language, province choice,
/// guide preparation checklists, important dates and the visit
/// and call log on the device.
/// Corrupt stored data loads as empty instead of crashing.
class SavedRepository {
  SavedRepository(this._prefs);

  final SharedPreferences _prefs;

  static const String bookmarksKey = 'qanoon_bookmarks';
  static const String questionsKey = 'qanoon_questions';
  static const String languageKey = 'qanoon_language_urdu';
  static const String provinceKey = 'qanoon_province_id';
  static const String checklistsKey = 'qanoon_guide_checklists';
  static const String importantDatesKey = 'qanoon_important_dates';
  static const String visitLogKey = 'qanoon_visit_log';

  static Future<SavedRepository> open() async =>
      SavedRepository(await SharedPreferences.getInstance());

  // --- Bookmarks -----------------------------------------------------------

  List<String> loadBookmarks() {
    try {
      return _prefs.getStringList(bookmarksKey) ?? const [];
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveBookmarks(List<String> guideIds) =>
      _prefs.setStringList(bookmarksKey, guideIds);

  // --- Question history ----------------------------------------------------

  List<SavedQuestion> loadQuestions() {
    try {
      final raw = _prefs.getString(questionsKey);
      if (raw == null || raw.isEmpty) return const [];
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return decoded
          .map(SavedQuestion.fromJson)
          .whereType<SavedQuestion>()
          .toList();
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveQuestions(List<SavedQuestion> questions) => _prefs.setString(
    questionsKey,
    jsonEncode(questions.map((q) => q.toJson()).toList()),
  );

  // --- Language ------------------------------------------------------------

  bool loadUrdu() {
    try {
      return _prefs.getBool(languageKey) ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<void> saveUrdu(bool urdu) => _prefs.setBool(languageKey, urdu);

  // --- Province ------------------------------------------------------------

  /// Selected province id, or null when the user has not selected one.
  /// Unknown or corrupt values are returned as stored and validated by
  /// provinceById, which treats them as no selection.
  String? loadProvinceId() {
    try {
      final id = _prefs.getString(provinceKey);
      return (id == null || id.isEmpty) ? null : id;
    } catch (_) {
      return null;
    }
  }

  Future<void> saveProvinceId(String? provinceId) async {
    if (provinceId == null) {
      await _prefs.remove(provinceKey);
    } else {
      await _prefs.setString(provinceKey, provinceId);
    }
  }

  // --- Guide preparation checklists ----------------------------------------

  GuideChecklists loadChecklists() {
    try {
      final raw = _prefs.getString(checklistsKey);
      if (raw == null || raw.isEmpty) return const GuideChecklists.empty();
      return GuideChecklists.fromJson(jsonDecode(raw));
    } catch (_) {
      return const GuideChecklists.empty();
    }
  }

  Future<void> saveChecklists(GuideChecklists checklists) =>
      _prefs.setString(checklistsKey, jsonEncode(checklists.toJson()));

  // --- Important dates -----------------------------------------------------

  List<ImportantDate> loadImportantDates() {
    try {
      final raw = _prefs.getString(importantDatesKey);
      if (raw == null || raw.isEmpty) return const [];
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return decoded
          .map(ImportantDate.fromJson)
          .whereType<ImportantDate>()
          .toList();
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveImportantDates(List<ImportantDate> dates) =>
      _prefs.setString(
        importantDatesKey,
        jsonEncode(dates.map((d) => d.toJson()).toList()),
      );

  // --- Visit and call log --------------------------------------------------

  List<VisitEntry> loadVisitEntries() {
    try {
      final raw = _prefs.getString(visitLogKey);
      if (raw == null || raw.isEmpty) return const [];
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return decoded.map(VisitEntry.fromJson).whereType<VisitEntry>().toList();
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveVisitEntries(List<VisitEntry> entries) => _prefs.setString(
    visitLogKey,
    jsonEncode(entries.map((e) => e.toJson()).toList()),
  );

  Future<void> clearAll() async {
    await _prefs.remove(bookmarksKey);
    await _prefs.remove(questionsKey);
    await _prefs.remove(checklistsKey);
    await _prefs.remove(importantDatesKey);
    await _prefs.remove(visitLogKey);
  }
}
