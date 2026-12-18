/// A single plain-language legal-information guide.
///
/// Every user-facing field exists in both English and Urdu. Keywords cover
/// English, Roman Urdu and Urdu script so the question matcher can find the
/// guide however the user types.
class Guide {
  const Guide({
    required this.id,
    required this.categoryEn,
    required this.categoryUr,
    required this.titleEn,
    required this.titleUr,
    required this.summaryEn,
    required this.summaryUr,
    required this.stepsEn,
    required this.stepsUr,
    required this.documentsEn,
    required this.documentsUr,
    required this.cautionEn,
    required this.cautionUr,
    required this.keywords,
  });

  final String id;
  final String categoryEn;
  final String categoryUr;
  final String titleEn;
  final String titleUr;
  final String summaryEn;
  final String summaryUr;

  /// Practical, general steps — what to write down and where people
  /// generally go. Never a promised outcome or a specific procedure.
  final List<String> stepsEn;
  final List<String> stepsUr;

  /// Documents and evidence worth keeping safe.
  final List<String> documentsEn;
  final List<String> documentsUr;

  /// Honest caution shown with every guide.
  final String cautionEn;
  final String cautionUr;

  /// Lowercase match terms: English, Roman Urdu and Urdu script.
  final List<String> keywords;

  String title(bool urdu) => urdu ? titleUr : titleEn;
  String category(bool urdu) => urdu ? categoryUr : categoryEn;
  String summary(bool urdu) => urdu ? summaryUr : summaryEn;
  List<String> steps(bool urdu) => urdu ? stepsUr : stepsEn;
  List<String> documents(bool urdu) => urdu ? documentsUr : documentsEn;
  String caution(bool urdu) => urdu ? cautionUr : cautionEn;
}
