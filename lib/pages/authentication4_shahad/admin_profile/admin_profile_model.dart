import '/components/adminnavigationbar_widget.dart';
import '/components/profileadmin_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'admin_profile_widget.dart' show AdminProfileWidget;
import 'package:flutter/material.dart';

class AdminProfileModel extends FlutterFlowModel<AdminProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for profileadmin component.
  late ProfileadminModel profileadminModel;
  // Model for adminnavigationbar component.
  late AdminnavigationbarModel adminnavigationbarModel;

  @override
  void initState(BuildContext context) {
    profileadminModel = createModel(context, () => ProfileadminModel());
    adminnavigationbarModel =
        createModel(context, () => AdminnavigationbarModel());
  }

  @override
  void dispose() {
    profileadminModel.dispose();
    adminnavigationbarModel.dispose();
  }
}
