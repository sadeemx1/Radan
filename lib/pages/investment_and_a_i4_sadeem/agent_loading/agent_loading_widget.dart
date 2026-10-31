import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'agent_loading_model.dart';
export 'agent_loading_model.dart';

class AgentLoadingWidget extends StatefulWidget {
  const AgentLoadingWidget({super.key});

  static String routeName = 'AgentLoading';
  static String routePath = '/agentLoading';

  @override
  State<AgentLoadingWidget> createState() => _AgentLoadingWidgetState();
}

class _AgentLoadingWidgetState extends State<AgentLoadingWidget> {
  late AgentLoadingModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AgentLoadingModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.allProps = await PropertyTable().queryRows(
        queryFn: (q) => q
            .eqOrNull(
              'Status',
              'Available',
            )
            .eqOrNull(
              'Type',
              FFAppState().appSelectedType,
            )
            .ilike(
              'address',
              '%${FFAppState().appSelectedCity}%',
            )
            .ilike(
              'address',
              '%${FFAppState().appSelectedDistrict}%',
            ),
      );
      _model.nearbyServices = await PropertyServicesViewTable().queryRows(
        queryFn: (q) => q,
      );
      _model.filteredProps = functions
          .filterProperties(
              _model.allProps!.toList(),
              FFAppState().appSelectedType,
              FFAppState().appSelectedCity,
              FFAppState().appSelectedAge,
              FFAppState().appSelectedBudget,
              FFAppState().appSelectedPriority,
              FFAppState().appSelectedDistrict)
          .toList()
          .cast<PropertyRow>();
      safeSetState(() {});
      if ((_model.filteredProps.isNotEmpty) == true) {
        _model.apiAgentResult = await GeminiRecommendCallCall.call(
          userPreferences: functions.getUserPreferencesText(
              FFAppState().appSelectedType,
              FFAppState().appSelectedAge,
              FFAppState().appSelectedBudget,
              FFAppState().appSelectedCity,
              FFAppState().appSelectedDistrict,
              FFAppState().appSelectedPriority),
          availableProperties: functions.convertPropertiesToText(
              _model.filteredProps.toList(), _model.nearbyServices!.toList()),
        );

        _model.recsJson = functions.cleanRecommendations(
            (_model.apiAgentResult?.bodyText ?? ''),
            _model.filteredProps.toList(),
            FFAppState().appSelectedPriority);
        safeSetState(() {});
        FFAppState().recommendedPropertyIds =
            functions.idsFromRecs(_model.recsJson).toList().cast<int>();
        FFAppState().recommendedReasons =
            functions.reasonsFromRecs(_model.recsJson).toList().cast<String>();
        safeSetState(() {});
        if (Navigator.of(context).canPop()) {
          context.pop();
        }
        context.pushNamed(AgentRecommendtionWidget.routeName);
      } else {
        if (Navigator.of(context).canPop()) {
          context.pop();
        }
        context.pushNamed(NoPropertyFoundWidget.routeName);
      }
    });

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
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30.0,
            borderWidth: 1.0,
            buttonSize: 34.4,
            icon: Icon(
              Icons.close,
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
          centerTitle: true,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Lottie.network(
                  'https://lottie.host/cf1b9328-a479-4c1a-b1a9-2fc3be6f836d/F658NaHX8D.json',
                  width: 150.0,
                  height: 150.0,
                  fit: BoxFit.contain,
                  animate: true,
                ),
              ),
              Text(
                'ثواني, المساعد يحلل إجاباتك الآن',
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.poppins(
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: Color(0xFF686B6F),
                      fontSize: 22.0,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
