

String arabicTimeFormat(DateTime dateTime) {
  final difference = DateTime.now().difference(dateTime);

  if (difference.inSeconds < 60) {
    return 'منذ لحظات';
  }

  if (difference.inMinutes < 60) {
    final minutes = difference.inMinutes;

    if (minutes == 1) return 'منذ دقيقة';
    if (minutes == 2) return 'منذ دقيقتين';
    if (minutes >= 3 && minutes <= 10) {
      return 'منذ $minutes دقائق';
    }

    return 'منذ $minutes دقيقة';
  }

  if (difference.inHours < 24) {
    final hours = difference.inHours;

    if (hours == 1) return 'منذ ساعة';
    if (hours == 2) return 'منذ ساعتين';
    if (hours >= 3 && hours <= 10) {
      return 'منذ $hours ساعات';
    }

    return 'منذ $hours ساعة';
  }

  final days = difference.inDays;

  if (days == 1) return 'منذ يوم';
  if (days == 2) return 'منذ يومين';
  if (days >= 3 && days <= 10) {
    return 'منذ $days أيام';
  }

  return 'منذ $days يومًا';
}
