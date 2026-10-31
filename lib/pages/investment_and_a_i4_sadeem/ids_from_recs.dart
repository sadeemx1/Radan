import 'dart:convert';


List<int> idsFromRecs(String? json) {
  if (json == null || json.isEmpty) return [];
  try {
    return (jsonDecode(json) as List)
        .map((e) => int.parse(e['id'].toString()))
        .toList();
  } catch (e) {
    return [];
  }
}
