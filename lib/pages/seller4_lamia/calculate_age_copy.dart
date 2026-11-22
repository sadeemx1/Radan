

String calculateAgeCopy(int? yearBuilt) {
  if (yearBuilt == null) return '';

  int age = DateTime.now().year - yearBuilt;

  if (age <= 0) {
    return 'جديد';
  } else if (age == 1) {
    return 'سنة';
  } else if (age == 2) {
    return 'سنتين';
  } else if (age <= 50) {
    return '$age سنوات';
  } else {
    return '';
  }
}
