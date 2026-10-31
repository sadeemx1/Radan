import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'agent3_widget.dart' show Agent3Widget;
import 'package:flutter/material.dart';

class Agent3Model extends FlutterFlowModel<Agent3Widget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for cityDropDown widget.
  String? cityDropDownValue;
  FormFieldController<String>? cityDropDownValueController;
  // State field(s) for districtDropDown widget.
  String? districtDropDownValue;
  FormFieldController<String>? districtDropDownValueController;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<DistinctCitiesViewRow>? foundProperties;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
