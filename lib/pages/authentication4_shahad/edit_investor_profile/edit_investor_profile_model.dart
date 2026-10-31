import '/components/editprofileinv_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'edit_investor_profile_widget.dart' show EditInvestorProfileWidget;
import 'package:flutter/material.dart';

class EditInvestorProfileModel
    extends FlutterFlowModel<EditInvestorProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for editprofileinv component.
  late EditprofileinvModel editprofileinvModel;

  @override
  void initState(BuildContext context) {
    editprofileinvModel = createModel(context, () => EditprofileinvModel());
  }

  @override
  void dispose() {
    editprofileinvModel.dispose();
  }
}
