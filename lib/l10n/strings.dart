/// All UI strings in English and Urdu. Guide content lives in the guide
/// data itself; this covers chrome, buttons and states.
class Strings {
  const Strings(this.urdu);

  final bool urdu;

  String get appName => 'QanoonAI';
  String get version => 'v0.6.0';

  String get disclaimer => urdu
      ? 'عمومی قانونی معلومات — قانونی مشورہ نہیں۔ اس ورژن میں کوئی AI ماڈل یا '
            'وکیل نہیں ہے۔ قوانین صوبے کے حساب سے مختلف ہوتے ہیں اور بدلتے رہتے '
            'ہیں؛ اصل مقدمے کے لیے لائسنس یافتہ وکیل یا قانونی مدد سے رجوع کریں۔'
      : 'General legal information only — not legal advice. This version has '
            'no AI model and no lawyer. Laws vary by province and change; for a '
            'real case, consult a licensed lawyer or legal aid.';

  String get tabAsk => urdu ? 'پوچھیں' : 'Ask';
  String get tabGuides => urdu ? 'رہنمائی' : 'Guides';
  String get tabDocument => urdu ? 'دستاویز' : 'Document';
  String get tabSaved => urdu ? 'محفوظ' : 'Saved';

  String get askHint => urdu
      ? 'اپنا سوال لکھیں — انگریزی، رومن اردو یا اردو میں'
      : 'Type your question — English, Roman Urdu or Urdu';
  String get askButton => urdu ? 'رہنمائی تلاش کریں' : 'Find guidance';
  String get askIntro => urdu
      ? 'یہ ایپ آپ کے سوال کو نیچے دی گئی رہنمائیوں سے ملاتی ہے۔ جو رہنمائی '
            'ملے گی وہی دکھائی جائے گی — کوئی جواب خود سے نہیں بنایا جاتا۔'
      : 'The app matches your question against the built-in guides below. '
            'Only a real guide is shown — no answer is made up.';
  String get bestMatch => urdu ? 'سب سے قریبی رہنمائی' : 'Best matching guide';
  String get alsoRelevant => urdu ? 'یہ بھی متعلق ہو سکتی ہے' : 'Also relevant';
  String get matchedOn => urdu ? 'ملنے والے الفاظ' : 'Matched on';
  String get noMatchTitle =>
      urdu ? 'کوئی رہنمائی نہیں ملی' : 'No guide matched';
  String get noMatchBody => urdu
      ? 'آپ کے سوال سے کوئی رہنمائی نہیں ملی، اس لیے کوئی جواب خود سے نہیں '
            'بنایا گیا۔ ان موضوعات میں سے کوئی آزمائیں، یا سوال دوسرے الفاظ میں '
            'لکھیں۔'
      : 'No built-in guide matched your question, so no answer has been made '
            'up. Try one of these topics, or reword your question.';

  String get searchGuides => urdu ? 'رہنمائی تلاش کریں' : 'Search guides';
  String get stepsTitle => urdu ? 'عملی اقدامات' : 'Practical steps';
  String get documentsTitle =>
      urdu ? 'یہ دستاویزات سنبھال کر رکھیں' : 'Documents to keep';
  String get cautionTitle => urdu ? 'احتیاط' : 'Caution';
  String get bookmark => urdu ? 'محفوظ کریں' : 'Bookmark';
  String get bookmarked => urdu ? 'محفوظ شدہ' : 'Bookmarked';
  String get noGuidesFound => urdu
      ? 'اس تلاش سے کوئی رہنمائی نہیں ملی۔'
      : 'No guides match that search.';

  String get documentIntro => urdu
      ? 'کوئی نوٹس یا معاہدہ یہاں چسپاں کریں۔ ایپ صرف نظر آنے والے نمونے '
            'نمایاں کرتی ہے — تاریخیں، رقمیں، میعادیں اور اہم شقوں کے الفاظ۔ یہ '
            'قانونی اثر کی تشریح نہیں کرتی۔'
      : 'Paste a notice or agreement. The app only highlights visible text '
            'patterns — dates, amounts, deadlines and clause keywords. It does '
            'not interpret legal effect.';
  String get documentHint =>
      urdu ? 'دستاویز کا متن یہاں چسپاں کریں' : 'Paste the document text here';
  String get analyseButton => urdu ? 'جائزہ لیں' : 'Analyse text';
  String get sampleButton =>
      urdu ? 'نمونے کی دستاویز آزمائیں' : 'Try a sample document';
  String get datesFound => urdu ? 'ملی ہوئی تاریخیں' : 'Dates found';
  String get amountsFound => urdu ? 'ملی ہوئی رقمیں' : 'Money amounts found';
  String get deadlinesFound => urdu ? 'میعادیں' : 'Deadlines found';
  String get clausesFound =>
      urdu ? 'اہم شقوں کے الفاظ' : 'Clause keywords present';
  String get cnicFound => urdu
      ? 'شناختی کارڈ جیسے نمبر ملے (چھپائے گئے، کبھی دکھائے نہیں جاتے)'
      : 'CNIC-like numbers found (masked, never displayed)';
  String get checklistTitle => urdu
      ? 'دستخط یا جواب سے پہلے یہ سوال پوچھیں'
      : 'Questions to ask before signing or replying';
  String get nothingFound => urdu
      ? 'اس متن میں کوئی تاریخ، رقم، میعاد یا شق کا لفظ نہیں ملا۔'
      : 'No dates, amounts, deadlines or clause keywords were found in that text.';
  String get noneLabel => urdu ? 'کوئی نہیں' : 'None';

