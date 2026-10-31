import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'property_details_recommendtion_widget.dart'
    show PropertyDetailsRecommendtionWidget;
import 'package:flutter/material.dart';

class PropertyDetailsRecommendtionModel
    extends FlutterFlowModel<PropertyDetailsRecommendtionWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in PropertyDetailsRecommendtion widget.
  List<FavoriteRow>? favRows;
  // Stores action output result for [Backend Call - Insert Row] action in PropertyDetailsRecommendtion widget.
  FavoriteRow? newFav;
  // Stores action output result for [Backend Call - Query Rows] action in PropertyDetailsRecommendtion widget.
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
