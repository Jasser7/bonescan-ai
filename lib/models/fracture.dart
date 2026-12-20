/// Fracture classes the model predicts, with bilingual labels and advice.
class FractureClass {
  final String en;
  final String ar;
  final String treatmentAr;
  final String treatmentEn;
  final String surgeryAr;
  final String surgeryEn;
  final String recoveryAr;
  final String recoveryEn;

  const FractureClass({
    required this.en,
    required this.ar,
    required this.treatmentAr,
    required this.treatmentEn,
    required this.surgeryAr,
    required this.surgeryEn,
    required this.recoveryAr,
    required this.recoveryEn,
  });

  String label(bool ar) => ar ? this.ar : en;
  String treatment(bool ar) => ar ? treatmentAr : treatmentEn;
  String surgery(bool ar) => ar ? surgeryAr : surgeryEn;
  String recovery(bool ar) => ar ? recoveryAr : recoveryEn;
}

/// Order matches the model's output index (trained class order).
const List<FractureClass> kFractures = [
  FractureClass(
    en: 'Avulsion fracture',
    ar: 'كسر قلعي',
    treatmentAr: 'راحة وثلج ورفع العضو المصاب، مع تثبيت لو الحالة محتاجة.',
    treatmentEn: 'Rest, ice and elevation. Immobilization if needed.',
    surgeryAr: 'نادرًا ما يحتاج جراحة إلا لو فيه تمزق أربطة شديد.',
    surgeryEn: 'Rarely required unless a ligament is badly torn.',
    recoveryAr: '٤ – ٨ أسابيع',
    recoveryEn: '4 - 8 weeks',
  ),
  FractureClass(
    en: 'Comminuted fracture',
    ar: 'كسر مفتّت',
    treatmentAr: 'لازم تقييم عظام فورًا، وغالبًا تثبيت داخلي أو خارجي.',
    treatmentEn: 'Needs orthopedic assessment and usually internal or external fixation.',
    surgeryAr: 'غالبًا نعم — ألواح ومسامير (ORIF).',
    surgeryEn: 'Usually yes - plates and screws (ORIF).',
    recoveryAr: '٣ – ٦ شهور',
    recoveryEn: '3 - 6 months',
  ),
  FractureClass(
    en: 'Hairline fracture',
    ar: 'شرخ شعري',
    treatmentAr: 'جبيرة أو حذاء طبي مع تقليل التحميل على العضو.',
    treatmentEn: 'Protective splint or boot with restricted weight bearing.',
    surgeryAr: 'لا',
    surgeryEn: 'No',
    recoveryAr: '٦ – ٨ أسابيع',
    recoveryEn: '6 - 8 weeks',
  ),
  FractureClass(
    en: 'Impacted fracture',
    ar: 'كسر منغرس',
    treatmentAr: 'تثبيت بالجبس.',
    treatmentEn: 'Immobilization with a cast.',
    surgeryAr: 'بيتوقف على مقدار إزاحة العظم.',
    surgeryEn: 'Depends on how displaced the bone is.',
    recoveryAr: '٨ – ١٢ أسبوع',
    recoveryEn: '8 - 12 weeks',
  ),
  FractureClass(
    en: 'Oblique fracture',
    ar: 'كسر مائل',
    treatmentAr: 'رد العظم وتثبيت بالجبس.',
    treatmentEn: 'Reduction and casting.',
    surgeryAr: 'ممكن يحتاج جراحة لو الكسر غير مستقر.',
    surgeryEn: 'Possibly required if the fracture is unstable.',
    recoveryAr: '٨ – ١٠ أسابيع',
    recoveryEn: '8 - 10 weeks',
  ),
  FractureClass(
    en: 'Spiral fracture',
    ar: 'كسر حلزوني',
    treatmentAr: 'تثبيت وراحة تامة.',
    treatmentEn: 'Immobilization and strict rest.',
    surgeryAr: 'غالبًا بيحتاج جراحة لضبط محاذاة العظم.',
    surgeryEn: 'Often required to align the bone correctly.',
    recoveryAr: '٣ – ٤ شهور',
    recoveryEn: '3 - 4 months',
  ),
];
