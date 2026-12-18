import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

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

/// Persists bookmarks, question history and language choice on the device.
/// Corrupt stored data loads as empty instead of crashing.
class SavedRepository {
  SavedRepository(this._prefs);

  final SharedPreferences _prefs;

  static const String bookmarksKey = 'qanoon_bookmarks';
  static const String questionsKey = 'qanoon_questions';
  static const String languageKey = 'qanoon_language_urdu';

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

  Future<void> clearAll() async {
    await _prefs.remove(bookmarksKey);
    await _prefs.remove(questionsKey);
  }
}
