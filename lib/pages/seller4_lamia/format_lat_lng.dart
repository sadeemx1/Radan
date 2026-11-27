
import '/flutter_flow/lat_lng.dart';
import '/backend/supabase/supabase.dart';

String? formatLatLng(LatLng? location) {
  if (location == null) {
    return '';
  }
  return '${location.latitude.toStringAsFixed(6)},${location.longitude.toStringAsFixed(6)}';
}