  String get savedBookmarks => urdu ? 'محفوظ رہنمائیاں' : 'Bookmarked guides';
  String get savedQuestions => urdu ? 'آپ کے سوالات' : 'Your questions';
  String get noBookmarks => urdu
      ? 'ابھی کوئی رہنمائی محفوظ نہیں۔ رہنمائی کھول کر محفوظ کا نشان دبائیں۔'
      : 'No bookmarked guides yet. Open a guide and tap the bookmark.';
  String get noQuestions =>
      urdu ? 'ابھی کوئی سوال نہیں پوچھا گیا۔' : 'No questions asked yet.';
  String get clearAll => urdu ? 'سب صاف کریں' : 'Clear all';
  String get deleteLabel => urdu ? 'حذف کریں' : 'Delete';
  String get noGuideMatchedShort =>
      urdu ? 'کوئی رہنمائی نہیں ملی تھی' : 'No guide had matched';

  String get provinceTitle =>
      urdu ? 'اپنا صوبہ یا علاقہ' : 'Your province or region';
  String get provinceHint => urdu
      ? 'صوبہ منتخب کریں تاکہ ہر رہنمائی آپ کو یاد دلائے کہ دفاتر، فارم اور '
            'طریقہ کار وہاں مختلف ہو سکتے ہیں۔ انتخاب اسی فون پر محفوظ رہتا ہے۔'
      : 'Select your province so every guide reminds you that offices, '
            'forms and procedures can differ there. The choice is saved on '
            'this device only.';
  String get provinceNone => urdu ? 'ابھی منتخب نہیں' : 'Not selected yet';
  String get provinceAll => urdu ? 'پورا پاکستان' : 'All Pakistan';
  String get provinceNoteTitle =>
      urdu ? 'آپ کے صوبے کے لیے نوٹ' : 'Note for your province';
  String get provinceSelectPrompt => urdu
      ? 'آپ نے ابھی صوبہ منتخب نہیں کیا۔ قوانین، دفاتر اور فارم صوبے کے '
            'حساب سے مختلف ہوتے ہیں، اس لیے پہلے ٹیب سے اپنا صوبہ منتخب کریں '
            'اور مقامی طور پر تصدیق کریں۔'
      : 'You have not selected a province yet. Rules, offices and forms '
            'differ by province, so select yours on the first tab and '
            'confirm locally before you act.';

  String get preparationTitle => urdu ? 'آپ کی تیاری' : 'Your preparation';
  String get preparationHint => urdu
      ? 'جو اقدام مکمل ہو جائے یا جو دستاویز مل جائے، اس پر نشان لگائیں۔ '
            'نشان صرف آپ کے کہنے پر لگتا ہے اور اسی فون پر محفوظ رہتا ہے۔'
      : 'Tick each step you have done and each document you have '
            'gathered. A tick only records what you say is done, and it '
            'stays on this device.';
  String preparationProgress(int done, int total) => urdu
      ? 'تیاری: $total میں سے $done مکمل'
      : 'Preparation: $done of $total done';
  String get preparationNone => urdu
      ? 'ابھی کسی رہنمائی کی تیاری شروع نہیں ہوئی۔ کوئی رہنمائی کھول کر '
            'اقدامات اور دستاویزات پر نشان لگائیں۔'
      : 'No guide preparation started yet. Open a guide and tick its '
            'steps and documents as you go.';
  String get resetChecklist =>
      urdu ? 'اس رہنمائی کے نشان صاف کریں' : 'Reset ticks for this guide';

