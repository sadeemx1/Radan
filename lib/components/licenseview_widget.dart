import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_pdf_viewer.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'licenseview_model.dart';
export 'licenseview_model.dart';

class LicenseviewWidget extends StatefulWidget {
  const LicenseviewWidget({
    super.key,
    required this.licurl,
    required this.licname,
  });

  final String? licurl;
  final String? licname;

  @override
  State<LicenseviewWidget> createState() => _LicenseviewWidgetState();
}

class _LicenseviewWidgetState extends State<LicenseviewWidget> {
  late LicenseviewModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LicenseviewModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 700.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: Container(
        height: 600.0,
        child: Stack(
          children: [
            if (functions.licenseFileType(widget.licname, null) == 'image')
              Align(
                alignment: AlignmentDirectional(-0.05, -0.43),
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      PageTransition(
                        type: PageTransitionType.fade,
                        child: FlutterFlowExpandedImageView(
                          image: Image.network(
                            widget.licurl!,
                            fit: BoxFit.contain,
                          ),
                          allowRotation: false,
                          tag: widget.licurl!,
                          useHeroAnimation: true,
                        ),
                      ),
                    );
                  },
                  child: Hero(
                    tag: widget.licurl!,
                    transitionOnUserGestures: true,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        widget.licurl!,
                        width: double.infinity,
                        height: 600.0,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),
            if (functions.licenseFileType(widget.licname, null) == 'pdf')
              Align(
                alignment: AlignmentDirectional(0.0, 0.07),
                child: FlutterFlowPdfViewer(
                  networkPath: widget.licurl!,
                  width: double.infinity,
                  height: 600.0,
                  horizontalScroll: false,
                ),
              ),
            Align(
              alignment: AlignmentDirectional(-1.0, -1.0),
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  Navigator.pop(context);
                },
                child: Icon(
                  Icons.close,
                  color: FlutterFlowTheme.of(context).primaryText,
                  size: 35.0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
