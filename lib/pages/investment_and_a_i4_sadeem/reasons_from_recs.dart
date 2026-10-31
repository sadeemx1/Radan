import 'dart:convert';


List<String> reasonsFromRecs(String? json) {
  if (json == null || json.isEmpty) return [];
  try {
    return (jsonDecode(json) as List).map((e) {
      final rs = (e['reasons'] as List).map((x) => x.toString()).toList();
      return rs.map((x) => '\u200F✓\u00A0$x\u200F').join('\n\u200F');
    }).toList();
  } catch (e) {
    return [];
  }
}
