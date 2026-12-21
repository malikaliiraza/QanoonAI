import 'package:flutter_test/flutter_test.dart';
import 'package:qanoon_ai/services/question_matcher.dart';

void main() {
  const matcher = QuestionMatcher();

  group('QuestionMatcher English', () {
    test('FIR question matches FIR guide first', () {
      final r = matcher.match(
        'How do I register an FIR at the police station?',
      );
      expect(r, isNotEmpty);
      expect(r.first.guide.id, 'fir-police-complaint');
    });

    test('bounced cheque matches cheque guide', () {
      final r = matcher.match('My cheque bounced, what should I do?');
      expect(r.first.guide.id, 'cheque-dishonour');
    });

    test('landlord vacate matches rent guide', () {
      final r = matcher.match('My landlord wants me to vacate the house');
      expect(r.first.guide.id, 'tenant-landlord-rent');
    });

    test('unpaid salary matches workplace guide', () {
      final r = matcher.match('My employer has not paid my salary');
      expect(r.first.guide.id, 'unpaid-salary-workplace');
    });

    test('court summons matches court notice guide', () {
      final r = matcher.match('I received a court summons, what now?');
      expect(r.first.guide.id, 'court-notice-summons');
    });

    test('matched keywords are reported for transparency', () {
      final r = matcher.match('traffic challan fine');
      expect(r.first.guide.id, 'traffic-challan');
      expect(r.first.matchedKeywords, contains('challan'));
    });

    test('results are capped at limit and sorted by score', () {
      final r = matcher.match('police court notice complaint', limit: 2);
      expect(r.length, lessThanOrEqualTo(2));
      if (r.length == 2) {
        expect(r.first.score, greaterThanOrEqualTo(r.last.score));
      }
    });
  });

  group('QuestionMatcher Roman Urdu', () {
    test('kiraya question matches rent guide', () {
      final r = matcher.match('makan malik kiraya barha raha hai');
      expect(r.first.guide.id, 'tenant-landlord-rent');
    });

    test('tankhwah question matches salary guide', () {
      final r = matcher.match('meri tankhwah nahi mili, kya karoon');
      expect(r.first.guide.id, 'unpaid-salary-workplace');
    });

    test('cheque wapas matches cheque guide', () {
      final r = matcher.match('mera cheque wapas aa gaya hai');
      expect(r.first.guide.id, 'cheque-dishonour');
    });

    test('girftari matches arrest guide', () {
      final r = matcher.match(
        'bhai ki girftari ho gayi hai, zamanat kaise hogi',
      );
      expect(r.first.guide.id, 'arrest-rights');
    });
  });

  group('QuestionMatcher Urdu script', () {
    test('Urdu FIR question matches FIR guide', () {
      final r = matcher.match('تھانے میں ایف آئی آر کیسے درج کراؤں؟');
      expect(r.first.guide.id, 'fir-police-complaint');
    });

    test('Urdu rent question matches rent guide', () {
      final r = matcher.match('مالک مکان کرایہ بڑھا رہا ہے');
      expect(r.first.guide.id, 'tenant-landlord-rent');
    });

    test('Urdu khula question matches family guide', () {
      final r = matcher.match('خلع کے لیے کیا کرنا ہوگا؟');
      expect(r.first.guide.id, 'family-maintenance-khula');
    });
  });

  group('QuestionMatcher no match', () {
    test('unrelated question returns empty, never a fabricated answer', () {
      expect(matcher.match('how to cook biryani at home'), isEmpty);
    });

    test('empty and punctuation-only questions return empty', () {
      expect(matcher.match(''), isEmpty);
      expect(matcher.match('   ??? ... '), isEmpty);
    });
  });

  group('QuestionMatcher v0.2.0 guides', () {
    test('inheritance question matches inheritance guide', () {
      final r = matcher.match(
        'My father passed away, how is inheritance divided among heirs?',
      );
      expect(r.first.guide.id, 'inheritance-basics');
    });

    test('CNIC correction matches NADRA guide', () {
      final r = matcher.match(
        'My name spelling is wrong on my CNIC, NADRA correction?',
      );
      expect(r.first.guide.id, 'cnic-nadra-correction');
    });

    test('electricity bill dispute matches utility guide', () {
      final r = matcher.match(
        'My electricity bill is suddenly very high, meter reading looks wrong',
      );
      expect(r.first.guide.id, 'utility-bill-dispute');
    });

    test('Roman Urdu warasat matches inheritance guide', () {
      final r = matcher.match('walid ki jaidad ki warasat kaise hogi');
      expect(r.first.guide.id, 'inheritance-basics');
    });

    test('Roman Urdu bijli bill matches utility guide', () {
      final r = matcher.match('bijli ka bill bohat zyada aya hai');
      expect(r.first.guide.id, 'utility-bill-dispute');
    });

    test('Urdu shanakhti card matches NADRA guide', () {
      final r = matcher.match('شناختی کارڈ پر نام کی درستی کیسے ہوگی؟');
      expect(r.first.guide.id, 'cnic-nadra-correction');
    });
  });
}
