import 'package:flutter_test/flutter_test.dart';
import 'package:qanoon_ai/services/saved_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<SavedRepository> repoWith(Map<String, Object> values) async {
    SharedPreferences.setMockInitialValues(values);
    return SavedRepository(await SharedPreferences.getInstance());
  }

  group('SavedRepository', () {
    test('bookmarks persist across repository instances', () async {
      final repo = await repoWith({});
      await repo.saveBookmarks(['fir-police-complaint', 'traffic-challan']);
      final reopened = SavedRepository(await SharedPreferences.getInstance());
      expect(reopened.loadBookmarks(),
          ['fir-police-complaint', 'traffic-challan']);
    });

    test('questions persist with guide id and timestamp', () async {
      final repo = await repoWith({});
      final when = DateTime(2026, 12, 18, 10, 30);
      await repo.saveQuestions([
        SavedQuestion(
            question: 'cheque bounce?', guideId: 'cheque-dishonour', askedAt: when),
        SavedQuestion(question: 'biryani?', guideId: null, askedAt: when),
      ]);
      final loaded = repo.loadQuestions();
      expect(loaded.length, 2);
      expect(loaded.first.guideId, 'cheque-dishonour');
      expect(loaded.first.askedAt, when);
      expect(loaded.last.guideId, isNull);
    });

    test('corrupt question data loads empty instead of crashing', () async {
      final repo = await repoWith({SavedRepository.questionsKey: 'not json {'});
      expect(repo.loadQuestions(), isEmpty);
    });

    test('wrong-type question data loads empty', () async {
      final repo = await repoWith({SavedRepository.questionsKey: '{"a":1}'});
      expect(repo.loadQuestions(), isEmpty);
    });

    test('partially corrupt entries are skipped, valid ones kept', () async {
      final repo = await repoWith({
        SavedRepository.questionsKey:
            '[{"q":"ok?","g":null,"t":"2026-12-18T10:00:00.000"},{"bad":true},42]',
      });
      final loaded = repo.loadQuestions();
      expect(loaded.length, 1);
      expect(loaded.single.question, 'ok?');
    });

    test('language choice persists', () async {
      final repo = await repoWith({});
      expect(repo.loadUrdu(), isFalse);
      await repo.saveUrdu(true);
      expect(repo.loadUrdu(), isTrue);
    });

    test('clearAll removes bookmarks and questions', () async {
      final repo = await repoWith({});
      await repo.saveBookmarks(['traffic-challan']);
      await repo.saveQuestions([
        SavedQuestion(question: 'q', guideId: null, askedAt: DateTime(2026)),
      ]);
      await repo.clearAll();
      expect(repo.loadBookmarks(), isEmpty);
      expect(repo.loadQuestions(), isEmpty);
    });

    test('empty storage loads empty lists', () async {
      final repo = await repoWith({});
      expect(repo.loadBookmarks(), isEmpty);
      expect(repo.loadQuestions(), isEmpty);
    });
  });
}
