# QanoonAI

**Pakistan-first legal information in plain English and Urdu: fully offline.**

Most people in Pakistan meet the legal system for the first time under stress:
a bounced cheque, an unpaid salary, a court notice, a landlord dispute.
QanoonAI explains, in simple English and Urdu, what generally happens next,
what to write down, which documents to keep, and where people generally go : 
without needing internet, an account, or a law degree.

> **Honest limits, up front:** despite the name, v0.6.0 has **no AI model**
> and **no lawyer**. It is a rule-based organiser of general legal
> information. It is **not legal advice for a specific case**. Laws vary by
> province and change over time. For a real case, consult a licensed lawyer
> or a legal aid organisation.

## Features (v0.6.0)

- **Ask**: type a question in English, Roman Urdu or Urdu script. A
  transparent keyword matcher ranks the built-in guides and shows which words
  matched. If no guide matches, the app says so honestly and suggests topics
  instead of inventing an answer.
- **15 plain-language guides** (English + Urdu) covering: FIR & police
  complaint, arrest & your rights, tenant/landlord & rent, cheque
  dishonour, consumer complaints, unpaid salary & workplace problems, family
  matters (maintenance, khula, general information only), traffic challan,
  online fraud & cybercrime, harassment, property & written agreements,
  court notices/summons, inheritance basics, CNIC/NADRA record correction,
  and electricity or gas bill disputes. Each guide has practical steps, a
  documents-to-keep list, and a caution. Guides are searchable and can be
  bookmarked.
- **Document explainer**: paste a notice or agreement and the app highlights
  visible text patterns: dates, money amounts (Rs/PKR), "within X days"
  deadlines, and clause keywords (termination, penalty, notice period,
  arbitration, jurisdiction, stamp paper, witnesses, signature, deposit,
  rent, expiry/renewal: English and common Urdu terms). CNIC-like numbers
  are counted but masked and never displayed. A checklist of questions to ask
  before signing or replying is included, plus a clearly labelled sample
  document. It highlights patterns only; it does not interpret legal effect.
- **Province selection**: choose Punjab, Sindh, Khyber
  Pakhtunkhwa, Balochistan, Gilgit-Baltistan, Azad Jammu and Kashmir, or
  Islamabad Capital Territory on the Ask tab. The choice is saved on the
  device, shown on the Saved tab, and every guide then carries a note for
  your province reminding you that offices, forms and procedures can differ
  there and should be confirmed locally. With no province selected, guides
  prompt you to select one instead of pretending one rule fits everywhere.
  Notes stay general: no statute sections, fees, timelines or promised
  outcomes are stated for any province.
- **Preparation checklist**: every guide's practical steps
  and documents-to-keep can be ticked off as you do them or gather them.
  Progress (for example, 3 of 9 done) shows on the guide, on its card in
  the lists, and in a Your preparation section on the Saved tab, with a
  per-guide reset. Ticks are saved only on your device and apply in both
  English and Urdu. A tick only records what you say is done; it is not a
  judgement that a step is legally complete.
- **Important dates**: write down dates for your own
  matter, such as a court date printed on a notice or a date you agreed to
  reply by, with an optional note. Dates are saved only on your device,
  shown soonest first with a plain count such as Today, Tomorrow, In 10
  days or 3 days ago, and can be deleted. The app only records the date
  you enter. It does not work out any legal deadline and sends no
  reminder, so check the original notice or agreement yourself.
- **Visit and call log** (new in v0.6.0): record a visit or call for your
  own matter, such as a police station, court, landlord or lawyer office,
  with the date, the person you met or spoke to, what was said or
  happened, and the next step you noted. Entries are saved only on your
  device, shown newest first, and can be deleted. The log only records
  what you write. The app does not contact anyone and does not check
  what was said. It is general information only, not legal advice.
- **Saved**: bookmarked guides and your question history, stored only on
  your device (SharedPreferences), with delete and clear-all.
- **English / اردو toggle** with full right-to-left layout for Urdu,
  remembered across restarts.
- **Fully offline**: no account, no network calls, no tracking. A disclaimer
  banner is always visible in the app.

## How it works

- The question matcher (`lib/services/question_matcher.dart`) scores your
  question against each guide's keywords in English, Roman Urdu and Urdu
  script. It only ever returns real built-in guides: never a generated
  answer.
- The document explainer (`lib/services/document_explainer.dart`) uses text
  patterns to find dates, amounts, deadlines and clause terms. CNIC-like
  numbers are counted without being stored or shown.
- Guides live in `lib/data/guides.dart`. They deliberately avoid specific
  statute sections, penalties, fees and timelines, because those vary by
  province and change; guidance stays general and practical. A few
  Constitution articles (9, 10A, 14, 19, 25) are mentioned in general terms.

## Run it

Requires the Flutter SDK.

```bash
flutter pub get
flutter run            # Android or a connected device
flutter run -d chrome  # web
flutter test           # unit + widget tests
flutter build web --release
```

## Roadmap (not in v0.6.0)

- More guides as real needs come up, general information only.
- Deeper province notes only where they can be verified from official sources.
- A real AI question-answering layer, clearly labelled, only if it can be
  done safely with verified sources: not claimed until it genuinely works.

## Licence

MIT: see [LICENSE](LICENSE).
