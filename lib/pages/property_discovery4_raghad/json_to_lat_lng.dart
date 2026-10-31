import 'dart:convert';

import '/flutter_flow/lat_lng.dart';
import '/backend/supabase/supabase.dart';

LatLng? jsonToLatLng(dynamic locationJson) {
  if (locationJson == null) return null;
  try {
    Map<String, dynamic> data;
    if (locationJson is String) {
      data = jsonDecode(locationJson);
    } else if (locationJson is Map) {
      data = Map<String, dynamic>.from(locationJson);
    } else {
      return null;
    }

    final lat = (data['lat'] as num?)?.toDouble();
    final lng = (data['lng'] as num?)?.toDouble();

    if (lat != null && lng != null) {
      return LatLng(lat, lng);
    }
  } catch (e) {
    print('Error parsing LatLng: $e');
  }
  return null;
}
