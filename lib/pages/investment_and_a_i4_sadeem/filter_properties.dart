import 'dart:math' as math;

import '/backend/supabase/supabase.dart';

List<PropertyRow> filterProperties(
  List<PropertyRow> properties,
  String? type,
  String? city,
  String? age,
  String? budget,
  String? priority,
  String? district,
) {
  final year = DateTime.now().year;

  // Convert the selected budget label into a numeric price range
  double minP = 0, maxP = double.infinity;
  final b = budget ?? '';
  if (b.contains('أقل')) {
    maxP = 499999;
  } else if (b.contains('أكثر')) {
    minP = 1000001;
  } else if (b.isNotEmpty) {
    minP = 500000;
    maxP = 1000000;
  }

  // Convert the selected age label into an age range in years
  int minAge = 0, maxAge = 1000;
  final a = age ?? '';

  if (a.contains('جديد')) {
    minAge = 0;
    maxAge = 0;
  } else if (a.contains('أكبر')) {
    minAge = 16;
  } else if (a.contains('6')) {
    minAge = 6;
    maxAge = 15;
  } else if (a.isNotEmpty) {
    minAge = 1;
    maxAge = 5;
  }

  // Keep only the properties that match ALL conditions
  final result = properties.where((p) {
    final price = ((p.price as num?) ?? 0).toDouble();
    final built = ((p.yearBuilt as num?) ?? year).toInt();
    final propertyAge = math.max(0, year - built);

    // Check whether the property matches the selected type, city and district.
    final okDistrict = (district == null || district.isEmpty) ||
        (p.address ?? '').contains(district);
    final okType = (type == null || type.isEmpty) || p.type == type;
    final okCity =
        (city == null || city.isEmpty) || (p.address ?? '').contains(city);
    final okBudget = price >= minP && price <= maxP;
    final okAge = propertyAge >= minAge && propertyAge <= maxAge;

    return okType && okCity && okBudget && okAge && okDistrict;
  }).toList();

  // Sort according to the investor's chosen priority, then keep the top 15
  result.sort((x, y) {
    final p = priority ?? '';

    if (p.contains('سعر')) {
      // cheapest first
      final px = ((x.price as num?) ?? 0).toDouble();
      final py = ((y.price as num?) ?? 0).toDouble();
      return px.compareTo(py);
    }

    if (p.contains('مساحة')) {
      // largest area first
      final ax = ((x.area as num?) ?? 0).toDouble();
      final ay = ((y.area as num?) ?? 0).toDouble();
      return ay.compareTo(ax);
    }

    // Default highest ROI first
    final rx = ((x.roi as num?) ?? 0).toDouble();
    final ry = ((y.roi as num?) ?? 0).toDouble();
    return ry.compareTo(rx);
  });

  return result.take(15).toList();
}
