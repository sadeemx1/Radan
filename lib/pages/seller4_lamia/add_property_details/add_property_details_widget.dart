import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'add_property_details_model.dart';
export 'add_property_details_model.dart';

class AddPropertyDetailsWidget extends StatefulWidget {
  const AddPropertyDetailsWidget({
    super.key,
    required this.sellerId,
  });

  final String? sellerId;

  static String routeName = 'AddPropertyDetails';
  static String routePath = '/addPropertyDetails';

  @override
  State<AddPropertyDetailsWidget> createState() =>
      _AddPropertyDetailsWidgetState();
}

class _AddPropertyDetailsWidgetState extends State<AddPropertyDetailsWidget> {
  late AddPropertyDetailsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AddPropertyDetailsModel());

    _model.textController ??=
        TextEditingController(text: FFAppState().propertyArea.toString());
    _model.textFieldFocusNode ??= FocusNode();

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
        backgroundColor: Color(0xFFFAF9F6),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                width: 100.0,
                height: 15.0,
                decoration: BoxDecoration(
                  color: Color(0xFFFAF9F6),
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
                        FFAppState().bathroomsCount = 0;
                        FFAppState().livingroomsCount = 0;
                        FFAppState().propertyImage = [];
                        FFAppState().roomsCount = 0;
                        safeSetState(() {});

                        context.pushNamed(SellerProfile2Widget.routeName);
                      },
                    ),
                  ),
                  Text(
                    'اضافة عقار جديد                                                                  ',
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
                  color: Color(0xFFFAF9F6),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.9, 0.0),
                child: Text(
                  'تفاصيل العقار',
                  textAlign: TextAlign.end,
                  style: FlutterFlowTheme.of(context).titleLarge.override(
                        font: GoogleFonts.interTight(
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleLarge
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleLarge.fontStyle,
                        ),
                        color: Color(0xFF092C51),
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).titleLarge.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleLarge.fontStyle,
                      ),
                ),
              ),
              Container(
                width: 100.0,
                height: 20.0,
                decoration: BoxDecoration(
                  color: Color(0xFFFAF9F6),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.9, 0.0),
                child: Text(
                  'عمر العقار',
                  textAlign: TextAlign.end,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FontWeight.w900,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: Color(0xFF092C51),
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w900,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ),
              Container(
                width: 100.0,
                height: 10.0,
                decoration: BoxDecoration(
                  color: Color(0xFFFAF9F6),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.89, 0.0),
                child: FlutterFlowDropDown<String>(
                  controller: _model.dropDownValueController ??=
                      FormFieldController<String>(
                    _model.dropDownValue ??= FFAppState().propertyAge,
                  ),
                  options: functions.generatePropertyAgeOptions(),
                  onChanged: (val) =>
                      safeSetState(() => _model.dropDownValue = val),
                  width: 130.0,
                  height: 30.0,
                  textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: Color(0xFF092C51),
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w500,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                  hintText: 'اختر عمر العقار',
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: Color(0xFF092C51),
                    size: 24.0,
                  ),
                  fillColor: Color(0xFFFAF9F6),
                  elevation: 2.0,
                  borderColor: FlutterFlowTheme.of(context).alternate,
                  borderWidth: 0.0,
                  borderRadius: 12.0,
                  margin: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                  hidesUnderline: true,
                  isOverButton: false,
                  isSearchable: false,
                  isMultiSelect: false,
                ),
              ),
              Container(
                width: 100.0,
                height: 30.0,
                decoration: BoxDecoration(
                  color: Color(0xFFFAF9F6),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.9, 0.0),
                child: Text(
                  'مساحة العقار',
                  textAlign: TextAlign.end,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FontWeight.w900,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: Color(0xFF092C51),
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w900,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ),
              Container(
                width: 100.0,
                height: 10.0,
                decoration: BoxDecoration(
                  color: Color(0xFFFAF9F6),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(-1.0, 0.0),
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(275.0, 0.0, 16.0, 0.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(),
                    child: Container(
                      width: 100.0,
                      child: TextFormField(
                        controller: _model.textController,
                        focusNode: _model.textFieldFocusNode,
                        autofocus: false,
                        enabled: true,
                        obscureText: false,
                        decoration: InputDecoration(
                          isDense: true,
                          labelStyle:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                          hintText: 'م2',
                          hintStyle:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).error,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).error,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          filled: true,
                          fillColor: FlutterFlowTheme.of(context).alternate,
                        ),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: Color(0xFF092C51),
                              fontSize: 16.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                              lineHeight: 0.8,
                            ),
                        textAlign: TextAlign.end,
                        keyboardType: TextInputType.number,
                        cursorColor: FlutterFlowTheme.of(context).primaryText,
                        enableInteractiveSelection: true,
                        validator:
                            _model.textControllerValidator.asValidator(context),
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                width: 100.0,
                height: 40.0,
                decoration: BoxDecoration(
                  color: Color(0xFFFAF9F6),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.9, 0.0),
                child: Text(
                  'معلومات العقار',
                  textAlign: TextAlign.end,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FontWeight.w900,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        color: Color(0xFF092C51),
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w900,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                ),
              ),
              Container(
                width: 350.0,
                height: 50.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).alternate,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        FlutterFlowIconButton(
                          borderRadius: 12.0,
                          buttonSize: 30.0,
                          fillColor: Color(0xFF092C51),
                          icon: Icon(
                            Icons.remove_sharp,
                            color: FlutterFlowTheme.of(context).info,
                            size: 15.0,
                          ),
                          onPressed: () async {
                            if (FFAppState().roomsCount > 0) {
                              FFAppState().roomsCount =
                                  FFAppState().roomsCount + -1;
                              safeSetState(() {});
                            }
                          },
                        ),
                        Text(
                          FFAppState().roomsCount.toString(),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF092C51),
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                        FlutterFlowIconButton(
                          borderRadius: 12.0,
                          buttonSize: 30.0,
                          fillColor: Color(0xFF092C51),
                          icon: Icon(
                            Icons.add,
                            color: FlutterFlowTheme.of(context).info,
                            size: 15.0,
                          ),
                          onPressed: () async {
                            FFAppState().roomsCount =
                                FFAppState().roomsCount + 1;
                            safeSetState(() {});
                          },
                        ),
                      ],
                    ),
                    Text(
                      'عدد الغرف',
                      textAlign: TextAlign.end,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w900,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: Color(0xFF092C51),
                            fontSize: 15.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w900,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 100.0,
                height: 15.0,
                decoration: BoxDecoration(
                  color: Color(0xFFFAF9F6),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Container(
                  width: 350.0,
                  height: 50.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).alternate,
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          FlutterFlowIconButton(
                            borderRadius: 12.0,
                            buttonSize: 30.0,
                            fillColor: Color(0xFF092C51),
                            icon: Icon(
                              Icons.remove_sharp,
                              color: FlutterFlowTheme.of(context).info,
                              size: 15.0,
                            ),
                            onPressed: () async {
                              if (FFAppState().bathroomsCount > 0) {
                                FFAppState().bathroomsCount =
                                    FFAppState().bathroomsCount + -1;
                                safeSetState(() {});
                              }
                            },
                          ),
                          Text(
                            FFAppState().bathroomsCount.toString(),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF092C51),
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                          FlutterFlowIconButton(
                            borderRadius: 12.0,
                            buttonSize: 30.0,
                            fillColor: Color(0xFF092C51),
                            icon: Icon(
                              Icons.add,
                              color: FlutterFlowTheme.of(context).info,
                              size: 15.0,
                            ),
                            onPressed: () async {
                              FFAppState().bathroomsCount =
                                  FFAppState().bathroomsCount + 1;
                              safeSetState(() {});
                            },
                          ),
                        ],
                      ),
                      Text(
                        'الحمامات',
                        textAlign: TextAlign.end,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.inter(
                                fontWeight: FontWeight.w900,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: Color(0xFF092C51),
                              fontSize: 15.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w900,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: 100.0,
                height: 15.0,
                decoration: BoxDecoration(
                  color: Color(0xFFFAF9F6),
                ),
              ),
              Container(
                width: 350.0,
                height: 50.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).alternate,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        FlutterFlowIconButton(
                          borderRadius: 12.0,
                          buttonSize: 30.0,
                          fillColor: Color(0xFF092C51),
                          icon: Icon(
                            Icons.remove_sharp,
                            color: FlutterFlowTheme.of(context).info,
                            size: 15.0,
                          ),
                          onPressed: () async {
                            if (FFAppState().livingroomsCount > 0) {
                              FFAppState().livingroomsCount =
                                  FFAppState().livingroomsCount + -1;
                              safeSetState(() {});
                            }
                          },
                        ),
                        Text(
                          FFAppState().livingroomsCount.toString(),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF092C51),
                                    fontSize: 16.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                        FlutterFlowIconButton(
                          borderRadius: 12.0,
                          buttonSize: 30.0,
                          fillColor: Color(0xFF092C51),
                          icon: Icon(
                            Icons.add,
                            color: FlutterFlowTheme.of(context).info,
                            size: 15.0,
                          ),
                          onPressed: () async {
                            FFAppState().livingroomsCount =
                                FFAppState().livingroomsCount + 1;
                            safeSetState(() {});
                          },
                        ),
                      ],
                    ),
                    Text(
                      'الصالات',
                      textAlign: TextAlign.end,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w900,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: Color(0xFF092C51),
                            fontSize: 15.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w900,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 100.0,
                height: 85.0,
                decoration: BoxDecoration(
                  color: Color(0xFFFAF9F6),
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
                            if (_model.textController.text != '') {
                              FFAppState().propertyAge = _model.dropDownValue!;
                              FFAppState().propertyArea =
                                  double.parse(_model.textController.text);
                              safeSetState(() {});
                            }
                            context.safePop();
                          },
                          text: 'الخلف',
                          options: FFButtonOptions(
                            width: 137.4,
                            height: 52.0,
                            padding: EdgeInsets.all(8.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Color(0xFFFAF9F6),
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
                            FFAppState().propertyAge = _model.dropDownValue!;
                            FFAppState().propertyArea =
                                double.parse(_model.textController.text);
                            FFAppState().bathroomsCount =
                                FFAppState().bathroomsCount;
                            FFAppState().livingroomsCount =
                                FFAppState().livingroomsCount;
                            FFAppState().roomsCount = FFAppState().roomsCount;
                            safeSetState(() {});
                            if ((FFAppState().propertyAge != '') &&
                                (FFAppState().propertyArea > 0.0) &&
                                (_model.textController.text != '')) {
                              FFAppState().propertyAge = _model.dropDownValue!;
                              FFAppState().propertyArea =
                                  double.parse(_model.textController.text);
                              FFAppState().bathroomsCount =
                                  FFAppState().bathroomsCount;
                              FFAppState().livingroomsCount =
                                  FFAppState().livingroomsCount;
                              FFAppState().roomsCount = FFAppState().roomsCount;
                              safeSetState(() {});
                              _model.newProperty =
                                  await PropertyTable().insert({
                                'SellerID': widget.sellerId,
                                'PropertyName': FFAppState().propertyTitle,
                                'Type': FFAppState().propertyType,
                                'Description': FFAppState().propertyDescription,
                                'Price': FFAppState().purchasePrice,
                                'monthlyRent': FFAppState().monthlyRent,
                                'rehabCost': FFAppState().renovationCost,
                                'OpEx': FFAppState().annualOperatingCost,
                                'yearBuilt': functions
                                    .ageToYearBuilt(FFAppState().propertyAge),
                                'Area': FFAppState().propertyArea,
                                'numOfRooms': FFAppState().roomsCount,
                                'numOfLivingrooms':
                                    FFAppState().livingroomsCount,
                                'numOfBathrooms': FFAppState().bathroomsCount,
                                'Status': 'Available',
                                'PropertyLocation': <String, dynamic>{
                                  'lat': FFAppState().propertyLatitude,
                                  'lng': FFAppState().propertyLongitude,
                                  'address':
                                      '${FFAppState().city}،${FFAppState().district}',
                                },
                              });
                              for (int loop1Index = 0;
                                  loop1Index <
                                      FFAppState().propertyImage.length;
                                  loop1Index++) {
                                final currentLoop1Item =
                                    FFAppState().propertyImage[loop1Index];
                                await PropertyImagesTable().insert({
                                  'PropertyID': _model.newProperty?.propertyID,
                                  'ImageID': currentLoop1Item,
                                });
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
                              FFAppState().bathroomsCount = 0;
                              FFAppState().livingroomsCount = 0;
                              FFAppState().propertyImage = [];
                              FFAppState().city = '';
                              FFAppState().district = '';
                              FFAppState().roomsCount = 0;
                              safeSetState(() {});

                              context.pushNamed(
                                SellerProfile2Widget.routeName,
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
                                    'الرجاء ادخال بيانات العقار',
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

                            safeSetState(() {});
                          },
                          text: 'اضافة العقار',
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
