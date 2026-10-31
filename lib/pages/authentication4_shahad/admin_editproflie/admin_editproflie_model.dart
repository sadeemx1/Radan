import '/components/editprofileadmin_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'admin_editproflie_widget.dart' show AdminEditproflieWidget;
import 'package:flutter/material.dart';

class AdminEditproflieModel extends FlutterFlowModel<AdminEditproflieWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for editprofileadmin component.
  late EditprofileadminModel editprofileadminModel;

  @override
  void initState(BuildContext context) {
    editprofileadminModel = createModel(context, () => EditprofileadminModel());
  }

  @override
  void dispose() {
    editprofileadminModel.dispose();
  }
}
