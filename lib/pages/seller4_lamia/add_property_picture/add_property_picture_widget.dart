import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'add_property_picture_model.dart';
export 'add_property_picture_model.dart';

class AddPropertyPictureWidget extends StatefulWidget {
  const AddPropertyPictureWidget({
    super.key,
    required this.sellerId,
  });

  final String? sellerId;

  static String routeName = 'AddPropertyPicture';
  static String routePath = '/addPropertyPicture';

  @override
  State<AddPropertyPictureWidget> createState() =>
      _AddPropertyPictureWidgetState();
}

class _AddPropertyPictureWidgetState extends State<AddPropertyPictureWidget> {
  late AddPropertyPictureModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AddPropertyPictureModel());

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
                  'صور العقار',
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
                height: 80.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                ),
              ),
              Container(
                width: 70.0,
                height: 70.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).alternate,
                  borderRadius: BorderRadius.circular(15.0),
                ),
                child: FlutterFlowIconButton(
                  borderRadius: 12.0,
                  buttonSize: 40.0,
                  fillColor: FlutterFlowTheme.of(context).alternate,
                  icon: Icon(
                    Icons.add,
                    color: Color(0xFF092C51),
                    size: 30.0,
                  ),
                  onPressed: () async {
                    safeSetState(() {
                      _model.isDataUploading_uploadData8hd = false;
                      _model.uploadedLocalFiles_uploadData8hd = [];
                    });

                    final selectedMedia = await selectMedia(
                      mediaSource: MediaSource.photoGallery,
                      multiImage: true,
                    );
                    if (selectedMedia != null &&
                        selectedMedia.every((m) =>
                            validateFileFormat(m.storagePath, context))) {
                      safeSetState(
                          () => _model.isDataUploading_uploadData8hd = true);
                      var selectedUploadedFiles = <FFUploadedFile>[];

                      try {
                        selectedUploadedFiles = selectedMedia
                            .map((m) => FFUploadedFile(
                                  name: m.storagePath.split('/').last,
                                  bytes: m.bytes,
                                  height: m.dimensions?.height,
                                  width: m.dimensions?.width,
                                  blurHash: m.blurHash,
                                  originalFilename: m.originalFilename,
                                ))
                            .toList();
                      } finally {
                        _model.isDataUploading_uploadData8hd = false;
                      }
                      if (selectedUploadedFiles.length ==
                          selectedMedia.length) {
                        safeSetState(() {
                          _model.uploadedLocalFiles_uploadData8hd =
                              selectedUploadedFiles;
                        });
                      } else {
                        safeSetState(() {});
                        return;
                      }
                    }

                    for (int loop1Index = 0;
                        loop1Index <
                            _model.uploadedLocalFiles_uploadData8hd.length;
                        loop1Index++) {
                      final currentLoop1Item =
                          _model.uploadedLocalFiles_uploadData8hd[loop1Index];
                      _model.checkedImageURL = await actions.checkImages(
                        currentLoop1Item,
                      );
                      if ((_model.checkedImageURL != null &&
                              _model.checkedImageURL != '') &&
                          !FFAppState()
                              .propertyImage
                              .contains(_model.checkedImageURL)) {
                        FFAppState()
                            .addToPropertyImage(_model.checkedImageURL!);
                        safeSetState(() {});
                      }
                    }
                    safeSetState(() {
                      _model.isDataUploading_uploadData8hd = false;
                      _model.uploadedLocalFiles_uploadData8hd = [];
                    });

                    safeSetState(() {});
                  },
                ),
              ),
              Expanded(
                child: Builder(
                  builder: (context) {
                    final imageURL = FFAppState().propertyImage.toList();

                    return GridView.builder(
                      padding: EdgeInsets.zero,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 8.0,
                        mainAxisSpacing: 8.0,
                        childAspectRatio: 1.0,
                      ),
                      scrollDirection: Axis.vertical,
                      itemCount: imageURL.length,
                      itemBuilder: (context, imageURLIndex) {
                        final imageURLItem = imageURL[imageURLIndex];
                        return Visibility(
                          visible: FFAppState().propertyImage.isNotEmpty,
                          child: Stack(
                            children: [
                              Align(
                                alignment: AlignmentDirectional(-0.5, 0.0),
                                child: Container(
                                  width: 100.0,
                                  height: 100.0,
                                  decoration: BoxDecoration(
                                    color: Color(0x86E0E3E7),
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8.0),
                                    child: Image.network(
                                      imageURLItem,
                                      width: 200.0,
                                      height: 200.0,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                              Align(
                                alignment: AlignmentDirectional(1.0, -1.0),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 8.0, 20.0, 0.0),
                                  child: FlutterFlowIconButton(
                                    borderRadius: 30.0,
                                    buttonSize: 25.0,
                                    fillColor: Color(0xFF092C51),
                                    icon: Icon(
                                      Icons.close,
                                      color: FlutterFlowTheme.of(context).info,
                                      size: 10.0,
                                    ),
                                    onPressed: () async {
                                      _model.deleteSuccess =
                                          await actions.deleteImage(
                                        imageURLItem,
                                      );
                                      if (_model.deleteSuccess == true) {
                                        FFAppState().removeFromPropertyImage(
                                            imageURLItem);
                                        safeSetState(() {});
                                      }

                                      safeSetState(() {});
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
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
                            if ((FFAppState().propertyImage.isNotEmpty) ==
                                true) {
                              context.pushNamed(
                                AddPropertyDetailsWidget.routeName,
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
                                    'الرجاء ادراج صور للعقار',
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
