import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'edit_property_deails_widget.dart' show EditPropertyDeailsWidget;
import 'package:flutter/material.dart';

class EditPropertyDeailsModel
    extends FlutterFlowModel<EditPropertyDeailsWidget> {
  ///  Local state fields for this page.

  int editRoomCount = 0;

  int editBathroomCount = 0;

  int editLivingroomCount = 0;

  List<String> newPropertyImages = [];
  void addToNewPropertyImages(String item) => newPropertyImages.add(item);
  void removeFromNewPropertyImages(String item) =>
      newPropertyImages.remove(item);
  void removeAtIndexFromNewPropertyImages(int index) =>
      newPropertyImages.removeAt(index);
  void insertAtIndexInNewPropertyImages(int index, String item) =>
      newPropertyImages.insert(index, item);
  void updateNewPropertyImagesAtIndex(int index, Function(String) updateFn) =>
      newPropertyImages[index] = updateFn(newPropertyImages[index]);

  List<String> deletedImageIds = [];
  void addToDeletedImageIds(String item) => deletedImageIds.add(item);
  void removeFromDeletedImageIds(String item) => deletedImageIds.remove(item);
  void removeAtIndexFromDeletedImageIds(int index) =>
      deletedImageIds.removeAt(index);
  void insertAtIndexInDeletedImageIds(int index, String item) =>
      deletedImageIds.insert(index, item);
  void updateDeletedImageIdsAtIndex(int index, Function(String) updateFn) =>
      deletedImageIds[index] = updateFn(deletedImageIds[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in EditPropertyDeails widget.
  List<PropertyRow>? propertyResult;
  // State field(s) for RadioButton widget.
  FormFieldController<String>? radioButtonValueController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode5;
  TextEditingController? textController5;
  String? Function(BuildContext, String?)? textController5Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode6;
  TextEditingController? textController6;
  String? Function(BuildContext, String?)? textController6Validator;
  bool isDataUploading_uploadDataR3j = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadDataR3j = [];

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode7;
  TextEditingController? textController7;
  String? Function(BuildContext, String?)? textController7Validator;
  // Stores action output result for [Custom Action - checkImages] action in Button widget.
  String? checkedImageURL;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    textFieldFocusNode3?.dispose();
    textController3?.dispose();

    textFieldFocusNode4?.dispose();
    textController4?.dispose();

    textFieldFocusNode5?.dispose();
    textController5?.dispose();

    textFieldFocusNode6?.dispose();
    textController6?.dispose();

    textFieldFocusNode7?.dispose();
    textController7?.dispose();
  }

  /// Additional helper methods.
  String? get radioButtonValue => radioButtonValueController?.value;
}
