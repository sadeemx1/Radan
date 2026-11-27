

int ageToYearBuilt(String ageText) {
  final currentYear = DateTime.now().year;

  if (ageText == 'جديد') {
    return currentYear;
  } else if (ageText == 'سنة') {
    return currentYear - 1;
  } else if (ageText == 'سنتان') {
    return currentYear - 2;
  } else {
    final age = int.tryParse(ageText.split(' ').first) ?? 0;
    return currentYear - age;
  }
}
