import '/backend/supabase/supabase.dart';
import '/components/adminnavigationbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'admin_dashbourd_widget.dart' show AdminDashbourdWidget;
import 'package:flutter/material.dart';

class AdminDashbourdModel extends FlutterFlowModel<AdminDashbourdWidget> {
  ///  Local state fields for this page.

  String selectedstu = 'Pending';

  ///  State fields for stateful widgets in this page.

  Stream<List<SellerRow>>? adminDashbourdSupabaseStream;
  // Model for adminnavigationbar component.
  late AdminnavigationbarModel adminnavigationbarModel;

  @override
  void initState(BuildContext context) {
    adminnavigationbarModel =
        createModel(context, () => AdminnavigationbarModel());
  }

  @override
  void dispose() {
    adminnavigationbarModel.dispose();
  }
}
