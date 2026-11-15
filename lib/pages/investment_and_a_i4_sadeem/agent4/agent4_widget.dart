import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/investment_and_a_i4_sadeem/button_component/button_component_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'agent4_model.dart';
export 'agent4_model.dart';

class Agent4Widget extends StatefulWidget {
  const Agent4Widget({super.key});

  static String routeName = 'Agent4';
  static String routePath = '/agent4';

  @override
  State<Agent4Widget> createState() => _Agent4WidgetState();
}

class _Agent4WidgetState extends State<Agent4Widget> {
  late Agent4Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Agent4Model());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).chipBackgroundDefault,
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 30.0, 16.0, 30.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    ' الأولوية الأهم بالنسبة لك؟',
                    textAlign: TextAlign.end,
                    style: FlutterFlowTheme.of(context).titleMedium.override(
                          font: GoogleFonts.interTight(
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontStyle,
                          ),
                          color: Color(0xFF1C1C1E),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .titleMedium
                              .fontStyle,
                        ),
                  ),
                  wrapWithModel(
                    model: _model.buttonComponentModel1,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: ButtonComponentWidget(
                      textToDisplay: 'عائد استثماري مرتفع',
                      currentSelectedText: FFAppState().appSelectedPriority,
                      callBackAction: (textToReturn) async {
                        FFAppState().appSelectedPriority =
                            'عائد استثماري مرتفع';
                        safeSetState(() {});
                      },
                    ),
                  ),
                  wrapWithModel(
                    model: _model.buttonComponentModel2,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: ButtonComponentWidget(
                      textToDisplay: 'سعر مناسب',
                      currentSelectedText: FFAppState().appSelectedPriority,
                      callBackAction: (textToReturn) async {
                        FFAppState().appSelectedPriority = 'سعر مناسب';
                        safeSetState(() {});
                      },
                    ),
                  ),
                  wrapWithModel(
                    model: _model.buttonComponentModel3,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: ButtonComponentWidget(
                      textToDisplay: 'مساحة أكبر',
                      currentSelectedText: FFAppState().appSelectedPriority,
                      callBackAction: (textToReturn) async {
                        FFAppState().appSelectedPriority = 'مساحة أكبر';
                        safeSetState(() {});
                      },
                    ),
                  ),
                  Text(
                    'كم ميزانيتك للأستثمار؟',
                    textAlign: TextAlign.end,
                    style: FlutterFlowTheme.of(context).titleMedium.override(
                          font: GoogleFonts.interTight(
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontStyle,
                          ),
                          color: Color(0xFF1C1C1E),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .titleMedium
                              .fontStyle,
                        ),
                  ),
                  wrapWithModel(
                    model: _model.buttonComponentModel4,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: ButtonComponentWidget(
                      textToDisplay: 'أقل من ٥٠٠ ألف',
                      currentSelectedText: FFAppState().appSelectedBudget,
                      callBackAction: (textToReturn) async {
                        FFAppState().appSelectedBudget = 'أقل من ٥٠٠ ألف';
                        safeSetState(() {});
                      },
                    ),
                  ),
                  wrapWithModel(
                    model: _model.buttonComponentModel5,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: ButtonComponentWidget(
                      textToDisplay: '٥٠٠ ألف إلى ١ مليون',
                      currentSelectedText: FFAppState().appSelectedBudget,
                      callBackAction: (textToReturn) async {
                        FFAppState().appSelectedBudget = '٥٠٠ ألف إلى ١ مليون';
                        safeSetState(() {});
                      },
                    ),
                  ),
                  wrapWithModel(
                    model: _model.buttonComponentModel6,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: ButtonComponentWidget(
                      textToDisplay: 'أكثر من ١ مليون',
                      currentSelectedText: FFAppState().appSelectedBudget,
                      callBackAction: (textToReturn) async {
                        FFAppState().appSelectedBudget = 'أكثر من ١ مليون';
                        safeSetState(() {});
                      },
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 50.0, 0.0, 50.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          width: 146.0,
                          height: 37.0,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            borderRadius: BorderRadius.circular(12.0),
                            border: Border.all(
                              color: Color(0xFF092C51),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              FFButtonWidget(
                                onPressed: () async {
                                  context.safePop();
                                },
                                text: 'الخلف',
                                options: FFButtonOptions(
                                  width: 137.4,
                                  height: 52.0,
                                  padding: EdgeInsets.all(8.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: Color(0x00092C51),
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                        color: Color(0xFF092C51),
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(30.0),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 146.0,
                          height: 37.0,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF092C51),
                                Color(0xFF1D4B6E),
                                Color(0xFF3A6CA1),
                                Color(0xFF092C51)
                              ],
                              stops: [0.24, 0.47, 0.77, 1.0],
                              begin: AlignmentDirectional(0.0, -1.0),
                              end: AlignmentDirectional(0, 1.0),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              FFButtonWidget(
                                onPressed: () async {
                                  if ((FFAppState().appSelectedPriority !=
                                              '') &&
                                      (FFAppState().appSelectedBudget !=
                                              '')) {
                                    context.pushNamed(
                                        AgentLoadingWidget.routeName);
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'يرجى تحديد جميع الخيارات أولاً',
                                          style: TextStyle(
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            fontSize: 16.0,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                        backgroundColor: Color(0xFF092C51),
                                      ),
                                    );
                                  }
                                },
                                text: 'عرض التوصيات',
                                options: FFButtonOptions(
                                  width: 137.4,
                                  height: 52.0,
                                  padding: EdgeInsets.all(8.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      20.0, 0.0, 20.0, 0.0),
                                  color: Color(0x00092C51),
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w500,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .chipBackgroundDefault,
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(30.0),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ]
                    .divide(SizedBox(height: 12.0))
                    .addToStart(SizedBox(height: 24.0))
                    .addToEnd(SizedBox(height: 70.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
