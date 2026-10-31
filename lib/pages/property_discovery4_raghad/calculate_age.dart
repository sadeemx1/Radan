

String calculateAge(int? yearBuilt) {
  if (yearBuilt == null) return 'غير محدد';

  int age = DateTime.now().year - yearBuilt;

  if (age <= 0) {
    return 'عمر العقار: جديد';
  } else if (age == 1) {
    return 'عمر العقار: سنة واحدة';
  } else if (age == 2) {
    return 'عمر العقار: سنتان';
  } else if (age >= 3 && age <= 10) {
    return 'عمر العقار:  \u200F$age سنوات';
  } else {
    return 'عمر العقار: أكثر من \u200F10 سنوات';
  }
}
