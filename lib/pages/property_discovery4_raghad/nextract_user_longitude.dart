
import '/flutter_flow/lat_lng.dart';
import '/backend/supabase/supabase.dart';

double? nextractUserLongitude(LatLng? userLocation) {
  return userLocation?.longitude ?? 46.685;
}
