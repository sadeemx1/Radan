import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'button_component_model.dart';
export 'button_component_model.dart';

class ButtonComponentWidget extends StatefulWidget {
  const ButtonComponentWidget({
    super.key,
    required this.textToDisplay,
    required this.currentSelectedText,
    required this.callBackAction,
  });

  final String? textToDisplay;
  final String? currentSelectedText;
  final Future Function(String textToReturn)? callBackAction;

  @override
  State<ButtonComponentWidget> createState() => _ButtonComponentWidgetState();
}

class _ButtonComponentWidgetState extends State<ButtonComponentWidget> {
  late ButtonComponentModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ButtonComponentModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FFButtonWidget(
      onPressed: () async {
        await widget.callBackAction?.call(
          widget.textToDisplay!,
        );
      },
      text: widget.textToDisplay!,
      options: FFButtonOptions(
        width: double.infinity,
        height: 40.0,
        padding: EdgeInsets.all(8.0),
        iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
        color: valueOrDefault<Color>(
          widget.textToDisplay == widget.currentSelectedText
              ? Color(0xFF092C51)
              : Color(0xFFFAF9F6),
          Color(0xFFFAF9F6),
        ),
        textStyle: FlutterFlowTheme.of(context).titleSmall.override(
              font: GoogleFonts.poppins(
                fontWeight: FontWeight.w500,
                fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
              ),
              color: valueOrDefault<Color>(
                widget.textToDisplay == widget.currentSelectedText
                    ? Color(0xFFFAF9F6)
                    : Color(0xFF686B6F),
                Color(0xFFFAF9F6),
              ),
              fontSize: 16.0,
              letterSpacing: 0.0,
              fontWeight: FontWeight.w500,
              fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
            ),
        elevation: 0.0,
        borderSide: BorderSide(
          color: widget.currentSelectedText == widget.textToDisplay
              ? Color(0xFF092C51)
              : Color(0xFF686B6F),
          width: 1.0,
        ),
        borderRadius: BorderRadius.circular(30.0),
      ),
    );
  }
}
