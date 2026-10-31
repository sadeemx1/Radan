import '/components/navigationbar_widget.dart';
import '/components/profile_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'investor_profile_widget.dart' show InvestorProfileWidget;
import 'package:flutter/material.dart';

class InvestorProfileModel extends FlutterFlowModel<InvestorProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for profile component.
  late ProfileModel profileModel;
  // Model for navigationbar component.
  late NavigationbarModel navigationbarModel;

  @override
  void initState(BuildContext context) {
    profileModel = createModel(context, () => ProfileModel());
    navigationbarModel = createModel(context, () => NavigationbarModel());
  }

  @override
  void dispose() {
    profileModel.dispose();
    navigationbarModel.dispose();
  }
}