  String get datesTitle => urdu ? 'اہم تاریخیں' : 'Important dates';
  String get datesHint => urdu
      ? 'اپنے معاملے کی تاریخیں یہاں لکھیں، جیسے نوٹس پر لکھی عدالت کی '
            'تاریخ۔ ایپ صرف آپ کی لکھی تاریخ محفوظ کرتی ہے۔ یہ کوئی قانونی '
            'میعاد خود نہیں نکالتی اور کوئی یاد دہانی نہیں بھیجتی۔'
      : 'Write down dates for your own matter, such as a court date '
            'printed on a notice. The app only saves the date you enter. '
            'It does not work out any legal deadline and sends no reminder.';
  String get dateTitleHint => urdu ? 'تاریخ کا نام لکھیں' : 'Name this date';
  String get dateNoteHint => urdu ? 'نوٹ (اختیاری)' : 'Note (optional)';
  String get datePickLabel => urdu ? 'تاریخ منتخب کریں' : 'Choose date';
  String get dateAddButton => urdu ? 'تاریخ شامل کریں' : 'Add date';
  String get dateTitleRequired =>
      urdu ? 'پہلے تاریخ کا نام لکھیں۔' : 'Write a name for this date first.';
  String get datesNone =>
      urdu ? 'ابھی کوئی تاریخ محفوظ نہیں۔' : 'No dates saved yet.';
  String datesUpcoming(int count) =>
      urdu ? 'آنے والی تاریخیں: $count' : 'Upcoming dates: $count';
  String dateRelative(int days) {
    if (days == 0) return urdu ? 'آج' : 'Today';
    if (days == 1) return urdu ? 'کل' : 'Tomorrow';
    if (days == -1) return urdu ? 'گزشتہ کل' : 'Yesterday';
    if (days > 1) return urdu ? '$days دن بعد' : 'In $days days';
    return urdu ? '${-days} دن پہلے' : '${-days} days ago';
  }

  String get visitTitle =>
      urdu ? 'ملاقات اور کال کا ریکارڈ' : 'Visit and call log';
  String get visitHint => urdu
      ? 'اپنے معاملے کے لیے کی گئی ملاقات یا کال یہاں لکھیں، جیسے تھانہ، '
            'عدالت، مالک مکان یا وکیل کا دفتر۔ ایپ صرف وہی محفوظ کرتی ہے جو '
            'آپ لکھیں۔ یہ کسی سے رابطہ نہیں کرتی اور یہ نہیں جانچتی کہ کیا '
            'کہا گیا تھا۔ یہ صرف عمومی معلومات ہے۔'
      : 'Write down a visit or call for your own matter, such as a police '
            'station, court, landlord or lawyer office. The app only '
            'records what you write. It does not contact anyone and does '
            'not check what was said. This is general information only.';
  String get visitPlaceHint =>
      urdu ? 'جگہ یا دفتر (ضروری)' : 'Place or office (required)';
  String get visitPersonHint => urdu
      ? 'جس شخص سے ملے یا بات ہوئی (اختیاری)'
      : 'Person met or spoken to (optional)';
  String get visitNoteHint => urdu
      ? 'کیا کہا گیا یا کیا ہوا (اختیاری)'
      : 'What was said or happened (optional)';
  String get visitNextStepHint => urdu
      ? 'اگلا قدم جو آپ نے نوٹ کیا (اختیاری)'
      : 'Next step you noted (optional)';
  String get visitAddButton => urdu ? 'ریکارڈ شامل کریں' : 'Add to log';
  String get visitPlaceRequired =>
      urdu ? 'پہلے جگہ یا دفتر لکھیں۔' : 'Write the place or office first.';
  String get visitNone => urdu
      ? 'ابھی کوئی ملاقات یا کال محفوظ نہیں۔'
      : 'No visits or calls saved yet.';
  String visitCount(int count) =>
      urdu ? 'محفوظ ریکارڈ: $count' : 'Saved entries: $count';
  String get visitPersonLabel => urdu ? 'شخص' : 'Person';
  String get visitNoteLabel => urdu ? 'کیا ہوا' : 'What happened';
  String get visitNextStepLabel => urdu ? 'اگلا قدم' : 'Next step';

  String get aboutTitle => urdu ? 'اس ایپ کے بارے میں' : 'About this app';
  String get aboutBody => urdu
      ? 'قانون AI پاکستان کے لیے بنائی گئی آف لائن قانونی معلومات کی ایپ ہے۔ '
            'نام کے باوجود v0.6.0 میں کوئی AI ماڈل نہیں ہے: یہ اصولوں پر مبنی '
            'رہنمائیوں سے سوال ملاتی ہے۔ یہ وکیل نہیں ہے اور کسی خاص مقدمے کا '
            'مشورہ نہیں دیتی۔'
      : 'QanoonAI is a Pakistan-first, offline legal-information organiser. '
            'Despite the name, v0.6.0 has no AI model: it matches questions to '
            'rule-based guides. It is not a lawyer and does not advise on a '
            'specific case.';
}
