import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;

import 'data/guides.dart';
import 'l10n/strings.dart';
import 'models/guide.dart';
import 'models/important_date.dart';
import 'models/province.dart';
import 'models/visit_entry.dart';
import 'services/document_explainer.dart';
import 'services/guide_checklist.dart';
import 'services/question_matcher.dart';
import 'services/saved_repository.dart';

const Color kNavy = Color(0xFF12233F);
const Color kNavyDeep = Color(0xFF0B1830);
const Color kGold = Color(0xFFC9A227);
const Color kCream = Color(0xFFF7F1E1);
const Color kPaper = Color(0xFFFBF8F1);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const QanoonApp());
}

class QanoonApp extends StatefulWidget {
  const QanoonApp({super.key, this.repository});

  /// Injectable for tests; opened from SharedPreferences otherwise.
  final SavedRepository? repository;

  @override
  State<QanoonApp> createState() => _QanoonAppState();
}

class _QanoonAppState extends State<QanoonApp> {
  SavedRepository? _repo;
  bool _urdu = false;
  int _tab = 0;
  List<String> _bookmarks = [];
  List<SavedQuestion> _questions = [];
  String? _provinceId;
  GuideChecklists _checklists = const GuideChecklists.empty();
  List<ImportantDate> _importantDates = [];
  List<VisitEntry> _visitEntries = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = widget.repository ?? await SavedRepository.open();
    if (!mounted) return;
    setState(() {
      _repo = repo;
      _urdu = repo.loadUrdu();
      _bookmarks = repo.loadBookmarks();
      _questions = repo.loadQuestions();
      _provinceId = provinceById(repo.loadProvinceId())?.id;
      _checklists = repo.loadChecklists();
      _importantDates = repo.loadImportantDates();
      _visitEntries = repo.loadVisitEntries();
    });
  }

  Strings get s => Strings(_urdu);

  void _toggleLanguage() {
    setState(() => _urdu = !_urdu);
    _repo?.saveUrdu(_urdu);
  }

  Province? get _province => provinceById(_provinceId);

  void _selectProvince(String? provinceId) {
    setState(() => _provinceId = provinceById(provinceId)?.id);
    _repo?.saveProvinceId(_provinceId);
  }

  void _toggleBookmark(String guideId) {
    setState(() {
      if (_bookmarks.contains(guideId)) {
        _bookmarks = _bookmarks.where((id) => id != guideId).toList();
      } else {
        _bookmarks = [..._bookmarks, guideId];
      }
    });
    _repo?.saveBookmarks(_bookmarks);
  }

  void _toggleChecklistItem(String guideId, String itemKey) {
    setState(() => _checklists = _checklists.toggle(guideId, itemKey));
    _repo?.saveChecklists(_checklists);
  }

  void _resetChecklist(String guideId) {
    setState(() => _checklists = _checklists.withoutGuide(guideId));
    _repo?.saveChecklists(_checklists);
  }

  void _addImportantDate(ImportantDate entry) {
    setState(() => _importantDates = [..._importantDates, entry]);
    _repo?.saveImportantDates(_importantDates);
  }

  void _deleteImportantDate(ImportantDate entry) {
    setState(
      () => _importantDates = _importantDates
          .where((d) => d.id != entry.id)
          .toList(),
    );
    _repo?.saveImportantDates(_importantDates);
  }

  void _addVisitEntry(VisitEntry entry) {
    setState(() => _visitEntries = [..._visitEntries, entry]);
    _repo?.saveVisitEntries(_visitEntries);
  }

  void _deleteVisitEntry(VisitEntry entry) {
    setState(
      () =>
          _visitEntries = _visitEntries.where((e) => e.id != entry.id).toList(),
    );
    _repo?.saveVisitEntries(_visitEntries);
  }

  void _recordQuestion(String question, String? guideId) {
    setState(() {
      _questions = [
        SavedQuestion(
          question: question,
          guideId: guideId,
          askedAt: DateTime.now(),
        ),
        ..._questions,
      ];
    });
    _repo?.saveQuestions(_questions);
  }

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: kNavy,
        primary: kNavy,
        secondary: kGold,
        surface: kPaper,
      ),
      scaffoldBackgroundColor: kPaper,
      appBarTheme: const AppBarTheme(
        backgroundColor: kNavy,
        foregroundColor: kCream,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: kCream,
        indicatorColor: kGold.withValues(alpha: 0.35),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: Color(0xFFE3D9BE)),
        ),
      ),
    );

    return MaterialApp(
      title: 'QanoonAI',
      debugShowCheckedModeBanner: false,
      theme: theme,
      home: Directionality(
        textDirection: _urdu ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                const Icon(Icons.balance, color: kGold),
                const SizedBox(width: 10),
                Text(
                  s.appName,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(width: 8),
                Text(
                  s.version,
                  style: const TextStyle(fontSize: 13, color: kGold),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: _toggleLanguage,
                child: Text(
                  _urdu ? 'English' : 'اردو',
                  style: const TextStyle(
                    color: kCream,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          body: Column(
            children: [
              _DisclaimerBanner(text: s.disclaimer),
              Expanded(
                child: IndexedStack(
                  index: _tab,
                  children: [
                    _AskTab(
                      strings: s,
                      province: _province,
                      onSelectProvince: _selectProvince,
                      bookmarks: _bookmarks,
                      onToggleBookmark: _toggleBookmark,
                      checklists: _checklists,
                      onToggleChecklistItem: _toggleChecklistItem,
                      onResetChecklist: _resetChecklist,
                      onQuestion: _recordQuestion,
                    ),
                    _GuidesTab(
                      strings: s,
                      province: _province,
                      bookmarks: _bookmarks,
                      onToggleBookmark: _toggleBookmark,
                      checklists: _checklists,
                      onToggleChecklistItem: _toggleChecklistItem,
                      onResetChecklist: _resetChecklist,
                    ),
                    _DocumentTab(strings: s),
                    _SavedTab(
                      strings: s,
                      province: _province,
                      bookmarks: _bookmarks,
                      questions: _questions,
                      checklists: _checklists,
                      importantDates: _importantDates,
                      onAddImportantDate: _addImportantDate,
                      onDeleteImportantDate: _deleteImportantDate,
                      visitEntries: _visitEntries,
                      onAddVisitEntry: _addVisitEntry,
                      onDeleteVisitEntry: _deleteVisitEntry,
                      onToggleBookmark: _toggleBookmark,
                      onToggleChecklistItem: _toggleChecklistItem,
                      onResetChecklist: _resetChecklist,
                      onDeleteQuestion: (q) {
                        setState(
                          () => _questions = _questions
                              .where((x) => x != q)
                              .toList(),
                        );
                        _repo?.saveQuestions(_questions);
                      },
                      onClearAll: () {
                        setState(() {
                          _bookmarks = [];
                          _questions = [];
                          _checklists = const GuideChecklists.empty();
                          _importantDates = [];
                          _visitEntries = [];
                        });
                        _repo?.clearAll();
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _tab,
            onDestinationSelected: (i) => setState(() => _tab = i),
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.help_outline),
                label: s.tabAsk,
              ),
              NavigationDestination(
                icon: const Icon(Icons.menu_book_outlined),
                label: s.tabGuides,
              ),
              NavigationDestination(
                icon: const Icon(Icons.description_outlined),
                label: s.tabDocument,
              ),
              NavigationDestination(
                icon: const Icon(Icons.bookmark_border),
                label: s.tabSaved,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DisclaimerBanner extends StatelessWidget {
  const _DisclaimerBanner({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: kNavyDeep,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, color: kGold, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: kCream,
                fontSize: 12.5,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Province selection
// ---------------------------------------------------------------------------

class _ProvinceSelector extends StatelessWidget {
  const _ProvinceSelector({
    required this.strings,
    required this.province,
    required this.onSelectProvince,
  });

  final Strings strings;
  final Province? province;
  final ValueChanged<String?> onSelectProvince;

  @override
  Widget build(BuildContext context) {
    final s = strings;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.place_outlined, color: kGold),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    s.provinceTitle,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: kNavy,
                    ),
                  ),
                ),
                Text(
                  province?.name(s.urdu) ?? s.provinceNone,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF6B5B1E),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(s.provinceHint, style: const TextStyle(height: 1.45)),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChoiceChip(
                    label: Text(s.provinceAll),
                    selected: province == null,
                    onSelected: (_) => onSelectProvince(null),
                  ),
                  for (final item in kProvinces) ...[
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text(item.name(s.urdu)),
                      selected: province?.id == item.id,
                      onSelected: (_) => onSelectProvince(item.id),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProvinceNote extends StatelessWidget {
  const _ProvinceNote({required this.strings, required this.province});

  final Strings strings;
  final Province? province;

  @override
  Widget build(BuildContext context) {
    final s = strings;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kGold),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.place_outlined, color: kGold),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  province == null
                      ? s.provinceTitle
                      : '${s.provinceNoteTitle}: ${province!.name(s.urdu)}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  province?.note(s.urdu) ?? s.provinceSelectPrompt,
                  style: const TextStyle(height: 1.45),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Ask tab
// ---------------------------------------------------------------------------

class _AskTab extends StatefulWidget {
  const _AskTab({
    required this.strings,
    required this.province,
    required this.onSelectProvince,
    required this.bookmarks,
    required this.onToggleBookmark,
    required this.checklists,
    required this.onToggleChecklistItem,
    required this.onResetChecklist,
    required this.onQuestion,
  });

  final Strings strings;
  final Province? province;
  final ValueChanged<String?> onSelectProvince;
  final List<String> bookmarks;
  final ValueChanged<String> onToggleBookmark;
  final GuideChecklists checklists;
  final void Function(String guideId, String itemKey) onToggleChecklistItem;
  final ValueChanged<String> onResetChecklist;
  final void Function(String question, String? guideId) onQuestion;

  @override
  State<_AskTab> createState() => _AskTabState();
}

class _AskTabState extends State<_AskTab> {
  final _controller = TextEditingController();
  List<GuideMatch>? _results;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _ask() {
    final question = _controller.text.trim();
    if (question.isEmpty) return;
    final results = const QuestionMatcher().match(question);
    setState(() => _results = results);
    widget.onQuestion(
      question,
      results.isEmpty ? null : results.first.guide.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    return ListView(
      // Keep the question form, province selector and results built while
      // scrolling, so nothing below the fold disappears.
      scrollCacheExtent: ScrollCacheExtent.pixels(2000),
      padding: const EdgeInsets.all(16),
      children: [
        Text(s.askIntro, style: const TextStyle(height: 1.45)),
        const SizedBox(height: 14),
        TextField(
          controller: _controller,
          minLines: 2,
          maxLines: 4,
          decoration: InputDecoration(
            hintText: s.askHint,
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          onSubmitted: (_) => _ask(),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: _ask,
          icon: const Icon(Icons.search),
          label: Text(s.askButton),
          style: FilledButton.styleFrom(
            backgroundColor: kNavy,
            foregroundColor: kCream,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
        const SizedBox(height: 14),
        _ProvinceSelector(
          strings: s,
          province: widget.province,
          onSelectProvince: widget.onSelectProvince,
        ),
        const SizedBox(height: 18),
        if (_results != null && _results!.isEmpty) ...[
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.noMatchTitle,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(s.noMatchBody, style: const TextStyle(height: 1.45)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final guide in kGuides)
                        ActionChip(
                          label: Text(guide.title(s.urdu)),
                          onPressed: () => _openGuide(context, guide),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
        if (_results != null && _results!.isNotEmpty) ...[
          Text(
            s.bestMatch,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: kNavy,
            ),
          ),
          const SizedBox(height: 8),
          _GuideCard(
            guide: _results!.first.guide,
            strings: s,
            matchedKeywords: _results!.first.matchedKeywords,
            bookmarked: widget.bookmarks.contains(_results!.first.guide.id),
            onToggleBookmark: widget.onToggleBookmark,
            progress: widget.checklists.progressFor(_results!.first.guide),
            onTap: () => _openGuide(context, _results!.first.guide),
          ),
          if (_results!.length > 1) ...[
            const SizedBox(height: 14),
            Text(
              s.alsoRelevant,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: kNavy,
              ),
            ),
            const SizedBox(height: 8),
            for (final match in _results!.skip(1))
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _GuideCard(
                  guide: match.guide,
                  strings: s,
                  matchedKeywords: match.matchedKeywords,
                  bookmarked: widget.bookmarks.contains(match.guide.id),
                  onToggleBookmark: widget.onToggleBookmark,
                  progress: widget.checklists.progressFor(match.guide),
                  onTap: () => _openGuide(context, match.guide),
                ),
              ),
          ],
        ],
      ],
    );
  }

  void _openGuide(BuildContext context, Guide guide) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Directionality(
          textDirection: s.urdu ? TextDirection.rtl : TextDirection.ltr,
          child: _GuidePage(
            guide: guide,
            strings: s,
            province: widget.province,
            bookmarked: widget.bookmarks.contains(guide.id),
            onToggleBookmark: widget.onToggleBookmark,
            checklists: widget.checklists,
            onToggleChecklistItem: widget.onToggleChecklistItem,
            onResetChecklist: widget.onResetChecklist,
          ),
        ),
      ),
    );
  }

  Strings get s => widget.strings;
}

// ---------------------------------------------------------------------------
// Guides tab
// ---------------------------------------------------------------------------

class _GuidesTab extends StatefulWidget {
  const _GuidesTab({
    required this.strings,
    required this.province,
    required this.bookmarks,
    required this.onToggleBookmark,
    required this.checklists,
    required this.onToggleChecklistItem,
    required this.onResetChecklist,
  });

  final Strings strings;
  final Province? province;
  final List<String> bookmarks;
  final ValueChanged<String> onToggleBookmark;
  final GuideChecklists checklists;
  final void Function(String guideId, String itemKey) onToggleChecklistItem;
  final ValueChanged<String> onResetChecklist;

  @override
  State<_GuidesTab> createState() => _GuidesTabState();
}

class _GuidesTabState extends State<_GuidesTab> {
  String _query = '';

  List<Guide> get _filtered {
    final q = QuestionMatcher.normalize(_query);
    if (q.isEmpty) return kGuides;
    return kGuides.where((g) {
      final haystack = QuestionMatcher.normalize(
        '${g.titleEn} ${g.titleUr} ${g.categoryEn} ${g.categoryUr} '
        '${g.summaryEn} ${g.summaryUr} ${g.keywords.join(' ')}',
      );
      return q.split(' ').every((word) => haystack.contains(word));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    final guides = _filtered;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: TextField(
            decoration: InputDecoration(
              hintText: s.searchGuides,
              prefixIcon: const Icon(Icons.search),
              border: const OutlineInputBorder(),
              filled: true,
              fillColor: Colors.white,
            ),
            onChanged: (v) => setState(() => _query = v),
          ),
        ),
        Expanded(
          child: guides.isEmpty
              ? Center(child: Text(s.noGuidesFound))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: guides.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, i) {
                    final guide = guides[i];
                    return _GuideCard(
                      guide: guide,
                      strings: s,
                      bookmarked: widget.bookmarks.contains(guide.id),
                      onToggleBookmark: widget.onToggleBookmark,
                      progress: widget.checklists.progressFor(guide),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => Directionality(
                            textDirection: s.urdu
                                ? TextDirection.rtl
                                : TextDirection.ltr,
                            child: _GuidePage(
                              guide: guide,
                              strings: s,
                              province: widget.province,
                              bookmarked: widget.bookmarks.contains(guide.id),
                              onToggleBookmark: widget.onToggleBookmark,
                              checklists: widget.checklists,
                              onToggleChecklistItem:
                                  widget.onToggleChecklistItem,
                              onResetChecklist: widget.onResetChecklist,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _GuideCard extends StatelessWidget {
  const _GuideCard({
    required this.guide,
    required this.strings,
    required this.bookmarked,
    required this.onToggleBookmark,
    required this.onTap,
    this.matchedKeywords,
    this.progress,
  });

  final Guide guide;
  final Strings strings;
  final bool bookmarked;
  final ValueChanged<String> onToggleBookmark;
  final VoidCallback onTap;
  final List<String>? matchedKeywords;

  /// (done, total) preparation ticks, shown only once started.
  final (int, int)? progress;

  @override
  Widget build(BuildContext context) {
    final s = strings;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Chip(
                    label: Text(
                      guide.category(s.urdu),
                      style: const TextStyle(fontSize: 12),
                    ),
                    backgroundColor: kCream,
                    side: const BorderSide(color: kGold),
                    visualDensity: VisualDensity.compact,
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: bookmarked ? s.bookmarked : s.bookmark,
                    icon: Icon(
                      bookmarked ? Icons.bookmark : Icons.bookmark_border,
                      color: kGold,
                    ),
                    onPressed: () => onToggleBookmark(guide.id),
                  ),
                ],
              ),
              Text(
                guide.title(s.urdu),
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 17,
                  color: kNavy,
                ),
              ),
              const SizedBox(height: 6),
              Text(guide.summary(s.urdu), style: const TextStyle(height: 1.45)),
              if (progress != null && progress!.$1 > 0) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.checklist_outlined,
                      color: kGold,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        s.preparationProgress(progress!.$1, progress!.$2),
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF6B5B1E),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                LinearProgressIndicator(
                  value: progress!.$2 == 0 ? 0 : progress!.$1 / progress!.$2,
                  color: kGold,
                  backgroundColor: kCream,
                ),
              ],
              if (matchedKeywords != null && matchedKeywords!.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  '${s.matchedOn}: ${matchedKeywords!.join(', ')}',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: Color(0xFF6B5B1E),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _GuidePage extends StatefulWidget {
  const _GuidePage({
    required this.guide,
    required this.strings,
    required this.province,
    required this.bookmarked,
    required this.onToggleBookmark,
    required this.checklists,
    required this.onToggleChecklistItem,
    required this.onResetChecklist,
  });

  final Guide guide;
  final Strings strings;
  final Province? province;
  final bool bookmarked;
  final ValueChanged<String> onToggleBookmark;
  final GuideChecklists checklists;
  final void Function(String guideId, String itemKey) onToggleChecklistItem;
  final ValueChanged<String> onResetChecklist;

  @override
  State<_GuidePage> createState() => _GuidePageState();
}

class _GuidePageState extends State<_GuidePage> {
  late bool _bookmarked = widget.bookmarked;
  late GuideChecklists _checklists = widget.checklists;

  void _toggleItem(String itemKey) {
    setState(() => _checklists = _checklists.toggle(widget.guide.id, itemKey));
    widget.onToggleChecklistItem(widget.guide.id, itemKey);
  }

  void _resetTicks() {
    setState(() => _checklists = _checklists.withoutGuide(widget.guide.id));
    widget.onResetChecklist(widget.guide.id);
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    final guide = widget.guide;
    return Scaffold(
      appBar: AppBar(
        title: Text(guide.title(s.urdu)),
        actions: [
          IconButton(
            tooltip: _bookmarked ? s.bookmarked : s.bookmark,
            icon: Icon(
              _bookmarked ? Icons.bookmark : Icons.bookmark_border,
              color: kGold,
            ),
            onPressed: () {
              setState(() => _bookmarked = !_bookmarked);
              widget.onToggleBookmark(guide.id);
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Chip(
            label: Text(guide.category(s.urdu)),
            backgroundColor: kCream,
            side: const BorderSide(color: kGold),
          ),
          const SizedBox(height: 12),
          Text(
            guide.summary(s.urdu),
            style: const TextStyle(fontSize: 16, height: 1.5),
          ),
          const SizedBox(height: 14),
          _ProvinceNote(strings: s, province: widget.province),
          const SizedBox(height: 16),
          Builder(
            builder: (context) {
              final (done, total) = _checklists.progressFor(guide);
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.checklist_outlined, color: kGold),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              s.preparationTitle,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: kNavy,
                              ),
                            ),
                          ),
                          Text(
                            s.preparationProgress(done, total),
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF6B5B1E),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      LinearProgressIndicator(
                        value: total == 0 ? 0 : done / total,
                        color: kGold,
                        backgroundColor: kCream,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        s.preparationHint,
                        style: const TextStyle(height: 1.45),
                      ),
                      if (done > 0) ...[
                        const SizedBox(height: 6),
                        TextButton.icon(
                          onPressed: _resetTicks,
                          icon: const Icon(Icons.restart_alt_outlined),
                          label: Text(s.resetChecklist),
                          style: TextButton.styleFrom(foregroundColor: kNavy),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          _SectionTitle(s.stepsTitle),
          for (var i = 0; i < guide.steps(s.urdu).length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 13,
                    backgroundColor: kNavy,
                    child: Text(
                      '${i + 1}',
                      style: const TextStyle(
                        color: kCream,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        guide.steps(s.urdu)[i],
                        style: const TextStyle(height: 1.45),
                      ),
                    ),
                  ),
                  Checkbox(
                    value: _checklists.isChecked(
                      guide.id,
                      GuideChecklists.stepKey(i),
                    ),
                    activeColor: kNavy,
                    onChanged: (_) => _toggleItem(GuideChecklists.stepKey(i)),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 10),
          _SectionTitle(s.documentsTitle),
          for (var i = 0; i < guide.documents(s.urdu).length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(Icons.folder_outlined, color: kGold, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        guide.documents(s.urdu)[i],
                        style: const TextStyle(height: 1.45),
                      ),
                    ),
                  ),
                  Checkbox(
                    value: _checklists.isChecked(
                      guide.id,
                      GuideChecklists.documentKey(i),
                    ),
                    activeColor: kNavy,
                    onChanged: (_) =>
                        _toggleItem(GuideChecklists.documentKey(i)),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: kCream,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: kGold),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.warning_amber_outlined, color: kGold),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.cautionTitle,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        guide.caution(s.urdu),
                        style: const TextStyle(height: 1.45),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            s.disclaimer,
            style: const TextStyle(
              fontSize: 12.5,
              height: 1.4,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 17,
          color: kNavy,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Document tab
// ---------------------------------------------------------------------------

class _DocumentTab extends StatefulWidget {
  const _DocumentTab({required this.strings});
  final Strings strings;

  @override
  State<_DocumentTab> createState() => _DocumentTabState();
}

class _DocumentTabState extends State<_DocumentTab> {
  final _controller = TextEditingController();
  DocumentFindings? _findings;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _analyse() {
    setState(
      () => _findings = const DocumentExplainer().analyse(_controller.text),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    final f = _findings;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(s.documentIntro, style: const TextStyle(height: 1.45)),
        const SizedBox(height: 14),
        TextField(
          controller: _controller,
          minLines: 6,
          maxLines: 12,
          decoration: InputDecoration(
            hintText: s.documentHint,
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: _analyse,
                icon: const Icon(Icons.fact_check_outlined),
                label: Text(s.analyseButton),
                style: FilledButton.styleFrom(
                  backgroundColor: kNavy,
                  foregroundColor: kCream,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  _controller.text = kSampleDocument;
                  _analyse();
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: kNavy,
                  side: const BorderSide(color: kGold),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(s.sampleButton),
              ),
            ),
          ],
        ),
        if (f != null) ...[
          const SizedBox(height: 18),
          if (f.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  s.nothingFound,
                  style: const TextStyle(height: 1.45),
                ),
              ),
            )
          else ...[
            _FindingSection(
              title: s.datesFound,
              items: f.dates,
              noneLabel: s.noneLabel,
            ),
            _FindingSection(
              title: s.amountsFound,
              items: f.amounts,
              noneLabel: s.noneLabel,
            ),
            _FindingSection(
              title: s.deadlinesFound,
              items: f.deadlines,
              noneLabel: s.noneLabel,
            ),
            _FindingSection(
              title: s.clausesFound,
              items: f.clauseKeywords,
              noneLabel: s.noneLabel,
            ),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.visibility_off_outlined,
                  color: kGold,
                ),
                title: Text(s.cnicFound),
                trailing: Text(
                  '${f.maskedCnicCount}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 18),
          _SectionTitle(s.checklistTitle),
          for (final item in (s.urdu ? kChecklistUr : kChecklistEn))
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    color: kGold,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(item, style: const TextStyle(height: 1.45)),
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}

class _FindingSection extends StatelessWidget {
  const _FindingSection({
    required this.title,
    required this.items,
    required this.noneLabel,
  });

  final String title;
  final List<String> items;
  final String noneLabel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  color: kNavy,
                ),
              ),
              const SizedBox(height: 8),
              if (items.isEmpty)
                Text(noneLabel, style: const TextStyle(color: Colors.black54))
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final item in items)
                      Chip(
                        label: Text(item),
                        backgroundColor: kCream,
                        side: const BorderSide(color: kGold),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Saved tab
// ---------------------------------------------------------------------------

class _SavedTab extends StatelessWidget {
  const _SavedTab({
    required this.strings,
    required this.province,
    required this.bookmarks,
    required this.questions,
    required this.checklists,
    required this.importantDates,
    required this.onAddImportantDate,
    required this.onDeleteImportantDate,
    required this.visitEntries,
    required this.onAddVisitEntry,
    required this.onDeleteVisitEntry,
    required this.onToggleBookmark,
    required this.onToggleChecklistItem,
    required this.onResetChecklist,
    required this.onDeleteQuestion,
    required this.onClearAll,
  });

  final Strings strings;
  final Province? province;
  final List<String> bookmarks;
  final List<SavedQuestion> questions;
  final GuideChecklists checklists;
  final List<ImportantDate> importantDates;
  final ValueChanged<ImportantDate> onAddImportantDate;
  final ValueChanged<ImportantDate> onDeleteImportantDate;
  final List<VisitEntry> visitEntries;
  final ValueChanged<VisitEntry> onAddVisitEntry;
  final ValueChanged<VisitEntry> onDeleteVisitEntry;
  final ValueChanged<String> onToggleBookmark;
  final void Function(String guideId, String itemKey) onToggleChecklistItem;
  final ValueChanged<String> onResetChecklist;
  final ValueChanged<SavedQuestion> onDeleteQuestion;
  final VoidCallback onClearAll;

  @override
  Widget build(BuildContext context) {
    final s = strings;
    final bookmarkedGuides = bookmarks
        .map(guideById)
        .whereType<Guide>()
        .toList();
    final inProgress = checklists.guidesInProgress(kGuides);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _ImportantDatesSection(
          strings: s,
          dates: importantDates,
          onAdd: onAddImportantDate,
          onDelete: onDeleteImportantDate,
        ),
        const SizedBox(height: 18),
        _VisitLogSection(
          strings: s,
          entries: visitEntries,
          onAdd: onAddVisitEntry,
          onDelete: onDeleteVisitEntry,
        ),
        const SizedBox(height: 18),
        _SectionTitle(s.preparationTitle),
        if (inProgress.isEmpty)
          Text(s.preparationNone, style: const TextStyle(height: 1.45))
        else
          for (final guide in inProgress)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _GuideCard(
                guide: guide,
                strings: s,
                bookmarked: bookmarks.contains(guide.id),
                onToggleBookmark: onToggleBookmark,
                progress: checklists.progressFor(guide),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => Directionality(
                      textDirection: s.urdu
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                      child: _GuidePage(
                        guide: guide,
                        strings: s,
                        province: province,
                        bookmarked: bookmarks.contains(guide.id),
                        onToggleBookmark: onToggleBookmark,
                        checklists: checklists,
                        onToggleChecklistItem: onToggleChecklistItem,
                        onResetChecklist: onResetChecklist,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        const SizedBox(height: 18),
        _SectionTitle(s.savedBookmarks),
        if (bookmarkedGuides.isEmpty)
          Text(s.noBookmarks, style: const TextStyle(height: 1.45))
        else
          for (final guide in bookmarkedGuides)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _GuideCard(
                guide: guide,
                strings: s,
                bookmarked: true,
                onToggleBookmark: onToggleBookmark,
                progress: checklists.progressFor(guide),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => Directionality(
                      textDirection: s.urdu
                          ? TextDirection.rtl
                          : TextDirection.ltr,
                      child: _GuidePage(
                        guide: guide,
                        strings: s,
                        province: province,
                        bookmarked: true,
                        onToggleBookmark: onToggleBookmark,
                        checklists: checklists,
                        onToggleChecklistItem: onToggleChecklistItem,
                        onResetChecklist: onResetChecklist,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        const SizedBox(height: 18),
        _SectionTitle(s.savedQuestions),
        if (questions.isEmpty)
          Text(s.noQuestions, style: const TextStyle(height: 1.45))
        else
          for (final q in questions)
            Card(
              child: ListTile(
                title: Text(q.question),
                subtitle: Text(
                  q.guideId == null
                      ? s.noGuideMatchedShort
                      : (guideById(q.guideId!)?.title(s.urdu) ??
                            s.noGuideMatchedShort),
                ),
                trailing: IconButton(
                  tooltip: s.deleteLabel,
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => onDeleteQuestion(q),
                ),
              ),
            ),
        if (bookmarks.isNotEmpty ||
            questions.isNotEmpty ||
            importantDates.isNotEmpty ||
            visitEntries.isNotEmpty ||
            !checklists.isEmpty) ...[
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: onClearAll,
            icon: const Icon(Icons.delete_sweep_outlined),
            label: Text(s.clearAll),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red.shade800,
            ),
          ),
        ],
        const SizedBox(height: 24),
        _SectionTitle(s.provinceTitle),
        Text(
          province?.name(s.urdu) ?? s.provinceNone,
          style: const TextStyle(height: 1.45),
        ),
        const SizedBox(height: 18),
        _SectionTitle(s.aboutTitle),
        Text(s.aboutBody, style: const TextStyle(height: 1.5)),
        const SizedBox(height: 10),
        Text(
          '${s.appName} ${s.version}',
          style: const TextStyle(color: Colors.black54),
        ),
      ],
    );
  }
}

class _ImportantDatesSection extends StatefulWidget {
  const _ImportantDatesSection({
    required this.strings,
    required this.dates,
    required this.onAdd,
    required this.onDelete,
  });

  final Strings strings;
  final List<ImportantDate> dates;
  final ValueChanged<ImportantDate> onAdd;
  final ValueChanged<ImportantDate> onDelete;

  @override
  State<_ImportantDatesSection> createState() => _ImportantDatesSectionState();
}

class _ImportantDatesSectionState extends State<_ImportantDatesSection> {
  final _titleController = TextEditingController();
  final _noteController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  String? _error;

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 10),
    );
    if (picked != null && mounted) {
      setState(() => _selectedDate = picked);
    }
  }

  void _add() {
    final s = widget.strings;
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      setState(() => _error = s.dateTitleRequired);
      return;
    }
    widget.onAdd(
      ImportantDate(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        date: DateTime(
          _selectedDate.year,
          _selectedDate.month,
          _selectedDate.day,
        ),
        note: _noteController.text.trim(),
      ),
    );
    setState(() {
      _error = null;
      _titleController.clear();
      _noteController.clear();
      _selectedDate = DateTime.now();
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    final today = DateTime.now();
    final sorted = sortImportantDates(widget.dates, today);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle(s.datesTitle),
        Text(s.datesHint, style: const TextStyle(height: 1.45)),
        const SizedBox(height: 10),
        TextField(
          controller: _titleController,
          decoration: InputDecoration(
            hintText: s.dateTitleHint,
            border: const OutlineInputBorder(),
            isDense: true,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _noteController,
          decoration: InputDecoration(
            hintText: s.dateNoteHint,
            border: const OutlineInputBorder(),
            isDense: true,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            OutlinedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.calendar_month_outlined),
              label: Text('${s.datePickLabel}: ${dateKey(_selectedDate)}'),
            ),
            const SizedBox(width: 8),
            FilledButton(onPressed: _add, child: Text(s.dateAddButton)),
          ],
        ),
        if (_error != null) ...[
          const SizedBox(height: 8),
          Text(_error!, style: TextStyle(color: Colors.red.shade800)),
        ],
        const SizedBox(height: 12),
        if (sorted.isEmpty)
          Text(s.datesNone, style: const TextStyle(height: 1.45))
        else ...[
          Text(
            s.datesUpcoming(upcomingCount(widget.dates, today)),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          for (final entry in sorted)
            Card(
              child: ListTile(
                leading: const Icon(Icons.event_outlined, color: kNavy),
                title: Text(entry.title),
                subtitle: Text(
                  [
                    '${dateKey(entry.date)}  ${s.dateRelative(daysFromToday(entry.date, today))}',
                    if (entry.note.isNotEmpty) entry.note,
                  ].join('\n'),
                ),
                trailing: IconButton(
                  tooltip: s.deleteLabel,
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => widget.onDelete(entry),
                ),
              ),
            ),
        ],
      ],
    );
  }
}

class _VisitLogSection extends StatefulWidget {
  const _VisitLogSection({
    required this.strings,
    required this.entries,
    required this.onAdd,
    required this.onDelete,
  });

  final Strings strings;
  final List<VisitEntry> entries;
  final ValueChanged<VisitEntry> onAdd;
  final ValueChanged<VisitEntry> onDelete;

  @override
  State<_VisitLogSection> createState() => _VisitLogSectionState();
}

class _VisitLogSectionState extends State<_VisitLogSection> {
  final _placeController = TextEditingController();
  final _personController = TextEditingController();
  final _noteController = TextEditingController();
  final _nextStepController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  String? _error;

  @override
  void dispose() {
    _placeController.dispose();
    _personController.dispose();
    _noteController.dispose();
    _nextStepController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(now.year - 10),
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null && mounted) {
      setState(() => _selectedDate = picked);
    }
  }

  void _add() {
    final s = widget.strings;
    final place = _placeController.text.trim();
    if (place.isEmpty) {
      setState(() => _error = s.visitPlaceRequired);
      return;
    }
    widget.onAdd(
      VisitEntry(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        place: place,
        date: DateTime(
          _selectedDate.year,
          _selectedDate.month,
          _selectedDate.day,
        ),
        person: _personController.text.trim(),
        note: _noteController.text.trim(),
        nextStep: _nextStepController.text.trim(),
      ),
    );
    setState(() {
      _error = null;
      _placeController.clear();
      _personController.clear();
      _noteController.clear();
      _nextStepController.clear();
      _selectedDate = DateTime.now();
    });
  }

  Widget _field(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        border: const OutlineInputBorder(),
        isDense: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    final sorted = sortVisitEntries(widget.entries);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle(s.visitTitle),
        Text(s.visitHint, style: const TextStyle(height: 1.45)),
        const SizedBox(height: 10),
        _field(_placeController, s.visitPlaceHint),
        const SizedBox(height: 8),
        _field(_personController, s.visitPersonHint),
        const SizedBox(height: 8),
        _field(_noteController, s.visitNoteHint),
        const SizedBox(height: 8),
        _field(_nextStepController, s.visitNextStepHint),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            OutlinedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.calendar_month_outlined),
              label: Text('${s.datePickLabel}: ${dateKey(_selectedDate)}'),
            ),
            FilledButton(onPressed: _add, child: Text(s.visitAddButton)),
          ],
        ),
        if (_error != null) ...[
          const SizedBox(height: 8),
          Text(_error!, style: TextStyle(color: Colors.red.shade800)),
        ],
        const SizedBox(height: 12),
        if (sorted.isEmpty)
          Text(s.visitNone, style: const TextStyle(height: 1.45))
        else ...[
          Text(
            s.visitCount(visitEntryCount(widget.entries)),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          for (final entry in sorted)
            Card(
              child: ListTile(
                leading: const Icon(Icons.place_outlined, color: kNavy),
                title: Text(entry.place),
                subtitle: Text(
                  [
                    dateKey(entry.date),
                    if (entry.person.isNotEmpty)
                      '${s.visitPersonLabel}: ${entry.person}',
                    if (entry.note.isNotEmpty)
                      '${s.visitNoteLabel}: ${entry.note}',
                    if (entry.nextStep.isNotEmpty)
                      '${s.visitNextStepLabel}: ${entry.nextStep}',
                  ].join('\n'),
                ),
                trailing: IconButton(
                  tooltip: s.deleteLabel,
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => widget.onDelete(entry),
                ),
              ),
            ),
        ],
      ],
    );
  }
}
