/// Minimal bilingual dictionary, Arabic first.
class S {
  final bool ar;
  const S(this.ar);

  String get appName => ar ? 'بونزكان' : 'BoneScan';
  String get appLatin => 'BoneScan AI';
  String get tagline => ar ? 'كشف الكسور من أشعة العظام' : 'Fracture detection from X-rays';

  String get home => ar ? 'الرئيسية' : 'Home';
  String get history => ar ? 'السجل' : 'History';
  String get about => ar ? 'عن التطبيق' : 'About';

  String get heroTitle => ar ? 'افحص أشعة العظام' : 'Analyze an X-ray';
  String get heroBody => ar
      ? 'ارفع صورة الأشعة، والتطبيق يحدد نوع الكسر ونسبة الثقة وخطة العلاج.'
      : 'Upload an X-ray and get the fracture type, confidence and treatment plan.';
  String get startScan => ar ? 'ابدأ الفحص' : 'Start scan';
  String get pickImage => ar ? 'اختر صورة الأشعة' : 'Choose an X-ray image';
  String get changeImage => ar ? 'تغيير الصورة' : 'Change image';
  String get analyze => ar ? 'تحليل الصورة' : 'Analyze image';
  String get analyzing => ar ? 'جارٍ التحليل…' : 'Analyzing…';
  String get noImage => ar ? 'مفيش صورة لسه' : 'No image yet';
  String get result => ar ? 'النتيجة' : 'Result';
  String get confidence => ar ? 'نسبة الثقة' : 'Confidence';
  String get topClasses => ar ? 'احتمالات أخرى' : 'Other probabilities';
  String get treatment => ar ? 'خطة العلاج' : 'Treatment plan';
  String get surgery => ar ? 'هل يحتاج جراحة؟' : 'Surgery';
  String get recovery => ar ? 'مدة التعافي' : 'Recovery time';
  String get saveResult => ar ? 'حفظ في السجل' : 'Save to history';
  String get saved => ar ? 'اتحفظ في السجل' : 'Saved to history';
  String get disclaimer => ar
      ? 'النتيجة دي مساعدة أولية بالذكاء الاصطناعي، ومش بديل عن تشخيص دكتور متخصص.'
      : 'This is an AI-assisted preliminary result, not a substitute for a doctor.';
  String get emptyHistory => ar ? 'لسه مفيش فحوصات محفوظة' : 'No saved scans yet';
  String get emptyHistoryBody => ar
      ? 'أول ما تعمل فحص وتحفظه هيظهر هنا.'
      : 'Your saved scans will appear here.';
  String get deleteAll => ar ? 'مسح الكل' : 'Clear all';
  String get scans => ar ? 'فحص' : 'scans';
  String get recent => ar ? 'آخر الفحوصات' : 'Recent scans';
  String get aboutBody => ar
      ? 'بونزكان تطبيق بيستخدم موديل ذكاء اصطناعي مدرَّب على صور أشعة العظام لتصنيف ٦ أنواع من الكسور.'
      : 'BoneScan uses an AI model trained on bone X-rays to classify six fracture types.';
  String get techStack => ar ? 'البناء والتقنية' : 'Built with';
  String get privacy => ar
      ? 'الصور بتتحلل جوّه جهازك، ومفيش صور بتترفع لأي سيرفر.'
      : 'Images are analyzed on your device. No image leaves your machine.';
  String get modelInfo => ar ? 'الموديل' : 'Model';
  String get language => ar ? 'English' : 'العربية';
  String get error => ar ? 'حصل خطأ' : 'Something went wrong';
  String get retry => ar ? 'جرّب تاني' : 'Try again';
  String get offlineNote => ar
      ? 'التحليل بيشتغل في المتصفح مباشرة — من غير سيرفر.'
      : 'Analysis runs directly in the browser, with no server.';
  String get viewResult => ar ? 'عرض النتيجة' : 'View result';
  String get delete => ar ? 'حذف' : 'Delete';
}
