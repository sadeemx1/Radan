import '/backend/api_requests/api_calls.dart';
import '/components/navigationbar_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'chatbot_copy_widget.dart' show ChatbotCopyWidget;
import 'package:flutter/material.dart';

class ChatbotCopyModel extends FlutterFlowModel<ChatbotCopyWidget> {
  ///  Local state fields for this page.

  List<String> chatMessages1 = [
    'اهلًا  أنا مساعدك العقاري 🤖 كيف أقدر أساعدك اليوم؟'
  ];
  void addToChatMessages1(String item) => chatMessages1.add(item);
  void removeFromChatMessages1(String item) => chatMessages1.remove(item);
  void removeAtIndexFromChatMessages1(int index) =>
      chatMessages1.removeAt(index);
  void insertAtIndexInChatMessages1(int index, String item) =>
      chatMessages1.insert(index, item);
  void updateChatMessages1AtIndex(int index, Function(String) updateFn) =>
      chatMessages1[index] = updateFn(chatMessages1[index]);

  List<bool> isBotList1 = [true];
  void addToIsBotList1(bool item) => isBotList1.add(item);
  void removeFromIsBotList1(bool item) => isBotList1.remove(item);
  void removeAtIndexFromIsBotList1(int index) => isBotList1.removeAt(index);
  void insertAtIndexInIsBotList1(int index, bool item) =>
      isBotList1.insert(index, item);
  void updateIsBotList1AtIndex(int index, Function(bool) updateFn) =>
      isBotList1[index] = updateFn(isBotList1[index]);

  bool showNavBar = true;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // State field(s) for ListView widget.
  ScrollController? listViewController;
  // Stores action output result for [Backend Call - API (AskGemini)] action in Container widget.
  ApiCallResponse? apiChatResult;
  // State field(s) for ProTextField widget.
  FocusNode? proTextFieldFocusNode;
  TextEditingController? proTextFieldTextController;
  String? Function(BuildContext, String?)? proTextFieldTextControllerValidator;
  // Model for navigationbar component.
  late NavigationbarModel navigationbarModel;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    listViewController = ScrollController();
    navigationbarModel = createModel(context, () => NavigationbarModel());
  }

  @override
  void dispose() {
    columnController?.dispose();
    listViewController?.dispose();
    proTextFieldFocusNode?.dispose();
    proTextFieldTextController?.dispose();

    navigationbarModel.dispose();
  }
}
