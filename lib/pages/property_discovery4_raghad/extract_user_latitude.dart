
import '/flutter_flow/lat_lng.dart';
import '/backend/supabase/supabase.dart';

double? extractUserLatitude(LatLng? userLocation) {
  return userLocation?.latitude ?? 24.824;
}
