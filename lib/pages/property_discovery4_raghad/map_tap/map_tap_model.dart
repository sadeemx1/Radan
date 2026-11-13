import '/components/navigationbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'map_tap_widget.dart' show MapTapWidget;
import 'package:flutter/material.dart';

class MapTapModel extends FlutterFlowModel<MapTapWidget> {
  ///  Local state fields for this page.

  String? selectedCategory = '';

  String txtFieldValue = '';

  bool showNavbar = true;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for navigationbar component.
  late NavigationbarModel navigationbarModel;

  @override
  void initState(BuildContext context) {
    navigationbarModel = createModel(context, () => NavigationbarModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    navigationbarModel.dispose();
  }
}
