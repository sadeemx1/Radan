import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/components/navigationbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'dart:async';
import 'favorites_page_copy_widget.dart' show FavoritesPageCopyWidget;
import 'package:flutter/material.dart';

class FavoritesPageCopyModel extends FlutterFlowModel<FavoritesPageCopyWidget> {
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

  Completer<List<FavoriteRow>>? requestCompleter;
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

  /// Additional helper methods.
  Future waitForRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
