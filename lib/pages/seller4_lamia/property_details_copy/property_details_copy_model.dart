import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'property_details_copy_widget.dart' show PropertyDetailsCopyWidget;
import 'package:flutter/material.dart';

class PropertyDetailsCopyModel
    extends FlutterFlowModel<PropertyDetailsCopyWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in PropertyDetailsCopy widget.
  List<FavoriteRow>? favRows;
  // Stores action output result for [Backend Call - Insert Row] action in PropertyDetailsCopy widget.
  FavoriteRow? newFav;
  // Stores action output result for [Backend Call - Query Rows] action in PropertyDetailsCopy widget.
  List<FavoriteContainsPropertyRow>? linkRows;
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for GoogleMap widget.
  LatLng? googleMapsCenter;
  final googleMapsController = Completer<GoogleMapController>();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
