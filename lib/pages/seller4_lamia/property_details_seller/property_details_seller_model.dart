import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'property_details_seller_widget.dart' show PropertyDetailsSellerWidget;
import 'package:flutter/material.dart';

class PropertyDetailsSellerModel
    extends FlutterFlowModel<PropertyDetailsSellerWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in PropertyDetailsSeller widget.
  List<FavoriteRow>? favRows;
  // Stores action output result for [Backend Call - Insert Row] action in PropertyDetailsSeller widget.
  FavoriteRow? newFav;
  // Stores action output result for [Backend Call - Query Rows] action in PropertyDetailsSeller widget.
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
