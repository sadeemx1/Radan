import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'add_property_location_model.dart';
export 'add_property_location_model.dart';

class AddPropertyLocationWidget extends StatefulWidget {
  const AddPropertyLocationWidget({
    super.key,
    required this.sellerId,
  });

  final String? sellerId;

  static String routeName = 'AddPropertyLocation';
  static String routePath = '/addPropertyLocation';

  @override
  State<AddPropertyLocationWidget> createState() =>
      _AddPropertyLocationWidgetState();
}

class _AddPropertyLocationWidgetState extends State<AddPropertyLocationWidget> {
  late AddPropertyLocationModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AddPropertyLocationModel());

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
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                width: 100.0,
                height: 15.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 0.0, 0.0),
                    child: FlutterFlowIconButton(
                      borderRadius: 30.0,
                      buttonSize: 30.0,
                      fillColor: FlutterFlowTheme.of(context).alternate,
                      icon: Icon(
                        Icons.chevron_left,
                        color: Color(0xFF092C51),
                        size: 15.0,
                      ),
                      onPressed: () async {
                        for (int loop1Index = 0;
                            loop1Index < FFAppState().propertyImage.length;
                            loop1Index++) {
                          final currentLoop1Item =
                              FFAppState().propertyImage[loop1Index];
                          await actions.deleteImage(
                            currentLoop1Item,
                          );
                        }
                        FFAppState().propertyTitle = '';
                        FFAppState().propertyType = '';
                        FFAppState().propertyDescription = '';
                        FFAppState().purchasePrice = 0.0;
                        FFAppState().monthlyRent = 0.0;
                        FFAppState().renovationCost = 0.0;
                        FFAppState().annualOperatingCost = 0.0;
                        FFAppState().propertyLocation =
                            LatLng(24.7135517, 46.6752957);
                        FFAppState().propertyLatitude = 0.0;
                        FFAppState().propertyLongitude = 0.0;
                        FFAppState().propertyAge = '';
                        FFAppState().propertyArea = 0.0;
                        FFAppState().roomsCount = 0;
                        FFAppState().bathroomsCount = 0;
                        FFAppState().livingroomsCount = 0;
                        FFAppState().propertyImage = [];
                        safeSetState(() {});

                        context.pushNamed(SellerProfile2Widget.routeName);
                      },
                    ),
                  ),
                  Text(
                    'اضافة عقار جديد                                                                 ',
                    textAlign: TextAlign.center,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: Color(0xFF092C51),
                          fontSize: 15.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.bold,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ],
              ),
              Container(
                width: 100.0,
                height: 15.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.9, 0.0),
                child: Text(
                  'موقع العقار',
                  style: FlutterFlowTheme.of(context).titleLarge.override(
                        font: GoogleFonts.interTight(
                          fontWeight: FontWeight.w900,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleLarge.fontStyle,
                        ),
                        color: Color(0xFF092C51),
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w900,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleLarge.fontStyle,
                      ),
                ),
              ),
              Container(
                width: 100.0,
                height: 25.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                ),
              ),
              Text(
                'حدد موقع العقار على الخريطة',
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.inter(
                        fontWeight: FontWeight.w900,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: Color(0xFF092C51),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w900,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
              ),
              Flexible(
                child: Container(
                  width: 350.0,
                  height: 350.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Stack(
                    children: [
                      Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Container(
                          width: 350.0,
                          height: 350.0,
                          child: custom_widgets.PropertyLocationMap(
                            width: 350.0,
                            height: 350.0,
                            initialLocation: FFAppState().propertyLocation,
                            onLocationSelected: (selectedLocation) async {
                              FFAppState().propertyLocation = selectedLocation;
                              FFAppState().propertyLatitude =
                                  functions.getLatitude(selectedLocation);
                              FFAppState().propertyLongitude =
                                  functions.getLongitude(selectedLocation);
                              safeSetState(() {});
                              _model.apiResultwx2 =
                                  await ReverseGeocodeCall.call(
                                latlng:
                                    functions.formatLatLng(selectedLocation),
                              );

                              if ((_model.apiResultwx2?.succeeded ?? true)) {
                                FFAppState().city = getJsonField(
                                  (_model.apiResultwx2?.jsonBody ?? ''),
                                  r'''$.results[0].address_components[?(@.types[0] == 'locality')].long_name''',
                                ).toString();
                                FFAppState().district = getJsonField(
                                  (_model.apiResultwx2?.jsonBody ?? ''),
                                  r'''$.results[0].address_components[?(@.types[2] == 'sublocality_level_1')].long_name''',
                                ).toString();
                                safeSetState(() {});
                              }

                              safeSetState(() {});
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 120.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(-0.8, 0.0),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          children: [
                            Align(
                              alignment: AlignmentDirectional(-0.8, 0.0),
                              child: Icon(
                                Icons.location_pin,
                                color: FlutterFlowTheme.of(context).primaryText,
                                size: 24.0,
                              ),
                            ),
                            Align(
                              alignment: AlignmentDirectional(-0.8, 0.0),
                              child: Text(
                                valueOrDefault<String>(
                                  functions.formatLatLng(
                                      FFAppState().propertyLocation),
                                  'احداثيات العقار',
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF092C51),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 100.0,
                height: 100.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    width: 146.0,
                    height: 37.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(
                        color: Color(0xFF092C51),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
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
                                  font: GoogleFonts.interTight(
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF092C51),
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
                            if ((FFAppState().propertyLocation != null) &&
                                (FFAppState().propertyLatitude != null) &&
                                (FFAppState().propertyLongitude != null)) {
                              context.pushNamed(
                                AddPropertyPictureWidget.routeName,
                                queryParameters: {
                                  'sellerId': serializeParam(
                                    widget.sellerId,
                                    ParamType.String,
                                  ),
                                }.withoutNulls,
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'الرجاء ادخال الموقع',
                                    style: TextStyle(
                                      color: Color(0xFF092C51),
                                      fontWeight: FontWeight.w600,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).alternate,
                                ),
                              );
                            }
                          },
                          text: 'التالي',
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
                                  font: GoogleFonts.interTight(
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .chipBackgroundDefault,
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
            ],
          ),
        ),
      ),
    );
  }
}
