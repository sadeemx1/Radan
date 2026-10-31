import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'editprofileadmin_widget.dart' show EditprofileadminWidget;
import 'package:flutter/material.dart';

class EditprofileadminModel extends FlutterFlowModel<EditprofileadminWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'يرجى إدخال الاسم';
    }

    if (val.length < 5) {
      return 'يجب ان يتكون الاسم من 5 احرف على الاقل';
    }
    if (val.length > 40) {
      return 'يجب ألا يتجاوز الاسم 40 حرفا';
    }

    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  String? _textController2Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'يرجى إدخال البريد الالكتروني';
    }

    if (val.length > 100) {
      return 'يجب ألا يتجاوز البريد الالكتروني 100 حرف';
    }
    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Has to be a valid email address.';
    }
    return null;
  }

  // Stores action output result for [Backend Call - API (UpdateEmail)] action in Button widget.
  ApiCallResponse? updateEmailResult;

  @override
  void initState(BuildContext context) {
    textController1Validator = _textController1Validator;
    textController2Validator = _textController2Validator;
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();
  }
}
