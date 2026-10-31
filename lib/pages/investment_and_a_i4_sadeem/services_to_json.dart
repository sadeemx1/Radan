import 'dart:convert';

import '/backend/supabase/supabase.dart';

String? servicesToJson(List<PropertyServicesViewRow> servicesList) {
  return jsonEncode(
    servicesList
        .map((row) => {
              'name': row.name,
              'type': row.type,
              'distance': row.distance,
            })
        .toList(),
  );
}
