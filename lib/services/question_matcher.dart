import '../data/guides.dart';
import '../models/guide.dart';

/// One guide matched against a user question.
class GuideMatch {
  const GuideMatch({
    required this.guide,
    required this.score,
    required this.matchedKeywords,
  });

  final Guide guide;

  /// Higher is a stronger match. Zero-score guides are never returned.
  final int score;

  /// The keywords that actually matched, shown to the user for transparency.
  final List<String> matchedKeywords;
}

/// Rule-based keyword matcher. It never invents an answer: it only ranks the
/// built-in guides, and returns an empty list when nothing matches so the UI
/// can honestly say no guide matched.
class QuestionMatcher {
  const QuestionMatcher([this.guides = kGuides]);

  final List<Guide> guides;

  /// Normalises text for matching: lowercase, punctuation removed, spaces
  /// collapsed. Urdu script letters are kept as-is.
  static String normalize(String input) {
    final lower = input.toLowerCase();
    final cleaned = lower.replaceAll(RegExp(r'[^\w\s\u0600-\u06FF]'), ' ');
    return cleaned.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  /// Returns up to [limit] best-matching guides, strongest first.
  List<GuideMatch> match(String question, {int limit = 3}) {
    final normalized = normalize(question);
    if (normalized.isEmpty) return const [];
    final padded = ' $normalized ';
    final tokens = normalized.split(' ').toSet();

    final results = <GuideMatch>[];
    for (final guide in guides) {
      var score = 0;
      final matched = <String>[];
      for (final keyword in guide.keywords) {
        final key = normalize(keyword);
        if (key.isEmpty) continue;
        if (key.contains(' ')) {
          // Multi-word phrase: strong signal when the whole phrase appears.
          if (padded.contains(' $key ')) {
            score += 10 + key.split(' ').length * 2;
            matched.add(keyword);
          }
        } else if (tokens.contains(key)) {
          score += 5;
          matched.add(keyword);
        } else if (key.length >= 4 &&
            tokens.any((t) => t.length >= 4 && (t.startsWith(key) || key.startsWith(t)))) {
          // Light stemming: "arrested" ~ "arrest", "cheques" ~ "cheque".
          score += 2;
          matched.add(keyword);
        }
      }
      // Title words also count, so typing a guide's topic finds it.
      for (final word in normalize(guide.titleEn).split(' ')) {
        if (word.length >= 4 && tokens.contains(word)) score += 3;
      }
      if (score > 0) {
        results.add(GuideMatch(
          guide: guide,
          score: score,
          matchedKeywords: matched,
        ));
      }
    }
    results.sort((a, b) => b.score.compareTo(a.score));
    return results.take(limit).toList();
  }
}
