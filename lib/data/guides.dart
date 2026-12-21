import '../models/guide.dart';

/// The built-in guide library. General legal information only — no specific
/// statute sections, penalties, fees or timelines are stated, because those
/// vary by province and change over time. Guidance stays practical: what to
/// write down, which documents to keep, and where people generally go.
const List<Guide> kGuides = [
  Guide(
    id: 'fir-police-complaint',
    categoryEn: 'Police',
    categoryUr: 'پولیس',
    titleEn: 'FIR and police complaint',
    titleUr: 'ایف آئی آر اور پولیس شکایت',
    summaryEn:
        'An FIR (First Information Report) is the police record of a reported '
        'offence. If something happened to you or your property, writing the '
        'facts down clearly and keeping your copy of every paper matters most.',
    summaryUr:
        'ایف آئی آر پولیس کے پاس درج ہونے والی پہلی رپورٹ ہوتی ہے۔ اگر آپ کے ساتھ '
        'یا آپ کی جائیداد کے ساتھ کچھ ہوا ہے تو حقائق صاف لکھنا اور ہر کاغذ کی نقل '
        'اپنے پاس رکھنا سب سے اہم ہے۔',
    stepsEn: [
      'Write down what happened: date, time, place, who was involved, and any witnesses, while it is fresh.',
      'Go to the police station for the area where the incident happened and explain the facts calmly.',
      'Ask for your complaint to be recorded and note the name of the officer you spoke to.',
      'If an FIR is registered, ask for its number and a copy, and keep both safe.',
      'If you are not heard, you can generally approach a senior police officer or take legal advice about other forums.',
    ],
    stepsUr: [
      'جو کچھ ہوا وہ لکھ لیں: تاریخ، وقت، جگہ، کون شامل تھا اور کوئی گواہ، جب بات تازہ ہو۔',
      'اس علاقے کے تھانے جائیں جہاں واقعہ ہوا اور سکون سے حقائق بتائیں۔',
      'درخواست کریں کہ آپ کی شکایت درج کی جائے اور جس افسر سے بات ہو اس کا نام نوٹ کریں۔',
      'اگر ایف آئی آر درج ہو جائے تو اس کا نمبر اور نقل مانگیں اور دونوں سنبھال کر رکھیں۔',
      'اگر بات نہ سنی جائے تو عام طور پر کسی سینئر پولیس افسر سے رجوع یا قانونی مشورہ لیا جا سکتا ہے۔',
    ],
    documentsEn: [
      'Your CNIC copy',
      'Written account of the incident with dates and times',
      'Photos, messages or recordings related to the incident',
      'FIR copy and number, if registered',
    ],
    documentsUr: [
      'شناختی کارڈ کی نقل',
      'واقعے کی تحریری تفصیل تاریخ اور وقت کے ساتھ',
      'واقعے سے متعلق تصاویر، پیغامات یا ریکارڈنگ',
      'ایف آئی آر کی نقل اور نمبر، اگر درج ہوئی ہو',
    ],
    cautionEn:
        'Never sign a blank paper or a statement you have not read. In an '
        'emergency, call police on 15.',
    cautionUr:
        'کبھی خالی کاغذ یا بغیر پڑھے بیان پر دستخط نہ کریں۔ ہنگامی صورت میں '
        'پولیس کو 15 پر کال کریں۔',
    keywords: [
      'fir',
      'police',
      'complaint',
      'thana',
      'report',
      'stolen',
      'theft',
      'robbery',
      'snatching',
      'mobile snatched',
      'register case',
      'police complaint',
      'chori',
      'dakaiti',
      'report darj',
      'ایف آئی آر',
      'پولیس',
      'تھانہ',
      'شکایت',
      'چوری',
      'ڈکیتی',
      'رپورٹ',
    ],
  ),
  Guide(
    id: 'arrest-rights',
    categoryEn: 'Police',
    categoryUr: 'پولیس',
    titleEn: 'Arrest and your rights',
    titleUr: 'گرفتاری اور آپ کے حقوق',
    summaryEn:
        'The Constitution of Pakistan protects life and liberty (Article 9), '
        'fair trial and due process (Article 10A), dignity (Article 14) and '
        'equality before law (Article 25). If you or a family member is '
        'arrested, staying calm and getting a lawyer involved early helps.',
    summaryUr:
        'آئین پاکستان زندگی اور آزادی (آرٹیکل 9)، منصفانہ مقدمے (آرٹیکل 10A)، '
        'عزت نفس (آرٹیکل 14) اور قانون کے سامنے برابری (آرٹیکل 25) کی حفاظت کرتا '
        'ہے۔ اگر آپ یا گھر کا کوئی فرد گرفتار ہو تو سکون رکھنا اور جلد وکیل سے '
        'رابطہ کرنا مددگار ہوتا ہے۔',
    stepsEn: [
      'Stay calm and do not resist; note the time, place and which police station the person is taken to.',
      'Ask politely why the person is being arrested and note the names of the officers if possible.',
      'Inform family immediately and contact a lawyer or a legal aid organisation.',
      'Do not sign any paper you have not read or do not understand.',
      'Keep a written record of everything: times, names, and what was said.',
    ],
    stepsUr: [
      'سکون رکھیں اور مزاحمت نہ کریں؛ وقت، جگہ اور کس تھانے لے جایا گیا، نوٹ کریں۔',
      'شائستگی سے پوچھیں کہ گرفتاری کی وجہ کیا ہے اور ممکن ہو تو افسران کے نام نوٹ کریں۔',
      'فوراً گھر والوں کو اطلاع دیں اور وکیل یا قانونی مدد کی تنظیم سے رابطہ کریں۔',
      'کوئی کاغذ بغیر پڑھے یا سمجھے دستخط نہ کریں۔',
      'ہر بات کا تحریری ریکارڈ رکھیں: اوقات، نام اور کیا کہا گیا۔',
    ],
    documentsEn: [
      'CNIC copy of the arrested person',
      'Written timeline of the arrest',
      'Any notice or paper given by police',
      'Lawyer contact details',
    ],
    documentsUr: [
      'گرفتار شخص کے شناختی کارڈ کی نقل',
      'گرفتاری کی تحریری ترتیب وار تفصیل',
      'پولیس کی طرف سے دیا گیا کوئی نوٹس یا کاغذ',
      'وکیل کے رابطے کی تفصیل',
    ],
    cautionEn:
        'This is general information about rights, not a promise about any '
        'specific case. A lawyer who knows the facts can advise properly.',
    cautionUr:
        'یہ حقوق کے بارے میں عمومی معلومات ہے، کسی خاص مقدمے کے بارے میں وعدہ '
        'نہیں۔ حقائق جاننے والا وکیل ہی درست مشورہ دے سکتا ہے۔',
    keywords: [
      'arrest',
      'arrested',
      'bail',
      'police custody',
      'rights',
      'remand',
      'jail',
      'girftari',
      'zamanat',
      'hawalat',
      'haqooq',
      'گرفتاری',
      'ضمانت',
      'حوالات',
      'حقوق',
      'جیل',
      'رمانڈ',
    ],
  ),
  Guide(
    id: 'tenant-landlord-rent',
    categoryEn: 'Property',
    categoryUr: 'جائیداد',
    titleEn: 'Tenant, landlord and rent',
    titleUr: 'کرایہ دار، مالک مکان اور کرایہ',
    summaryEn:
        'Most rent disputes grow from unwritten arrangements. A written rent '
        'agreement, rent receipts and polite written communication protect '
        'both tenant and landlord.',
    summaryUr:
        'زیادہ تر کرایے کے جھگڑے غیر تحریری معاملات سے پیدا ہوتے ہیں۔ تحریری '
        'کرایہ نامہ، کرایے کی رسیدیں اور شائستہ تحریری رابطہ کرایہ دار اور مالک '
        'دونوں کی حفاظت کرتا ہے۔',
    stepsEn: [
      'Always make a written rent agreement stating rent, deposit, duration and notice period.',
      'Pay rent in a way that leaves proof, and keep every receipt.',
      'Put important requests or complaints in writing (message or letter) and keep copies.',
      'If asked to vacate, check what your written agreement says about notice before agreeing or refusing.',
      'If talks fail, people generally seek legal advice or approach the relevant rent forum in their area.',
    ],
    stepsUr: [
      'ہمیشہ تحریری کرایہ نامہ بنائیں جس میں کرایہ، زر ضمانت، مدت اور نوٹس کی مدت لکھی ہو۔',
      'کرایہ اس طرح ادا کریں کہ ثبوت رہے، اور ہر رسید سنبھالیں۔',
      'اہم درخواستیں یا شکایات تحریری طور پر (پیغام یا خط) کریں اور نقل رکھیں۔',
      'مکان خالی کرنے کو کہا جائے تو ماننے یا انکار سے پہلے دیکھیں کہ کرایہ نامے میں نوٹس کے بارے میں کیا لکھا ہے۔',
      'بات چیت ناکام ہو تو عام طور پر قانونی مشورہ لیا جاتا ہے یا متعلقہ رینٹ فورم سے رجوع کیا جاتا ہے۔',
    ],
    documentsEn: [
      'Signed rent agreement',
      'Rent receipts or bank transfer proofs',
      'Deposit payment proof',
      'Written messages with the other party',
    ],
    documentsUr: [
      'دستخط شدہ کرایہ نامہ',
      'کرایے کی رسیدیں یا بینک منتقلی کے ثبوت',
      'زر ضمانت کی ادائیگی کا ثبوت',
      'دوسرے فریق کے ساتھ تحریری پیغامات',
    ],
    cautionEn:
        'Rent rules differ between provinces and cities. Do not stop paying '
        'rent or change locks on your own without legal advice.',
    cautionUr:
        'کرایے کے قواعد صوبوں اور شہروں میں مختلف ہوتے ہیں۔ قانونی مشورے کے بغیر '
        'خود سے کرایہ روکنا یا تالے بدلنا نہ کریں۔',
    keywords: [
      'rent',
      'tenant',
      'landlord',
      'kiraya',
      'makan malik',
      'vacate',
      'deposit',
      'rent agreement',
      'kirayadar',
      'ghar khali',
      'کرایہ',
      'کرایہ دار',
      'مالک مکان',
      'کرایہ نامہ',
      'مکان خالی',
    ],
  ),
  Guide(
    id: 'cheque-dishonour',
    categoryEn: 'Money',
    categoryUr: 'رقم',
    titleEn: 'Cheque dishonour (bounced cheque)',
    titleUr: 'چیک واپس ہونا (ڈس آنر)',
    summaryEn:
        'When a cheque is returned unpaid by the bank, the bank memo stating '
        'the reason is a key document. Keep the original cheque and memo safe '
        'and act through proper channels.',
    summaryUr:
        'جب بینک چیک بغیر ادائیگی واپس کرے تو وجہ بتانے والا بینک میمو اہم دستاویز '
        'ہوتا ہے۔ اصل چیک اور میمو سنبھال کر رکھیں اور درست راستے سے آگے بڑھیں۔',
    stepsEn: [
      'Collect the returned cheque and the bank memo showing why it was not paid.',
      'Write down the full story: who gave the cheque, for what, and when.',
      'Contact the person in writing and keep a copy of what you sent.',
      'Do not alter or write anything on the returned cheque.',
      'Take the documents to a lawyer to understand your options before taking any step.',
    ],
    stepsUr: [
      'واپس آیا چیک اور بینک میمو حاصل کریں جس میں وجہ لکھی ہو کہ ادائیگی کیوں نہ ہوئی۔',
      'پوری بات لکھ لیں: چیک کس نے دیا، کس لیے دیا اور کب دیا۔',
      'اس شخص سے تحریری رابطہ کریں اور بھیجی گئی بات کی نقل رکھیں۔',
      'واپس آئے چیک پر کچھ نہ لکھیں اور نہ تبدیلی کریں۔',
      'کوئی قدم اٹھانے سے پہلے دستاویزات لے کر وکیل سے اپنے راستے سمجھیں۔',
    ],
    documentsEn: [
      'Original returned cheque',
      'Bank dishonour memo',
      'Proof of the underlying deal or loan (agreement, messages, receipts)',
      'Copies of written demands you sent',
    ],
    documentsUr: [
      'اصل واپس آیا چیک',
      'بینک کا ڈس آنر میمو',
      'اصل سودے یا قرض کا ثبوت (معاہدہ، پیغامات، رسیدیں)',
      'بھیجے گئے تحریری مطالبوں کی نقول',
    ],
    cautionEn:
        'Cheque cases depend heavily on facts and documents. Do not threaten '
        'anyone; use lawful channels and legal advice.',
    cautionUr:
        'چیک کے مقدمات حقائق اور دستاویزات پر بہت منحصر ہوتے ہیں۔ کسی کو دھمکی '
        'نہ دیں؛ قانونی راستہ اور قانونی مشورہ اختیار کریں۔',
    keywords: [
      'cheque',
      'check bounce',
      'bounced',
      'dishonour',
      'dishonor',
      'cheque bounce',
      'cheque wapas',
      'bank memo',
      'udhaar',
      'چیک',
      'چیک واپس',
      'بینک میمو',
      'ادھار',
    ],
  ),
  Guide(
    id: 'consumer-complaint',
    categoryEn: 'Consumer',
    categoryUr: 'صارف',
    titleEn: 'Consumer complaint (faulty product or service)',
    titleUr: 'صارف شکایت (خراب چیز یا سروس)',
    summaryEn:
        'If you bought a faulty product or paid for a poor service, your '
        'receipt is your strongest tool. Complain in writing first, then use '
        'consumer forums if needed.',
    summaryUr:
        'اگر آپ نے خراب چیز خریدی یا ناقص سروس کے پیسے دیے تو رسید آپ کا سب سے '
        'مضبوط ذریعہ ہے۔ پہلے تحریری شکایت کریں، پھر ضرورت پڑے تو کنزیومر فورم '
        'استعمال کریں۔',
    stepsEn: [
      'Keep the receipt, warranty card and packaging; photograph the fault.',
      'Complain to the seller or company in writing and note the date and reply.',
      'Clearly state what you want: repair, replacement or refund.',
      'If unresolved, people generally approach the consumer court or consumer protection authority in their province.',
      'Keep copies of everything you submit.',
    ],
    stepsUr: [
      'رسید، وارنٹی کارڈ اور پیکنگ رکھیں؛ خرابی کی تصویر بنائیں۔',
      'بیچنے والے یا کمپنی کو تحریری شکایت کریں اور تاریخ و جواب نوٹ کریں۔',
      'واضح لکھیں کہ آپ کیا چاہتے ہیں: مرمت، تبدیلی یا رقم واپسی۔',
      'مسئلہ حل نہ ہو تو عام طور پر اپنے صوبے کی کنزیومر کورٹ یا صارف تحفظ اتھارٹی سے رجوع کیا جاتا ہے۔',
      'جو کچھ جمع کرائیں اس کی نقول رکھیں۔',
    ],
    documentsEn: [
      'Purchase receipt or invoice',
      'Warranty card',
      'Photos of the fault',
      'Written complaint and replies',
    ],
    documentsUr: [
      'خرید کی رسید یا انوائس',
      'وارنٹی کارڈ',
      'خرابی کی تصاویر',
      'تحریری شکایت اور جوابات',
    ],
    cautionEn:
        'Consumer forums and procedures differ by province. A small, clear '
        'paper trail usually helps more than arguments.',
    cautionUr:
        'کنزیومر فورم اور طریقہ کار صوبے کے حساب سے مختلف ہوتے ہیں۔ چھوٹا مگر '
        'واضح تحریری ریکارڈ بحث سے زیادہ مدد کرتا ہے۔',
    keywords: [
      'consumer',
      'faulty',
      'refund',
      'warranty',
      'shopkeeper',
      'product',
      'service',
      'kharaab',
      'paisay wapas',
      'dukan',
      'consumer court',
      'صارف',
      'خراب',
      'رقم واپسی',
      'وارنٹی',
      'دکاندار',
      'کنزیومر کورٹ',
    ],
  ),
  Guide(
    id: 'unpaid-salary-workplace',
    categoryEn: 'Work',
    categoryUr: 'ملازمت',
    titleEn: 'Unpaid salary and workplace problems',
    titleUr: 'تنخواہ نہ ملنا اور ملازمت کے مسائل',
    summaryEn:
        'If salary is unpaid or you were removed unfairly, your appointment '
        'letter, payslips and written communication are the base of any claim. '
        'Labour offices generally handle worker complaints.',
    summaryUr:
        'اگر تنخواہ نہ ملے یا ناحق نکال دیا جائے تو تقرری خط، تنخواہ کی پرچیاں '
        'اور تحریری رابطہ کسی بھی دعوے کی بنیاد ہوتے ہیں۔ مزدور دفتر عام طور پر '
        'کارکنوں کی شکایات دیکھتے ہیں۔',
    stepsEn: [
      'Write down your joining date, agreed salary, and which months are unpaid.',
      'Ask the employer in writing for your dues and keep a copy.',
      'Do not sign a resignation or settlement you do not understand.',
      'If unpaid, people generally approach the labour office or seek legal advice.',
      'Keep proof of attendance and work you performed.',
    ],
    stepsUr: [
      'ملازمت شروع کرنے کی تاریخ، طے شدہ تنخواہ اور کون سے مہینے باقی ہیں، لکھ لیں۔',
      'آجر سے تحریری طور پر اپنے واجبات مانگیں اور نقل رکھیں۔',
      'ایسا استعفیٰ یا تصفیہ دستخط نہ کریں جو سمجھ نہ آئے۔',
      'ادائیگی نہ ہو تو عام طور پر مزدور دفتر سے رجوع یا قانونی مشورہ لیا جاتا ہے۔',
      'حاضری اور کیے گئے کام کا ثبوت رکھیں۔',
    ],
    documentsEn: [
      'Appointment or offer letter',
      'Payslips or bank salary credits',
      'Attendance or work records',
      'Written requests and employer replies',
    ],
    documentsUr: [
      'تقرری یا آفر خط',
      'تنخواہ کی پرچیاں یا بینک میں تنخواہ آنے کا ریکارڈ',
      'حاضری یا کام کا ریکارڈ',
      'تحریری درخواستیں اور آجر کے جوابات',
    ],
    cautionEn:
        'Workplace rules depend on your contract and province. Read any '
        'settlement fully before signing.',
    cautionUr:
        'ملازمت کے قواعد آپ کے معاہدے اور صوبے پر منحصر ہوتے ہیں۔ تصفیہ دستخط '
        'کرنے سے پہلے پورا پڑھیں۔',
    keywords: [
      'salary',
      'unpaid',
      'job',
      'fired',
      'employer',
      'tankhwah',
      'naukri',
      'boss',
      'labour',
      'mazdoor',
      'salary nahi mili',
      'تنخواہ',
      'ملازمت',
      'نوکری',
      'مزدور',
      'آجر',
    ],
  ),
  Guide(
    id: 'family-maintenance-khula',
    categoryEn: 'Family',
    categoryUr: 'خاندان',
    titleEn: 'Family matters: maintenance and khula (general)',
    titleUr: 'خاندانی معاملات: نان نفقہ اور خلع (عمومی)',
    summaryEn:
        'Family matters are sensitive and fact-specific. In general, '
        'maintenance for wife and children and dissolution of marriage '
        'including khula go through family courts, and a nikah nama is a '
        'central document.',
    summaryUr:
        'خاندانی معاملات حساس اور حقائق پر منحصر ہوتے ہیں۔ عام طور پر بیوی اور '
        'بچوں کا نان نفقہ اور خلع سمیت نکاح کی تحلیل فیملی کورٹ کے ذریعے ہوتی ہے، '
        'اور نکاح نامہ مرکزی دستاویز ہوتا ہے۔',
    stepsEn: [
      'Keep your nikah nama and CNIC copies safe; note important dates.',
      'Write down expenses for children and household if maintenance is the issue.',
      'Try respectful family mediation first if it is safe to do so.',
      'For a court route, take your documents to a family lawyer or legal aid service.',
      'Union council records matter for marriage and divorce registration; keep copies of any certificate.',
    ],
    stepsUr: [
      'نکاح نامہ اور شناختی کارڈ کی نقول سنبھالیں؛ اہم تاریخیں نوٹ کریں۔',
      'اگر نان نفقے کا مسئلہ ہے تو بچوں اور گھر کے اخراجات لکھ لیں۔',
      'اگر محفوظ ہو تو پہلے عزت کے ساتھ خاندانی ثالثی کی کوشش کریں۔',
      'عدالتی راستے کے لیے دستاویزات لے کر فیملی وکیل یا قانونی مدد کی خدمت سے رجوع کریں۔',
      'شادی اور طلاق کے اندراج میں یونین کونسل کا ریکارڈ اہم ہوتا ہے؛ کسی بھی سرٹیفکیٹ کی نقل رکھیں۔',
    ],
    documentsEn: [
      'Nikah nama copy',
      'CNIC copies of spouses and children birth records',
      'Expense records for maintenance',
      'Any union council certificate copies',
    ],
    documentsUr: [
      'نکاح نامے کی نقل',
      'میاں بیوی کے شناختی کارڈ اور بچوں کے پیدائش ریکارڈ کی نقول',
      'نان نفقے کے اخراجات کا ریکارڈ',
      'یونین کونسل کے سرٹیفکیٹ کی نقول',
    ],
    cautionEn:
        'This guide is general information only. Family cases need a lawyer '
        'who hears the full facts; do not rely on hearsay.',
    cautionUr:
        'یہ رہنمائی صرف عمومی معلومات ہے۔ خاندانی مقدمات میں مکمل حقائق سننے '
        'والا وکیل ضروری ہے؛ سنی سنائی بات پر بھروسا نہ کریں۔',
    keywords: [
      'khula',
      'maintenance',
      'divorce',
      'talaq',
      'nikah',
      'wife',
      'husband',
      'children expenses',
      'nafaqa',
      'family court',
      'union council',
      'خلع',
      'نان نفقہ',
      'طلاق',
      'نکاح نامہ',
      'فیملی کورٹ',
      'یونین کونسل',
    ],
  ),
  Guide(
    id: 'traffic-challan',
    categoryEn: 'Traffic',
    categoryUr: 'ٹریفک',
    titleEn: 'Traffic challan',
    titleUr: 'ٹریفک چالان',
    summaryEn:
        'A traffic challan is a fine notice for a traffic violation. Keep the '
        'challan slip, check its details carefully, and pay or challenge it '
        'through the official channel written on it.',
    summaryUr:
        'ٹریفک چالان ٹریفک خلاف ورزی پر جرمانے کا نوٹس ہوتا ہے۔ چالان کی پرچی '
        'رکھیں، تفصیل غور سے دیکھیں، اور اس پر لکھے سرکاری راستے سے ادائیگی یا '
        'اعتراض کریں۔',
    stepsEn: [
      'Read the challan slip: vehicle number, date, place and stated violation.',
      'If details are wrong, note the error and keep evidence such as photos.',
      'Pay through the official channel mentioned on the slip and keep the paid receipt.',
      'If you believe it is unjust, ask the traffic office how it can be challenged.',
      'Carry your driving licence and vehicle documents to avoid repeat trouble.',
    ],
    stepsUr: [
      'چالان کی پرچی پڑھیں: گاڑی نمبر، تاریخ، جگہ اور بتائی گئی خلاف ورزی۔',
      'تفصیل غلط ہو تو غلطی نوٹ کریں اور تصاویر جیسا ثبوت رکھیں۔',
      'پرچی پر لکھے سرکاری راستے سے ادائیگی کریں اور ادا شدہ رسید رکھیں۔',
      'اگر آپ سمجھتے ہیں کہ ناانصافی ہے تو ٹریفک دفتر سے پوچھیں کہ اعتراض کیسے ہوتا ہے۔',
      'ڈرائیونگ لائسنس اور گاڑی کے کاغذات ساتھ رکھیں تاکہ دوبارہ مسئلہ نہ ہو۔',
    ],
    documentsEn: [
      'Challan slip',
      'Driving licence',
      'Vehicle registration documents',
      'Paid receipt after payment',
    ],
    documentsUr: [
      'چالان کی پرچی',
      'ڈرائیونگ لائسنس',
      'گاڑی کے رجسٹریشن کاغذات',
      'ادائیگی کے بعد ادا شدہ رسید',
    ],
    cautionEn:
        'Fine amounts and payment methods change and differ by city. Trust '
        'only the official slip and office, not random messages.',
    cautionUr:
        'جرمانے کی رقم اور ادائیگی کا طریقہ بدلتا رہتا ہے اور شہر کے حساب سے '
        'مختلف ہوتا ہے۔ صرف سرکاری پرچی اور دفتر پر بھروسا کریں، بے نام پیغامات '
        'پر نہیں۔',
    keywords: [
      'challan',
      'traffic',
      'fine',
      'licence',
      'license',
      'driving',
      'traffic police',
      'jurmana',
      'gadi',
      'چالان',
      'ٹریفک',
      'جرمانہ',
      'لائسنس',
    ],
  ),
  Guide(
    id: 'online-fraud-cybercrime',
    categoryEn: 'Online safety',
    categoryUr: 'آن لائن حفاظت',
    titleEn: 'Online fraud and cybercrime',
    titleUr: 'آن لائن فراڈ اور سائبر کرائم',
    summaryEn:
        'Online fraud includes fake bank calls, hacked accounts and scams. '
        'Act fast: secure your accounts, inform your bank, save evidence, '
        'and report through official cybercrime channels such as FIA and PTA '
        'complaint routes in general.',
    summaryUr:
        'آن لائن فراڈ میں جعلی بینک کالز، ہیک شدہ اکاؤنٹس اور دھوکے شامل ہیں۔ '
        'جلدی کریں: اکاؤنٹس محفوظ کریں، بینک کو اطلاع دیں، ثبوت محفوظ کریں اور '
        'عام طور پر ایف آئی اے اور پی ٹی اے کے سرکاری شکایتی راستوں سے رپورٹ کریں۔',
    stepsEn: [
      'Stop contact with the scammer and do not send more money or codes.',
      'Call your bank through its official number if money or card details are involved.',
      'Change passwords and turn on two-step verification where available.',
      'Save screenshots, numbers, links and transaction proofs before blocking.',
      'Report to the FIA cybercrime wing or PTA through their official complaint channels.',
    ],
    stepsUr: [
      'دھوکے باز سے رابطہ بند کریں اور مزید رقم یا کوڈ نہ بھیجیں۔',
      'اگر رقم یا کارڈ کی تفصیل شامل ہے تو بینک کے سرکاری نمبر پر کال کریں۔',
      'پاس ورڈ بدلیں اور جہاں ممکن ہو دو مرحلہ تصدیق آن کریں۔',
      'بلاک کرنے سے پہلے اسکرین شاٹس، نمبر، لنکس اور لین دین کے ثبوت محفوظ کریں۔',
      'ایف آئی اے سائبر کرائم ونگ یا پی ٹی اے کے سرکاری شکایتی راستوں سے رپورٹ کریں۔',
    ],
    documentsEn: [
      'Screenshots of chats, calls and profiles',
      'Transaction receipts and bank statements',
      'Phone numbers and links used by the scammer',
      'Written timeline of what happened',
    ],
    documentsUr: [
      'چیٹس، کالز اور پروفائلز کے اسکرین شاٹس',
      'لین دین کی رسیدیں اور بینک اسٹیٹمنٹ',
      'دھوکے باز کے استعمال کردہ نمبر اور لنکس',
      'واقعے کی تحریری ترتیب وار تفصیل',
    ],
    cautionEn:
        'Banks never ask for your PIN or one-time code. Anyone asking is '
        'almost certainly a scammer, whatever name they claim.',
    cautionUr:
        'بینک کبھی آپ کا پن یا ایک وقتی کوڈ نہیں مانگتا۔ مانگنے والا تقریباً '
        'یقینی طور پر دھوکے باز ہے، چاہے جو نام بتائے۔',
    keywords: [
      'fraud',
      'scam',
      'online',
      'hacked',
      'cybercrime',
      'fia',
      'pta',
      'bank call',
      'otp',
      'dhoka',
      'account hack',
      'fake call',
      'فراڈ',
      'دھوکا',
      'ہیک',
      'سائبر کرائم',
      'جعلی کال',
    ],
  ),
  Guide(
    id: 'harassment',
    categoryEn: 'Safety',
    categoryUr: 'حفاظت',
    titleEn: 'Harassment',
    titleUr: 'ہراسانی',
    summaryEn:
        'Harassment at work, in public or online should be taken seriously. '
        'Your dignity is protected by the Constitution (Article 14). Save '
        'evidence, tell someone you trust, and use official complaint '
        'channels.',
    summaryUr:
        'کام کی جگہ، عوامی جگہ یا آن لائن ہراسانی کو سنجیدگی سے لینا چاہیے۔ آپ '
        'کی عزت نفس آئین کے آرٹیکل 14 کے تحت محفوظ ہے۔ ثبوت محفوظ کریں، کسی '
        'بھروسے والے کو بتائیں اور سرکاری شکایتی راستے استعمال کریں۔',
    stepsEn: [
      'If you are in immediate danger, get to a safe place and call police on 15.',
      'Save evidence: messages, screenshots, dates, times and witnesses.',
      'Tell a trusted person and, at a workplace, use the internal complaint process if one exists.',
      'For online harassment, report the account on the platform and keep evidence before blocking.',
      'You can generally approach police or a legal aid organisation for guidance on formal complaint.',
    ],
    stepsUr: [
      'اگر فوری خطرہ ہے تو محفوظ جگہ جائیں اور پولیس کو 15 پر کال کریں۔',
      'ثبوت محفوظ کریں: پیغامات، اسکرین شاٹس، تاریخیں، اوقات اور گواہ۔',
      'کسی بھروسے والے کو بتائیں اور کام کی جگہ پر اندرونی شکایتی طریقہ موجود ہو تو استعمال کریں۔',
      'آن لائن ہراسانی پر پلیٹ فارم پر اکاؤنٹ رپورٹ کریں اور بلاک سے پہلے ثبوت رکھیں۔',
      'رسمی شکایت کی رہنمائی کے لیے عام طور پر پولیس یا قانونی مدد کی تنظیم سے رجوع کیا جا سکتا ہے۔',
    ],
    documentsEn: [
      'Screenshots and messages with dates',
      'Names of witnesses',
      'Written record of each incident',
      'Copies of complaints you filed',
    ],
    documentsUr: [
      'تاریخ کے ساتھ اسکرین شاٹس اور پیغامات',
      'گواہوں کے نام',
      'ہر واقعے کا تحریری ریکارڈ',
      'درج کرائی گئی شکایات کی نقول',
    ],
    cautionEn:
        'You do not have to face this alone. Legal aid and support '
        'organisations can explain options confidentially.',
    cautionUr:
        'آپ کو اس کا سامنا اکیلے نہیں کرنا پڑتا۔ قانونی مدد اور سپورٹ تنظیمیں '
        'رازداری سے راستے سمجھا سکتی ہیں۔',
    keywords: [
      'harassment',
      'harass',
      'threat',
      'blackmail',
      'stalking',
      'dhamki',
      'tung karna',
      'workplace harassment',
      'online harassment',
      'ہراسانی',
      'دھمکی',
      'بلیک میل',
    ],
  ),
  Guide(
    id: 'property-written-agreements',
    categoryEn: 'Property',
    categoryUr: 'جائیداد',
    titleEn: 'Property and written agreements',
    titleUr: 'جائیداد اور تحریری معاہدے',
    summaryEn:
        'Property deals done on trust and verbal promises cause long disputes. '
        'Verify documents, write everything down, use witnesses, and register '
        'where registration applies.',
    summaryUr:
        'بھروسے اور زبانی وعدوں پر ہونے والے جائیداد کے سودے لمبے جھگڑے پیدا '
        'کرتے ہیں۔ دستاویزات کی تصدیق کریں، سب کچھ لکھیں، گواہ رکھیں اور جہاں '
        'رجسٹریشن لاگو ہو وہاں کرائیں۔',
    stepsEn: [
      'Check ownership documents before paying any advance.',
      'Write the full agreement: parties, property details, price, payment schedule and dates.',
      'Use witnesses who are present when the agreement is signed.',
      'Pay through traceable means and keep receipts for every payment.',
      'Ask a lawyer to review large deals before signing or paying.',
    ],
    stepsUr: [
      'کوئی پیشگی رقم دینے سے پہلے ملکیت کی دستاویزات دیکھیں۔',
      'مکمل معاہدہ لکھیں: فریقین، جائیداد کی تفصیل، قیمت، ادائیگی کا شیڈول اور تاریخیں۔',
      'ایسے گواہ رکھیں جو دستخط کے وقت موجود ہوں۔',
      'ادائیگی قابل سراغ طریقے سے کریں اور ہر ادائیگی کی رسید رکھیں۔',
      'بڑے سودوں پر دستخط یا ادائیگی سے پہلے وکیل سے جائزہ کرائیں۔',
    ],
    documentsEn: [
      'Ownership documents of the property',
      'Signed written agreement with witnesses',
      'Payment receipts and bank proofs',
      'CNIC copies of parties and witnesses',
    ],
    documentsUr: [
      'جائیداد کی ملکیت کی دستاویزات',
      'گواہوں کے ساتھ دستخط شدہ تحریری معاہدہ',
      'ادائیگی کی رسیدیں اور بینک ثبوت',
      'فریقین اور گواہوں کے شناختی کارڈ کی نقول',
    ],
    cautionEn:
        'Never pay full price on a verbal promise or an unread stamp paper. '
        'Property records and rules vary by area.',
    cautionUr:
        'زبانی وعدے یا بغیر پڑھے اسٹامپ پیپر پر پوری قیمت کبھی نہ دیں۔ جائیداد '
        'کے ریکارڈ اور قواعد علاقے کے حساب سے مختلف ہوتے ہیں۔',
    keywords: [
      'property',
      'plot',
      'agreement',
      'stamp paper',
      'registry',
      'zameen',
      'jaidad',
      'bayana',
      'witness',
      'gawah',
      'sale deed',
      'جائیداد',
      'پلاٹ',
      'معاہدہ',
      'اسٹامپ پیپر',
      'رجسٹری',
      'زمین',
      'گواہ',
    ],
  ),
  Guide(
    id: 'court-notice-summons',
    categoryEn: 'Court',
    categoryUr: 'عدالت',
    titleEn: 'Court notice or summons received',
    titleUr: 'عدالتی نوٹس یا سمن موصول ہونا',
    summaryEn:
        'Receiving a court notice or summons does not mean you have lost. It '
        'means you must respond properly and on time. Ignoring it is the '
        'riskiest choice.',
    summaryUr:
        'عدالتی نوٹس یا سمن ملنے کا مطلب یہ نہیں کہ آپ ہار گئے۔ اس کا مطلب ہے کہ '
        'آپ کو درست طریقے سے اور وقت پر جواب دینا ہے۔ اسے نظر انداز کرنا سب سے '
        'خطرناک انتخاب ہے۔',
    stepsEn: [
      'Read the notice fully: which court, case details, and the date mentioned.',
      'Note the date you received it and keep the envelope or delivery proof.',
      'Do not ignore the date; take the notice to a lawyer promptly.',
      'Collect documents related to the matter before the hearing date.',
      'Attend on the given date or through your lawyer as advised.',
    ],
    stepsUr: [
      'نوٹس پورا پڑھیں: کون سی عدالت، مقدمے کی تفصیل اور لکھی گئی تاریخ۔',
      'ملنے کی تاریخ نوٹ کریں اور لفافہ یا ترسیل کا ثبوت رکھیں۔',
      'تاریخ نظر انداز نہ کریں؛ نوٹس جلد وکیل کے پاس لے جائیں۔',
      'سماعت کی تاریخ سے پہلے معاملے سے متعلق دستاویزات جمع کریں۔',
      'دی گئی تاریخ پر خود یا وکیل کے ذریعے، جیسا مشورہ ملے، حاضر ہوں۔',
    ],
    documentsEn: [
      'The notice or summons itself',
      'Envelope or delivery proof with date',
      'Documents related to the case',
      'CNIC copy',
    ],
    documentsUr: [
      'نوٹس یا سمن بذات خود',
      'تاریخ کے ساتھ لفافہ یا ترسیل کا ثبوت',
      'مقدمے سے متعلق دستاویزات',
      'شناختی کارڈ کی نقل',
    ],
    cautionEn:
        'Dates in notices matter. Only a lawyer who reads your notice can '
        'tell you exactly what response is needed.',
    cautionUr:
        'نوٹس میں لکھی تاریخیں اہم ہوتی ہیں۔ صرف آپ کا نوٹس پڑھنے والا وکیل ہی '
        'بتا سکتا ہے کہ درست جواب کیا ہے۔',
    keywords: [
      'court notice',
      'summons',
      'legal notice',
      'court',
      'adalat',
      'notice',
      'saman',
      'hearing',
      'peshgi',
      'wakeel notice',
      'عدالتی نوٹس',
      'سمن',
      'عدالت',
      'قانونی نوٹس',
      'پیشی',
    ],
  ),
  Guide(
    id: 'inheritance-basics',
    categoryEn: 'Family and property',
    categoryUr: 'خاندان اور جائیداد',
    titleEn: 'Inheritance basics after a death in the family',
    titleUr: 'خاندان میں وفات کے بعد وراثت کی بنیادی باتیں',
    summaryEn:
        'When a family member passes away, property and money left behind '
        'generally pass to the legal heirs. Writing down all heirs and all '
        'assets first, and keeping every original document safe, prevents '
        'most disputes later.',
    summaryUr:
        'جب خاندان کا کوئی فرد وفات پا جائے تو چھوڑی گئی جائیداد اور رقم عام '
        'طور پر قانونی ورثا کو ملتی ہے۔ پہلے تمام ورثا اور تمام اثاثے لکھ لینا '
        'اور ہر اصل دستاویز سنبھال کر رکھنا بعد کے زیادہ تر جھگڑوں سے بچاتا ہے۔',
    stepsEn: [
      'Obtain the death certificate and keep several copies with the family record.',
      'Write a complete list of legal heirs, including daughters and widows, and a complete list of property, bank accounts and other assets.',
      'Gather title documents, bank papers and identity documents of the deceased and the heirs before visiting any office.',
      'Ask NADRA, the relevant court or a lawyer which succession or inheritance document applies in your case, because the route can differ for movable and immovable property.',
      'Do not sign a blank paper, a relinquishment deed or any document you have not read and understood.',
    ],
    stepsUr: [
      'وفات کا سرٹیفکیٹ حاصل کریں اور اس کی کئی نقلیں خاندانی ریکارڈ کے ساتھ رکھیں۔',
      'قانونی ورثا کی مکمل فہرست لکھیں، بیٹیوں اور بیواؤں سمیت، اور جائیداد، بینک کھاتوں اور دیگر اثاثوں کی مکمل فہرست بھی بنائیں۔',
      'کسی دفتر جانے سے پہلے مرحوم اور ورثا کی ملکیت کی دستاویزات، بینک کاغذات اور شناختی دستاویزات جمع کریں۔',
      'نادرا، متعلقہ عدالت یا وکیل سے پوچھیں کہ آپ کے معاملے میں کون سی جانشینی یا وراثت کی دستاویز لگے گی، کیونکہ منقولہ اور غیر منقولہ جائیداد کا راستہ مختلف ہو سکتا ہے۔',
      'خالی کاغذ، دستبرداری کی دستاویز یا کوئی ایسا کاغذ دستخط نہ کریں جو آپ نے پڑھا اور سمجھا نہ ہو۔',
    ],
    documentsEn: [
      'Death certificate of the deceased',
      'CNIC copies of all legal heirs',
      'Family record such as a family registration certificate, if available',
      'Property title documents and bank account papers',
    ],
    documentsUr: [
      'مرحوم کا وفات سرٹیفکیٹ',
      'تمام قانونی ورثا کے شناختی کارڈ کی نقلیں',
      'خاندانی ریکارڈ، مثلاً فیملی رجسٹریشن سرٹیفکیٹ، اگر موجود ہو',
      'جائیداد کی ملکیت کی دستاویزات اور بینک کھاتے کے کاغذات',
    ],
    cautionEn:
        'Shares depend on the exact family situation, so this guide does not '
        'calculate any share. A lawyer who sees the family tree and the '
        'documents can explain who inherits what.',
    cautionUr:
        'حصے خاندان کی اصل صورتحال پر منحصر ہوتے ہیں، اس لیے یہ رہنمائی کسی کا '
        'حصہ نہیں گنتی۔ خاندانی شجرہ اور دستاویزات دیکھنے والا وکیل بتا سکتا ہے '
        'کہ کس کو کیا ملے گا۔',
    keywords: [
      'inheritance',
      'heir',
      'heirs',
      'succession',
      'succession certificate',
      'warasat',
      'wirasat',
      'jaidad taqseem',
      'jaidad ki warasat',
      'walid ki jaidad',
      'hissa',
      'taqseem',
      'father property',
      'mother property',
      'death certificate',
      'family tree',
      'وراثت',
      'وارث',
      'ورثا',
      'جانشینی',
      'وفات سرٹیفکیٹ',
      'جائیداد کی تقسیم',
    ],
  ),
  Guide(
    id: 'cnic-nadra-correction',
    categoryEn: 'Identity documents',
    categoryUr: 'شناختی دستاویزات',
    titleEn: 'CNIC and NADRA record correction',
    titleUr: 'شناختی کارڈ اور نادرا ریکارڈ کی درستی',
    summaryEn:
        'A wrong name spelling, date of birth or address on a CNIC can block '
        'bank accounts, admissions and jobs. Corrections generally go through '
        'NADRA with supporting documents that prove the correct detail.',
    summaryUr:
        'شناختی کارڈ پر نام کی غلط املا، تاریخ پیدائش یا پتہ بینک کھاتے، داخلے '
        'اور نوکری میں رکاوٹ بن سکتا ہے۔ درستی عام طور پر نادرا کے ذریعے ان '
        'دستاویزات کے ساتھ ہوتی ہے جو درست تفصیل ثابت کریں۔',
    stepsEn: [
      'Compare the CNIC with your birth certificate, educational certificates and family record, and note every detail that differs.',
      'Collect the supporting document that proves the correct detail before applying, such as a birth certificate or educational certificate.',
      'Apply for modification or correction through NADRA, in person or through its official online service if available to you.',
      'Keep the application receipt and tracking detail safe until the corrected card is in your hand.',
      'After receiving the card, check every field again and update your bank and other records if your details changed.',
    ],
    stepsUr: [
      'شناختی کارڈ کا موازنہ پیدائش سرٹیفکیٹ، تعلیمی اسناد اور خاندانی ریکارڈ سے کریں اور ہر مختلف تفصیل نوٹ کریں۔',
      'درخواست سے پہلے وہ دستاویز جمع کریں جو درست تفصیل ثابت کرے، مثلاً پیدائش سرٹیفکیٹ یا تعلیمی سند۔',
      'نادرا کے ذریعے تبدیلی یا درستی کی درخواست دیں، خود جا کر یا اس کی سرکاری آن لائن سروس سے، اگر آپ کے لیے دستیاب ہو۔',
      'درخواست کی رسید اور ٹریکنگ تفصیل اس وقت تک سنبھال کر رکھیں جب تک درست کارڈ آپ کے ہاتھ میں نہ آ جائے۔',
      'کارڈ ملنے کے بعد ہر خانہ دوبارہ چیک کریں اور اگر تفصیل بدلی ہو تو بینک اور دیگر ریکارڈ بھی تازہ کریں۔',
    ],
    documentsEn: [
      'Current CNIC',
      'Birth certificate or B-Form record',
      'Educational certificates showing the correct name or date of birth',
      'Application receipt and tracking detail from NADRA',
    ],
    documentsUr: [
      'موجودہ شناختی کارڈ',
      'پیدائش سرٹیفکیٹ یا ب فارم کا ریکارڈ',
      'درست نام یا تاریخ پیدائش دکھانے والی تعلیمی اسناد',
      'نادرا کی درخواست رسید اور ٹریکنگ تفصیل',
    ],
    cautionEn:
        'Share CNIC copies only where genuinely needed, and never hand your '
        'original card or its details to an agent who promises a shortcut. '
        'Use official NADRA channels only.',
    cautionUr:
        'شناختی کارڈ کی نقلیں صرف وہیں دیں جہاں واقعی ضرورت ہو، اور اصل کارڈ یا '
        'اس کی تفصیل کسی ایسے ایجنٹ کو نہ دیں جو شارٹ کٹ کا وعدہ کرے۔ صرف '
        'نادرا کے سرکاری ذرائع استعمال کریں۔',
    keywords: [
      'cnic',
      'nadra',
      'identity card',
      'shanakhti card',
      'cnic correction',
      'name spelling',
      'date of birth correction',
      'b form',
      'b-form',
      'lost cnic',
      'address change',
      'frc',
      'شناختی کارڈ',
      'نادرا',
      'نام کی درستی',
      'تاریخ پیدائش',
      'ب فارم',
    ],
  ),
  Guide(
    id: 'utility-bill-dispute',
    categoryEn: 'Bills and services',
    categoryUr: 'بل اور خدمات',
    titleEn: 'Electricity or gas bill dispute',
    titleUr: 'بجلی یا گیس کے بل کا تنازع',
    summaryEn:
        'A suddenly high electricity or gas bill is often a meter reading '
        'mistake. Comparing the bill with your actual meter reading and '
        'complaining in writing, with proof kept, is the practical first step.',
    summaryUr:
        'اچانک بڑھا ہوا بجلی یا گیس کا بل اکثر میٹر ریڈنگ کی غلطی ہوتا ہے۔ بل کا '
        'موازنہ اپنی اصل میٹر ریڈنگ سے کرنا اور ثبوت سنبھال کر تحریری شکایت کرنا '
        'عملی پہلا قدم ہے۔',
    stepsEn: [
      'Photograph your meter reading with the date visible and compare it with the reading printed on the bill.',
      'Compare the last few bills for units used and note any sudden jump you cannot explain.',
      'File a written complaint with your electricity or gas company and keep the complaint reference number.',
      'Ask clearly whether the bill can be corrected, and get the answer in writing where possible.',
      'Keep paying attention to due dates while the complaint is open, and ask the company what to pay so your connection is not put at risk.',
    ],
    stepsUr: [
      'اپنی میٹر ریڈنگ کی تصویر تاریخ کے ساتھ لیں اور اس کا موازنہ بل پر چھپی ریڈنگ سے کریں۔',
      'پچھلے چند بلوں میں استعمال شدہ یونٹس کا موازنہ کریں اور کوئی اچانک اضافہ نوٹ کریں جس کی وجہ سمجھ نہ آئے۔',
      'اپنی بجلی یا گیس کمپنی کو تحریری شکایت دیں اور شکایت کا حوالہ نمبر سنبھال کر رکھیں۔',
      'واضح پوچھیں کہ کیا بل درست ہو سکتا ہے، اور ممکن ہو تو جواب تحریری طور پر لیں۔',
      'شکایت کھلی ہونے کے دوران آخری تاریخوں پر دھیان رکھیں اور کمپنی سے پوچھیں کہ کتنا ادا کریں تاکہ کنکشن خطرے میں نہ پڑے۔',
    ],
    documentsEn: [
      'The disputed bill and the previous few bills',
      'Dated photo of your meter reading',
      'Written complaint copy and its reference number',
      'Payment receipts for bills you have paid',
    ],
    documentsUr: [
      'متنازع بل اور پچھلے چند بل',
      'میٹر ریڈنگ کی تاریخ والی تصویر',
      'تحریری شکایت کی نقل اور اس کا حوالہ نمبر',
      'ادا کیے گئے بلوں کی رسیدیں',
    ],
    cautionEn:
        'Do not tamper with a meter or use an unauthorised connection to '
        'settle a dispute. If the company does not resolve a genuine '
        'complaint, people generally escalate to the relevant regulator or '
        'take legal advice.',
    cautionUr:
        'تنازع ختم کرنے کے لیے میٹر سے چھیڑ چھاڑ یا غیر مجاز کنکشن استعمال نہ '
        'کریں۔ اگر کمپنی اصل شکایت حل نہ کرے تو عام طور پر متعلقہ ریگولیٹر سے '
        'رجوع یا قانونی مشورہ لیا جاتا ہے۔',
    keywords: [
      'electricity bill',
      'gas bill',
      'utility bill',
      'bijli bill',
      'meter reading',
      'overbilling',
      'wrong bill',
      'bill dispute',
      'bijli ka bill',
      'gas ka bill',
      'units',
      'wapda',
      'sui gas',
      'بجلی کا بل',
      'گیس کا بل',
      'میٹر ریڈنگ',
      'غلط بل',
      'زیادہ بل',
    ],
  ),
];

/// Looks up a guide by id, or null when it does not exist.
Guide? guideById(String id) {
  for (final guide in kGuides) {
    if (guide.id == id) return guide;
  }
  return null;
}
