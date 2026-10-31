

String? getUserPreferencesText(
  String? propertyType,
  String? propertyAge,
  String? priceRange,
  String? city,
  String? district,
  String? priority,
) {
  String v(String? s) =>
      (s == null || s.trim().isEmpty) ? 'not specified' : s.trim();

  return '''
City: ${v(city)}
District:${v(district)}
Property type: ${v(propertyType)}
Property age: ${v(propertyAge)}
Budget: ${v(priceRange)}
Investment priority: ${v(priority)}

''';
}
