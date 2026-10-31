import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'new_password_widget.dart' show NewPasswordWidget;
import 'package:flutter/material.dart';

class NewPasswordModel extends FlutterFlowModel<NewPasswordWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextField widget.
  late FocusNode textFieldPasswordVisibilityFocusNode1;
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  late bool passwordVisibility1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'يرجى إدخال كلمة المرور';
    }

    if (val.length < 8) {
      return 'يجب ان تتكون كلمة المرور من 8 خانات على الاقل';
    }
    if (val.length > 20) {
      return 'يجب ألا تتجاوز كلمة المرور 20 خانة';
    }
    if (!RegExp(
            '^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[#@\$!%*?&_-])[A-Za-z\\d#@\$!%*?&_-]{8,}\$')
        .hasMatch(val)) {
      return 'يجب أن تحتوي كلمة المرور على 8 خانات على الاقل, وحرف كبير, وحرف صغير , وارقام, ورمز خاص';
    }
    return null;
  }

  // State field(s) for TextField widget.
  late FocusNode textFieldPasswordVisibilityFocusNode2;
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  late bool passwordVisibility2;
  String? Function(BuildContext, String?)? textController2Validator;
  String? _textController2Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'يرجى إدخال كلمة المرور';
    }

    if (val.length < 8) {
      return 'يجب ان تتكون كلمة المرور من 8 خانات على الاقل';
    }
    if (val.length > 20) {
      return 'يجب ألا تتجاوز كلمة المرور 20 خانة';
    }

    return null;
  }

  // Stores action output result for [Custom Action - updatePassword] action in Button widget.
  bool? updatepassResult;

  @override
  void initState(BuildContext context) {
    textFieldPasswordVisibilityFocusNode1 = FocusNode();
    passwordVisibility1 = false;
    textController1Validator = _textController1Validator;
    textFieldPasswordVisibilityFocusNode2 = FocusNode();
    passwordVisibility2 = false;
    textController2Validator = _textController2Validator;
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();
    textFieldPasswordVisibilityFocusNode1.dispose();
    textFieldFocusNode2?.dispose();
    textController2?.dispose();
    textFieldPasswordVisibilityFocusNode2.dispose();
  }
}
