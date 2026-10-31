import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'filters_map_widget.dart' show FiltersMapWidget;
import 'package:flutter/material.dart';

class FiltersMapModel extends FlutterFlowModel<FiltersMapWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for PriceMax widget.
  FocusNode? priceMaxFocusNode;
  TextEditingController? priceMaxTextController;
  String? Function(BuildContext, String?)? priceMaxTextControllerValidator;
  // State field(s) for PriceMin widget.
  FocusNode? priceMinFocusNode;
  TextEditingController? priceMinTextController;
  String? Function(BuildContext, String?)? priceMinTextControllerValidator;
  // State field(s) for roiMax widget.
  FocusNode? roiMaxFocusNode;
  TextEditingController? roiMaxTextController;
  String? Function(BuildContext, String?)? roiMaxTextControllerValidator;
  // State field(s) for roiMin widget.
  FocusNode? roiMinFocusNode;
  TextEditingController? roiMinTextController;
  String? Function(BuildContext, String?)? roiMinTextControllerValidator;
  // State field(s) for districtDropDown widget.
  String? districtDropDownValue;
  FormFieldController<String>? districtDropDownValueController;
  // State field(s) for cityDropDown widget.
  String? cityDropDownValue;
  FormFieldController<String>? cityDropDownValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    priceMaxFocusNode?.dispose();
    priceMaxTextController?.dispose();

    priceMinFocusNode?.dispose();
    priceMinTextController?.dispose();

    roiMaxFocusNode?.dispose();
    roiMaxTextController?.dispose();

    roiMinFocusNode?.dispose();
    roiMinTextController?.dispose();
  }
}
