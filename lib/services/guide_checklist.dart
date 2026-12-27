import '../models/guide.dart';

/// Preparation checklist state for every guide: which practical steps the
/// user has marked done and which documents they have gathered.
///
/// Item keys are `step:<index>` and `doc:<index>`, referring to positions in
/// the guide's own step and document lists, so the same ticks apply in
/// English and Urdu. Only ticks that still point at a real item in the
/// guide are counted, so old or corrupt entries can never inflate progress.
/// Ticking an item only records what the user says they have done; it is
/// not a judgement that a step is legally complete.
class GuideChecklists {
  const GuideChecklists(this._byGuide);

  const GuideChecklists.empty() : _byGuide = const {};

  final Map<String, Set<String>> _byGuide;

  static String stepKey(int index) => 'step:$index';
  static String documentKey(int index) => 'doc:$index';

  bool get isEmpty => _byGuide.values.every((items) => items.isEmpty);

  Set<String> itemsFor(String guideId) =>
      Set.unmodifiable(_byGuide[guideId] ?? const <String>{});

  bool isChecked(String guideId, String itemKey) =>
      _byGuide[guideId]?.contains(itemKey) ?? false;

  /// Returns a new state with [itemKey] ticked or unticked for [guideId].
  GuideChecklists toggle(String guideId, String itemKey) {
    final next = {
      for (final entry in _byGuide.entries) entry.key: {...entry.value},
    };
    final items = next.putIfAbsent(guideId, () => <String>{});
    if (!items.remove(itemKey)) {
      items.add(itemKey);
    }
    if (items.isEmpty) {
      next.remove(guideId);
    }
    return GuideChecklists(next);
  }

  /// Returns a new state with every tick for [guideId] cleared.
  GuideChecklists withoutGuide(String guideId) {
    if (!_byGuide.containsKey(guideId)) return this;
    final next = {
      for (final entry in _byGuide.entries)
        if (entry.key != guideId) entry.key: {...entry.value},
    };
    return GuideChecklists(next);
  }

  /// (done, total) for [guide], counting only ticks that match a real
  /// step or document in the guide.
  (int, int) progressFor(Guide guide) {
    final total = guide.stepsEn.length + guide.documentsEn.length;
    final items = _byGuide[guide.id] ?? const <String>{};
    var done = 0;
    for (var i = 0; i < guide.stepsEn.length; i++) {
      if (items.contains(stepKey(i))) done++;
    }
    for (var i = 0; i < guide.documentsEn.length; i++) {
      if (items.contains(documentKey(i))) done++;
    }
    return (done, total);
  }

  /// Guides the user has started preparing, in the order given.
  List<Guide> guidesInProgress(List<Guide> guides) =>
      guides.where((guide) => progressFor(guide).$1 > 0).toList();

  Map<String, List<String>> toJson() => {
    for (final entry in _byGuide.entries)
      if (entry.value.isNotEmpty) entry.key: (entry.value.toList()..sort()),
  };

  /// Tolerant decode: anything that is not a map of guide id to a list of
  /// item-key strings is dropped instead of crashing.
  static GuideChecklists fromJson(Object? raw) {
    if (raw is! Map) return const GuideChecklists.empty();
    final byGuide = <String, Set<String>>{};
    for (final entry in raw.entries) {
      final guideId = entry.key;
      final items = entry.value;
      if (guideId is! String || guideId.isEmpty || items is! List) continue;
      final keys = items
          .whereType<String>()
          .where((key) => key.startsWith('step:') || key.startsWith('doc:'))
          .toSet();
      if (keys.isNotEmpty) byGuide[guideId] = keys;
    }
    return GuideChecklists(byGuide);
  }
}
