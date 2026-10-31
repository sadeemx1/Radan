import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_process_widget.dart' show LoginProcessWidget;
import 'package:flutter/material.dart';

class LoginProcessModel extends FlutterFlowModel<LoginProcessWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in loginProcess widget.
  List<AdminRow>? adminrows;
  // Stores action output result for [Backend Call - Query Rows] action in loginProcess widget.
  List<SellerRow>? sellerrow;
  // Stores action output result for [Backend Call - Query Rows] action in loginProcess widget.
  List<InvestorRow>? investorrow;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
