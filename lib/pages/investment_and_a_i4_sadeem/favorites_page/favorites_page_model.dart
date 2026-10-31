import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/components/navigationbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'favorites_page_widget.dart' show FavoritesPageWidget;
import 'package:flutter/material.dart';

class FavoritesPageModel extends FlutterFlowModel<FavoritesPageWidget> {
  ///  Local state fields for this page.

  bool isCompareMode = false;

  List<int> selectedForCompare = [];
  void addToSelectedForCompare(int item) => selectedForCompare.add(item);
  void removeFromSelectedForCompare(int item) =>
      selectedForCompare.remove(item);
  void removeAtIndexFromSelectedForCompare(int index) =>
      selectedForCompare.removeAt(index);
  void insertAtIndexInSelectedForCompare(int index, int item) =>
      selectedForCompare.insert(index, item);
  void updateSelectedForCompareAtIndex(int index, Function(int) updateFn) =>
      selectedForCompare[index] = updateFn(selectedForCompare[index]);

  List<int> selectedPropertyIds = [];
  void addToSelectedPropertyIds(int item) => selectedPropertyIds.add(item);
  void removeFromSelectedPropertyIds(int item) =>
      selectedPropertyIds.remove(item);
  void removeAtIndexFromSelectedPropertyIds(int index) =>
      selectedPropertyIds.removeAt(index);
  void insertAtIndexInSelectedPropertyIds(int index, int item) =>
      selectedPropertyIds.insert(index, item);
  void updateSelectedPropertyIdsAtIndex(int index, Function(int) updateFn) =>
      selectedPropertyIds[index] = updateFn(selectedPropertyIds[index]);

  ///  State fields for stateful widgets in this page.

  // State field(s) for Checkbox widget.
  Map<FavoriteContainsPropertyRow, bool> checkboxValueMap = {};
  List<FavoriteContainsPropertyRow> get checkboxCheckedItems =>
      checkboxValueMap.entries.where((e) => e.value).map((e) => e.key).toList();

  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<PropertyRow>? propertyOneResult;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<PropertyServicesViewRow>? servicesOneResult;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<PropertyRow>? propertyTwoResult;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<PropertyServicesViewRow>? servicesTwoResult;
  // Stores action output result for [Backend Call - API (GeminiCompareProperties)] action in Button widget.
  ApiCallResponse? aiComparisonResponse;
  // Model for navigationbar component.
  late NavigationbarModel navigationbarModel;

  @override
  void initState(BuildContext context) {
    navigationbarModel = createModel(context, () => NavigationbarModel());
  }

  @override
  void dispose() {
    navigationbarModel.dispose();
  }
}
