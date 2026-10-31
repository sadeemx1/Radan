
import '/backend/supabase/supabase.dart';

List<PropertyRow> sortProperties(
  List<PropertyRow> properties,
  String? sortType,
) {
  List<PropertyRow> list = List.from(properties);
  if (sortType == null || sortType.isEmpty) return list;

  String clean(String text) {
    return text
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ً', '')
        .trim();
  }

  String target = clean(sortType);

  if (target.contains('الاعلى سعر')) {
    list.sort((a, b) => (b.price ?? 0.0).compareTo(a.price ?? 0.0));
  } else if (target.contains('الاقل سعر')) {
    list.sort((a, b) => (a.price ?? 0.0).compareTo(b.price ?? 0.0));
  } else if (target.contains('عائد')) {
    list.sort((a, b) => (b.roi ?? 0.0).compareTo(a.roi ?? 0.0));
  } else if (target.contains('احدث') || target.contains('جديد')) {
    list.sort((a, b) => (b.propertyID ?? 0).compareTo(a.propertyID ?? 0));
  }

  return list;
}
