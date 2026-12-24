/// A province or region of Pakistan the user can select, so every guide can
/// remind them that rules, offices and forms can differ where they live.
///
/// Notes stay general on purpose. They name no statute, fee, timeline or
/// promised outcome, because those vary and change. The point is to make the
/// user check locally before acting, not to state local law.
class Province {
  const Province({
    required this.id,
    required this.nameEn,
    required this.nameUr,
    required this.noteEn,
    required this.noteUr,
  });

  final String id;
  final String nameEn;
  final String nameUr;

  /// General reminder shown with every guide for this province.
  final String noteEn;
  final String noteUr;

  String name(bool urdu) => urdu ? nameUr : nameEn;
  String note(bool urdu) => urdu ? noteUr : noteEn;
}

/// Selectable provinces and regions. Order is fixed so saved ids stay stable.
const List<Province> kProvinces = [
  Province(
    id: 'punjab',
    nameEn: 'Punjab',
    nameUr: 'پنجاب',
    noteEn:
        'You selected Punjab. Police, courts, rent, consumer and local '
        'government matters are handled through Punjab and district level '
        'offices, and their forms and procedures can differ from other '
        'provinces. Confirm the current office, form and requirements '
        'locally in Punjab before you act.',
    noteUr:
        'آپ نے پنجاب منتخب کیا ہے۔ پولیس، عدالت، کرایہ، صارف اور مقامی حکومت '
        'کے معاملات پنجاب اور ضلعی دفاتر کے ذریعے ہوتے ہیں، اور ان کے فارم اور '
        'طریقہ کار دوسرے صوبوں سے مختلف ہو سکتے ہیں۔ قدم اٹھانے سے پہلے پنجاب '
        'میں موجودہ دفتر، فارم اور شرائط کی تصدیق کر لیں۔',
  ),
  Province(
    id: 'sindh',
    nameEn: 'Sindh',
    nameUr: 'سندھ',
    noteEn:
        'You selected Sindh. Police, courts, rent, consumer and local '
        'government matters are handled through Sindh and district level '
        'offices, and their forms and procedures can differ from other '
        'provinces. Confirm the current office, form and requirements '
        'locally in Sindh before you act.',
    noteUr:
        'آپ نے سندھ منتخب کیا ہے۔ پولیس، عدالت، کرایہ، صارف اور مقامی حکومت '
        'کے معاملات سندھ اور ضلعی دفاتر کے ذریعے ہوتے ہیں، اور ان کے فارم اور '
        'طریقہ کار دوسرے صوبوں سے مختلف ہو سکتے ہیں۔ قدم اٹھانے سے پہلے سندھ '
        'میں موجودہ دفتر، فارم اور شرائط کی تصدیق کر لیں۔',
  ),
  Province(
    id: 'khyber-pakhtunkhwa',
    nameEn: 'Khyber Pakhtunkhwa',
    nameUr: 'خیبر پختونخوا',
    noteEn:
        'You selected Khyber Pakhtunkhwa. Police, courts, rent, consumer '
        'and local government matters are handled through provincial and '
        'district level offices, and their forms and procedures can differ '
        'from other provinces. Confirm the current office, form and '
        'requirements locally before you act.',
    noteUr:
        'آپ نے خیبر پختونخوا منتخب کیا ہے۔ پولیس، عدالت، کرایہ، صارف اور '
        'مقامی حکومت کے معاملات صوبائی اور ضلعی دفاتر کے ذریعے ہوتے ہیں، اور '
        'ان کے فارم اور طریقہ کار دوسرے صوبوں سے مختلف ہو سکتے ہیں۔ قدم '
        'اٹھانے سے پہلے مقامی طور پر موجودہ دفتر، فارم اور شرائط کی تصدیق کر '
        'لیں۔',
  ),
  Province(
    id: 'balochistan',
    nameEn: 'Balochistan',
    nameUr: 'بلوچستان',
    noteEn:
        'You selected Balochistan. Police, courts, rent, consumer and '
        'local government matters are handled through Balochistan and '
        'district level offices, and their forms and procedures can differ '
        'from other provinces. Confirm the current office, form and '
        'requirements locally in Balochistan before you act.',
    noteUr:
        'آپ نے بلوچستان منتخب کیا ہے۔ پولیس، عدالت، کرایہ، صارف اور مقامی '
        'حکومت کے معاملات بلوچستان اور ضلعی دفاتر کے ذریعے ہوتے ہیں، اور ان '
        'کے فارم اور طریقہ کار دوسرے صوبوں سے مختلف ہو سکتے ہیں۔ قدم اٹھانے '
        'سے پہلے بلوچستان میں موجودہ دفتر، فارم اور شرائط کی تصدیق کر لیں۔',
  ),
  Province(
    id: 'gilgit-baltistan',
    nameEn: 'Gilgit-Baltistan',
    nameUr: 'گلگت بلتستان',
    noteEn:
        'You selected Gilgit-Baltistan. It has its own local government '
        'and court arrangements, so offices, forms and procedures can '
        'differ from the four provinces. Confirm the current office, form '
        'and requirements locally in Gilgit-Baltistan before you act.',
    noteUr:
        'آپ نے گلگت بلتستان منتخب کیا ہے۔ اس کا اپنا مقامی حکومتی اور عدالتی '
        'نظام ہے، اس لیے دفاتر، فارم اور طریقہ کار چاروں صوبوں سے مختلف ہو '
        'سکتے ہیں۔ قدم اٹھانے سے پہلے گلگت بلتستان میں موجودہ دفتر، فارم اور '
        'شرائط کی تصدیق کر لیں۔',
  ),
  Province(
    id: 'azad-jammu-kashmir',
    nameEn: 'Azad Jammu and Kashmir',
    nameUr: 'آزاد جموں و کشمیر',
    noteEn:
        'You selected Azad Jammu and Kashmir. It has its own government '
        'and court arrangements, so offices, forms and procedures can '
        'differ from the four provinces. Confirm the current office, form '
        'and requirements locally before you act.',
    noteUr:
        'آپ نے آزاد جموں و کشمیر منتخب کیا ہے۔ اس کی اپنی حکومت اور عدالتی '
        'نظام ہے، اس لیے دفاتر، فارم اور طریقہ کار چاروں صوبوں سے مختلف ہو '
        'سکتے ہیں۔ قدم اٹھانے سے پہلے مقامی طور پر موجودہ دفتر، فارم اور '
        'شرائط کی تصدیق کر لیں۔',
  ),
  Province(
    id: 'islamabad',
    nameEn: 'Islamabad Capital Territory',
    nameUr: 'اسلام آباد',
    noteEn:
        'You selected Islamabad Capital Territory. Capital territory '
        'offices and courts handle these matters there, and their forms '
        'and procedures can differ from the provinces. Confirm the '
        'current office, form and requirements in Islamabad before you '
        'act.',
    noteUr:
        'آپ نے اسلام آباد منتخب کیا ہے۔ وہاں یہ معاملات وفاقی دارالحکومت کے '
        'دفاتر اور عدالتوں کے ذریعے ہوتے ہیں، اور ان کے فارم اور طریقہ کار '
        'صوبوں سے مختلف ہو سکتے ہیں۔ قدم اٹھانے سے پہلے اسلام آباد میں '
        'موجودہ دفتر، فارم اور شرائط کی تصدیق کر لیں۔',
  ),
];

/// Returns the province for [id], or null when nothing valid is selected.
Province? provinceById(String? id) {
  if (id == null) return null;
  for (final province in kProvinces) {
    if (province.id == id) return province;
  }
  return null;
}
