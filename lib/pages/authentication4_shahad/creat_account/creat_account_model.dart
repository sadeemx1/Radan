import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'creat_account_widget.dart' show CreatAccountWidget;
import 'package:flutter/material.dart';

class CreatAccountModel extends FlutterFlowModel<CreatAccountWidget> {
  ///  State fields for stateful widgets in this page.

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
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  String? _emailTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'يرجى إدخال البريد الالكتروني';
    }

    if (val.length > 100) {
      return 'يجب ألا يتجاوز البريد الالكتروني 100 حرف';
    }
    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'يرجى ادخال بريد الكتروني صالح';
    }
    return null;
  }

  // State field(s) for TextField widget.
  late FocusNode textFieldPasswordVisibilityFocusNode3;
  FocusNode? textFieldFocusNode3;
  TextEditingController? passwordTextController;
  late bool passwordVisibility1;
  String? Function(BuildContext, String?)? passwordTextControllerValidator;
  String? _passwordTextControllerValidator(BuildContext context, String? val) {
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
      return 'يرجى تعبيئة 8 خانات, وحرف كبير وصغير وارقام ورمز ';
    }
    return null;
  }

  // State field(s) for TextField widget.
  late FocusNode textFieldPasswordVisibilityFocusNode4;
  FocusNode? textFieldFocusNode4;
  TextEditingController? confirmPasswordTextController;
  late bool passwordVisibility2;
  String? Function(BuildContext, String?)?
      confirmPasswordTextControllerValidator;
  String? _confirmPasswordTextControllerValidator(
      BuildContext context, String? val) {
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

  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode5;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  bool isDataUploading_uploadData5if = false;
  FFUploadedFile uploadedLocalFile_uploadData5if =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Stores action output result for [Backend Call - API (CheckEmailExists)] action in Button widget.
  ApiCallResponse? checkEmailResult;
  bool isDataUploading_uploadDataXxn = false;
  FFUploadedFile uploadedLocalFile_uploadDataXxn =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataXxn = '';

  @override
  void initState(BuildContext context) {
    textController1Validator = _textController1Validator;
    emailTextControllerValidator = _emailTextControllerValidator;
    textFieldPasswordVisibilityFocusNode3 = FocusNode();
    passwordVisibility1 = false;
    passwordTextControllerValidator = _passwordTextControllerValidator;
    textFieldPasswordVisibilityFocusNode4 = FocusNode();
    passwordVisibility2 = false;
    confirmPasswordTextControllerValidator =
        _confirmPasswordTextControllerValidator;
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    emailTextController?.dispose();

    textFieldFocusNode3?.dispose();
    passwordTextController?.dispose();
    textFieldPasswordVisibilityFocusNode3.dispose();
    textFieldFocusNode4?.dispose();
    confirmPasswordTextController?.dispose();
    textFieldPasswordVisibilityFocusNode4.dispose();
    textFieldFocusNode5?.dispose();
    textController3?.dispose();
  }
}
