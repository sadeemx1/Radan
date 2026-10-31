import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/investment_and_a_i4_sadeem/button_component/button_component_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'agent2_model.dart';
export 'agent2_model.dart';

class Agent2Widget extends StatefulWidget {
  const Agent2Widget({super.key});

  static String routeName = 'Agent2';
  static String routePath = '/agent2';

  @override
  State<Agent2Widget> createState() => _Agent2WidgetState();
}

class _Agent2WidgetState extends State<Agent2Widget> {
  late Agent2Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Agent2Model());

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
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            borderWidth: 1.0,
            buttonSize: 60.0,
            fillColor: FlutterFlowTheme.of(context).secondaryBackground,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: Color(0xFF092C51),
              size: 30.0,
            ),
            onPressed: () async {
              FFAppState().appSelectedType = '';
              FFAppState().appSelectedAge = '';
              FFAppState().appSelectedCity = '';
              FFAppState().appSelectedDistrict = '';
              FFAppState().appSelectedPriority = '';
              FFAppState().appSelectedBudget = '';
              safeSetState(() {});

              context.pushNamed(MapTapWidget.routeName);
            },
          ),
          actions: [],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'نوع العقار الذي تفضله؟',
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
                      textToDisplay: 'شقة',
                      currentSelectedText: FFAppState().appSelectedType,
                      callBackAction: (textToReturn) async {
                        FFAppState().appSelectedType = 'شقة';
                        safeSetState(() {});
                      },
                    ),
                  ),
                  wrapWithModel(
                    model: _model.buttonComponentModel2,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: ButtonComponentWidget(
                      textToDisplay: 'فيلا',
                      currentSelectedText: FFAppState().appSelectedType,
                      callBackAction: (textToReturn) async {
                        FFAppState().appSelectedType = 'فيلا';
                        safeSetState(() {});
                      },
                    ),
                  ),
                  wrapWithModel(
                    model: _model.buttonComponentModel3,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: ButtonComponentWidget(
                      textToDisplay: 'ارض',
                      currentSelectedText: FFAppState().appSelectedType,
                      callBackAction: (textToReturn) async {
                        FFAppState().appSelectedType = 'ارض';
                        safeSetState(() {});
                      },
                    ),
                  ),
                  wrapWithModel(
                    model: _model.buttonComponentModel4,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: ButtonComponentWidget(
                      textToDisplay: 'عمارة',
                      currentSelectedText: FFAppState().appSelectedType,
                      callBackAction: (textToReturn) async {
                        FFAppState().appSelectedType = 'عمارة';
                        safeSetState(() {});
                      },
                    ),
                  ),
                  Text(
                    'عمر العقار المناسب للاستثمار؟',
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
                    model: _model.buttonComponentModel5,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: ButtonComponentWidget(
                      textToDisplay: 'جديد',
                      currentSelectedText: FFAppState().appSelectedAge,
                      callBackAction: (textToReturn) async {
                        FFAppState().appSelectedAge = 'جديد';
                        safeSetState(() {});
                      },
                    ),
                  ),
                  wrapWithModel(
                    model: _model.buttonComponentModel6,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: ButtonComponentWidget(
                      textToDisplay: 'من 1 إلى 5 سنوات',
                      currentSelectedText: FFAppState().appSelectedAge,
                      callBackAction: (textToReturn) async {
                        FFAppState().appSelectedAge = 'من 1 إلى 5 سنوات';
                        safeSetState(() {});
                      },
                    ),
                  ),
                  wrapWithModel(
                    model: _model.buttonComponentModel7,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: ButtonComponentWidget(
                      textToDisplay: 'من 6 إلى 15 سنة',
                      currentSelectedText: FFAppState().appSelectedAge,
                      callBackAction: (textToReturn) async {
                        FFAppState().appSelectedAge = 'من 6 إلى 15 سنة';
                        safeSetState(() {});
                      },
                    ),
                  ),
                  wrapWithModel(
                    model: _model.buttonComponentModel8,
                    updateCallback: () => safeSetState(() {}),
                    updateOnChange: true,
                    child: ButtonComponentWidget(
                      textToDisplay: 'أكبر من 15 سنة',
                      currentSelectedText: FFAppState().appSelectedAge,
                      callBackAction: (textToReturn) async {
                        FFAppState().appSelectedAge = 'أكبر من 15 سنة';
                        safeSetState(() {});
                      },
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 50.0, 0.0, 50.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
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
                          child: FFButtonWidget(
                            onPressed: () async {
                              if ((FFAppState().appSelectedType != '') &&
                                  (FFAppState().appSelectedAge != '')) {
                                context.pushNamed(Agent3Widget.routeName);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'يرجى تحديد جميع الخيارات أولاً',
                                      style: TextStyle(
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    duration: Duration(milliseconds: 4000),
                                    backgroundColor: Color(0xFF092C51),
                                  ),
                                );
                              }
                            },
                            text: 'التالي',
                            options: FFButtonOptions(
                              width: 200.0,
                              height: 52.0,
                              padding: EdgeInsets.all(8.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: Colors.transparent,
                              textStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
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
