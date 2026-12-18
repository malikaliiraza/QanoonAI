import 'package:flutter_test/flutter_test.dart';
import 'package:qanoon_ai/services/document_explainer.dart';

void main() {
  const explainer = DocumentExplainer();

  group('DocumentExplainer', () {
    test('finds numeric and written dates', () {
      final f = explainer.analyse('Dated 01/01/2026, hearing on 5 March 2026.');
      expect(f.dates, contains('01/01/2026'));
      expect(f.dates, contains('5 March 2026'));
    });

    test('finds ISO and month-first dates', () {
      final f = explainer.analyse('From 2026-02-01 to March 5, 2026.');
      expect(f.dates, contains('2026-02-01'));
      expect(f.dates, contains('March 5, 2026'));
    });

    test('finds Rs and PKR amounts', () {
      final f = explainer.analyse('Rent Rs. 35,000 and deposit PKR 70,000.');
      expect(f.amounts.length, 2);
      expect(f.amounts.join(' '), contains('35,000'));
      expect(f.amounts.join(' '), contains('70,000'));
    });

    test('finds within-days deadlines', () {
      final f = explainer.analyse('Vacate within 15 days of this notice.');
      expect(f.deadlines.single.toLowerCase(), 'within 15 days');
    });

    test('finds Urdu deadline phrase', () {
      final f = explainer.analyse('15 دن کے اندر جواب دیں۔');
      expect(f.deadlines, isNotEmpty);
    });

    test('detects clause keywords in English', () {
      final f = explainer.analyse(
          'Termination with penalty. Arbitration applies; jurisdiction Lahore. '
          'Signed on stamp paper before witnesses.');
      expect(f.clauseKeywords, containsAll(<String>[
        'Termination',
        'Penalty',
        'Arbitration',
        'Jurisdiction',
        'Stamp paper',
        'Witnesses',
        'Signature',
      ]));
    });

    test('detects clause keywords in Urdu', () {
      final f = explainer.analyse('کرایہ اور زر ضمانت، گواہ کے دستخط، نوٹس ضروری ہے۔');
      expect(f.clauseKeywords,
          containsAll(<String>['Rent', 'Deposit', 'Witnesses', 'Signature', 'Notice period']));
    });

    test('CNIC-like numbers are counted but never exposed', () {
      final f = explainer.analyse('CNIC 35202-1234567-1 and 61101-7654321-2');
      expect(f.maskedCnicCount, 2);
      final exposed = [
        ...f.dates,
        ...f.amounts,
        ...f.deadlines,
        ...f.clauseKeywords,
      ].join(' ');
      expect(exposed, isNot(contains('35202')));
      expect(exposed, isNot(contains('1234567')));
    });

    test('plain text with no patterns is empty', () {
      final f = explainer.analyse('Hello, this is a friendly letter.');
      expect(f.isEmpty, isTrue);
    });

    test('duplicate amounts are de-duplicated', () {
      final f = explainer.analyse('Rs. 500 and again Rs. 500.');
      expect(f.amounts.length, 1);
    });

    test('sample document yields dates, amounts, deadline, clauses, CNIC', () {
      final f = explainer.analyse(kSampleDocument);
      expect(f.dates.length, greaterThanOrEqualTo(2));
      expect(f.amounts.length, greaterThanOrEqualTo(3));
      expect(f.deadlines, isNotEmpty);
      expect(f.clauseKeywords.length, greaterThanOrEqualTo(8));
      expect(f.maskedCnicCount, 1);
    });

    test('checklists exist in both languages with same length', () {
      expect(kChecklistEn.length, greaterThanOrEqualTo(8));
      expect(kChecklistUr.length, kChecklistEn.length);
    });
  });
}
