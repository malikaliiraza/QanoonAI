import 'package:flutter_test/flutter_test.dart';
import 'package:qanoon_ai/data/guides.dart';
import 'package:qanoon_ai/services/guide_checklist.dart';
import 'package:qanoon_ai/services/saved_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final guide = kGuides.first;

  test('toggle ticks and unticks a step for one guide only', () {
    var state = const GuideChecklists.empty();
    state = state.toggle(guide.id, GuideChecklists.stepKey(0));
    expect(state.isChecked(guide.id, GuideChecklists.stepKey(0)), isTrue);
    expect(state.isChecked(kGuides[1].id, GuideChecklists.stepKey(0)), isFalse);
    state = state.toggle(guide.id, GuideChecklists.stepKey(0));
    expect(state.isChecked(guide.id, GuideChecklists.stepKey(0)), isFalse);
    expect(state.isEmpty, isTrue);
  });

  test('progress counts steps and documents against the guide total', () {
    var state = const GuideChecklists.empty()
        .toggle(guide.id, GuideChecklists.stepKey(0))
        .toggle(guide.id, GuideChecklists.stepKey(1))
        .toggle(guide.id, GuideChecklists.documentKey(0));
    final (done, total) = state.progressFor(guide);
    expect(done, 3);
    expect(total, guide.stepsEn.length + guide.documentsEn.length);
    expect(state.guidesInProgress(kGuides), [guide]);
  });

  test('stale or invalid ticks never inflate progress', () {
    final state = GuideChecklists.fromJson({
      guide.id: ['step:0', 'step:999', 'doc:-1', 'nonsense', 42],
      'unknown-guide': ['step:0'],
      'bad': 'not a list',
    });
    expect(state.progressFor(guide).$1, 1);
    expect(state.guidesInProgress(kGuides), [guide]);
  });

  test('corrupt stored data loads as empty', () {
    expect(GuideChecklists.fromJson(null).isEmpty, isTrue);
    expect(GuideChecklists.fromJson('junk').isEmpty, isTrue);
    expect(GuideChecklists.fromJson([1, 2]).isEmpty, isTrue);
  });

  test('reset clears only that guide', () {
    var state = const GuideChecklists.empty()
        .toggle(guide.id, GuideChecklists.stepKey(0))
        .toggle(kGuides[1].id, GuideChecklists.documentKey(0));
    state = state.withoutGuide(guide.id);
    expect(state.progressFor(guide).$1, 0);
    expect(state.progressFor(kGuides[1]).$1, 1);
  });

  test(
    'checklists survive a save and reload, clear-all removes them',
    () async {
      SharedPreferences.setMockInitialValues({});
      final repo = SavedRepository(await SharedPreferences.getInstance());
      final state = const GuideChecklists.empty()
          .toggle(guide.id, GuideChecklists.stepKey(2))
          .toggle(guide.id, GuideChecklists.documentKey(1));
      await repo.saveChecklists(state);
      final loaded = repo.loadChecklists();
      expect(loaded.isChecked(guide.id, GuideChecklists.stepKey(2)), isTrue);
      expect(
        loaded.isChecked(guide.id, GuideChecklists.documentKey(1)),
        isTrue,
      );
      expect(loaded.progressFor(guide).$1, 2);

      await repo.clearAll();
      expect(repo.loadChecklists().isEmpty, isTrue);
    },
  );

  test(
    'corrupt checklist storage loads as empty instead of crashing',
    () async {
      SharedPreferences.setMockInitialValues({
        SavedRepository.checklistsKey: '{not json',
      });
      final repo = SavedRepository(await SharedPreferences.getInstance());
      expect(repo.loadChecklists().isEmpty, isTrue);
    },
  );
}
