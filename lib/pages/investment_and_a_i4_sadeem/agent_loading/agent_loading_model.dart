import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'agent_loading_widget.dart' show AgentLoadingWidget;
import 'package:flutter/material.dart';

class AgentLoadingModel extends FlutterFlowModel<AgentLoadingWidget> {
  ///  Local state fields for this page.

  List<PropertyRow> filteredProps = [];
  void addToFilteredProps(PropertyRow item) => filteredProps.add(item);
  void removeFromFilteredProps(PropertyRow item) => filteredProps.remove(item);
  void removeAtIndexFromFilteredProps(int index) =>
      filteredProps.removeAt(index);
  void insertAtIndexInFilteredProps(int index, PropertyRow item) =>
      filteredProps.insert(index, item);
  void updateFilteredPropsAtIndex(int index, Function(PropertyRow) updateFn) =>
      filteredProps[index] = updateFn(filteredProps[index]);

  String recsJson = 'Test';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in AgentLoading widget.
  List<PropertyRow>? allProps;
  // Stores action output result for [Backend Call - Query Rows] action in AgentLoading widget.
  List<PropertyServicesViewRow>? nearbyServices;
  // Stores action output result for [Backend Call - API (GeminiRecommendCall)] action in AgentLoading widget.
  ApiCallResponse? apiAgentResult;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
