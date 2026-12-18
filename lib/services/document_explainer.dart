/// Result of scanning a pasted document for visible text patterns.
///
/// This only highlights patterns (dates, amounts, deadline phrases, clause
/// keywords). It does NOT interpret legal effect, validity or fairness.
class DocumentFindings {
  const DocumentFindings({
    required this.dates,
    required this.amounts,
    required this.deadlines,
    required this.clauseKeywords,
    required this.maskedCnicCount,
  });

  final List<String> dates;
  final List<String> amounts;

  /// Deadline phrases such as "within 15 days", exactly as written.
  final List<String> deadlines;

  /// Clause topic labels found in the text, e.g. "Penalty".
  final List<String> clauseKeywords;

  /// How many CNIC-like numbers were found. The numbers themselves are
  /// never stored or displayed.
  final int maskedCnicCount;

  bool get isEmpty =>
      dates.isEmpty &&
      amounts.isEmpty &&
      deadlines.isEmpty &&
      clauseKeywords.isEmpty &&
      maskedCnicCount == 0;
}

/// Plain checklist of questions to ask before signing or replying.
const List<String> kChecklistEn = [
  'Who are the parties, and are names and CNIC details written correctly?',
  'What exactly am I agreeing to, and what do I get in return?',
  'What are the total amount, deposit and payment dates?',
  'What happens if either side breaks the agreement (penalty clause)?',
  'How much notice is needed to end it, and in what form?',
  'When does it expire, and does it renew automatically?',
  'Which city/court would a dispute go to (jurisdiction)?',
  'Are witnesses present, and is the stamp paper genuine and complete?',
  'Do I have a full copy of every page I sign?',
];

const List<String> kChecklistUr = [
  'فریقین کون ہیں، اور کیا نام اور شناختی کارڈ کی تفصیل درست لکھی ہے؟',
  'میں اصل میں کس بات پر راضی ہو رہا ہوں، اور بدلے میں مجھے کیا ملے گا؟',
  'کل رقم، زر ضمانت اور ادائیگی کی تاریخیں کیا ہیں؟',
  'اگر کوئی فریق معاہدہ توڑے تو کیا ہوگا (جرمانے کی شق)؟',
  'ختم کرنے کے لیے کتنے نوٹس کی ضرورت ہے، اور کس صورت میں؟',
  'یہ کب ختم ہوتا ہے، اور کیا خود بخود تجدید ہو جاتی ہے؟',
  'تنازع کس شہر/عدالت میں جائے گا (دائرہ اختیار)؟',
  'کیا گواہ موجود ہیں، اور اسٹامپ پیپر اصل اور مکمل ہے؟',
  'کیا میرے پاس ہر دستخط شدہ صفحے کی مکمل نقل ہے؟',
];

/// Clearly labelled sample used by the "Try a sample document" button.
const String kSampleDocument = '''
SAMPLE DOCUMENT (for trying the explainer only — not a real agreement)

Rent Agreement between Ahmed Khan and Bilal Ahmed.
Monthly rent: Rs. 35,000. Security deposit: PKR 70,000.
This agreement starts on 01/01/2026 and expires on 31 December 2026.
Either party may terminate with a notice period of 30 days.
The tenant must vacate within 15 days after termination.
A penalty of Rs. 5,000 applies for late rent.
Disputes will be settled by arbitration, and jurisdiction is Lahore.
Signed on stamp paper in the presence of two witnesses.
Signature: ________  CNIC: 35202-1234567-1
Renewal may be agreed in writing before expiry.
''';

/// Clause topics and the English/Urdu terms that signal them.
const Map<String, List<String>> _clauseTerms = {
  'Termination': ['termination', 'terminate', 'ختم کرنا', 'منسوخی'],
  'Penalty': ['penalty', 'جرمانہ', 'ہرجانہ'],
  'Notice period': ['notice period', 'notice', 'نوٹس'],
  'Arbitration': ['arbitration', 'ثالثی'],
  'Jurisdiction': ['jurisdiction', 'دائرہ اختیار'],
  'Stamp paper': ['stamp paper', 'اسٹامپ پیپر', 'اسٹامپ'],
  'Witnesses': ['witness', 'witnesses', 'گواہ'],
  'Signature': ['signature', 'signed', 'دستخط'],
  'Deposit': ['deposit', 'security deposit', 'زر ضمانت'],
  'Rent': ['rent', 'کرایہ'],
  'Expiry / renewal': ['expiry', 'expire', 'expires', 'renewal', 'renew', 'تجدید', 'میعاد'],
};

class DocumentExplainer {
  const DocumentExplainer();

  static final RegExp _cnicPattern = RegExp(r'\b\d{5}-\d{7}-\d\b');

  static final List<RegExp> _datePatterns = [
    RegExp(r'\b\d{4}-\d{1,2}-\d{1,2}\b'), // 2026-01-31
    RegExp(r'\b\d{1,2}[-/.]\d{1,2}[-/.]\d{2,4}\b'), // 31/01/2026
    RegExp(
      r'\b\d{1,2}\s+(January|February|March|April|May|June|July|August|September|October|November|December|Jan|Feb|Mar|Apr|Jun|Jul|Aug|Sep|Sept|Oct|Nov|Dec)\s+\d{4}\b',
      caseSensitive: false,
    ),
    RegExp(
      r'\b(January|February|March|April|May|June|July|August|September|October|November|December|Jan|Feb|Mar|Apr|Jun|Jul|Aug|Sep|Sept|Oct|Nov|Dec)\s+\d{1,2},?\s+\d{4}\b',
      caseSensitive: false,
    ),
  ];

  static final List<RegExp> _amountPatterns = [
    RegExp(r'\b(?:Rs\.?|PKR)\s*[\d,]+(?:\.\d+)?\b', caseSensitive: false),
    RegExp(r'\b[\d,]+\s*(?:rupees|روپے)\b', caseSensitive: false),
  ];

  static final List<RegExp> _deadlinePatterns = [
    RegExp(r'\bwithin\s+\d+\s+(?:days?|weeks?|months?)\b', caseSensitive: false),
    RegExp(r'\b\d+\s+(?:days?|weeks?|months?)\s+(?:notice|deadline)\b',
        caseSensitive: false),
    RegExp(r'\d+\s*(?:دن|دنوں|ہفتے|مہینے)\s*(?:کے اندر|میں)'),
  ];

  DocumentFindings analyse(String text) {
    final dates = _collect(text, _datePatterns);
    final amounts = _collect(text, _amountPatterns);
    final deadlines = _collect(text, _deadlinePatterns);

    final lower = text.toLowerCase();
    final clauses = <String>[];
    _clauseTerms.forEach((label, terms) {
      final found = terms.any((t) => lower.contains(t.toLowerCase()));
      if (found) clauses.add(label);
    });

    return DocumentFindings(
      dates: dates,
      amounts: amounts,
      deadlines: deadlines,
      clauseKeywords: clauses,
      maskedCnicCount: _cnicPattern.allMatches(text).length,
    );
  }

  List<String> _collect(String text, List<RegExp> patterns) {
    final seen = <String>{};
    final out = <String>[];
    for (final pattern in patterns) {
      for (final match in pattern.allMatches(text)) {
        final value = match.group(0)!.trim();
        if (seen.add(value.toLowerCase())) out.add(value);
      }
    }
    return out;
  }
}
