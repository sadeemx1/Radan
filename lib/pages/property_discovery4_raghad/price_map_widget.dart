// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
// Imports other custom widgets
// Imports custom actions
// Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:ui' as ui;
import 'package:google_maps_flutter/google_maps_flutter.dart' as gm;

class PriceMapWidget extends StatefulWidget {
  const PriceMapWidget({
    super.key,
    this.width,
    this.height,
    required this.properties,
    this.selectedCategory,
    this.initialLat = 24.8236,
    this.initialLng = 46.6854,
    this.onMarkerTap,
  });

  final double? width;
  final double? height;
  final List<PropertyRow> properties;
  final String? selectedCategory;
  final double initialLat;
  final double initialLng;
  final Future Function(PropertyRow property)? onMarkerTap;

  @override
  State<PriceMapWidget> createState() => _PriceMapWidgetState();
}

class _PriceMapWidgetState extends State<PriceMapWidget> {
  Set<gm.Marker> _markers = <gm.Marker>{};
  gm.GoogleMapController? _mapController;

  static const String _cleanMapStyle = '''
  [
    {
      "featureType": "poi",
      "elementType": "all",
      "stylers": [{ "visibility": "off" }]
    },
    {
      "featureType": "transit",
      "elementType": "all",
      "stylers": [{ "visibility": "off" }]
    }
  ]
  ''';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCustomMarkers();
    });
  }

  @override
  void didUpdateWidget(covariant PriceMapWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedCategory != widget.selectedCategory ||
        oldWidget.properties != widget.properties) {
      _loadCustomMarkers();
    }
  }

  String _formatPriceWithCommas(String raw) {
    final num? val = num.tryParse(raw.replaceAll(RegExp(r'[^0-9.]'), ''));
    if (val == null) return raw;

    final String intStr = val.toInt().toString();
    final RegExp reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
    final String formattedNumber =
        intStr.replaceAllMapped(reg, (Match m) => '${m[1]},');

    return '$formattedNumber ريال';
  }

  Future<gm.BitmapDescriptor> _createPriceMarker(String priceText) async {
    try {
      final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
      final Canvas canvas = Canvas(pictureRecorder);

      final String displayText = _formatPriceWithCommas(priceText);

      final TextPainter textPainter = TextPainter(
        textDirection: ui.TextDirection.rtl,
        text: TextSpan(
          text: displayText,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
      textPainter.layout();

      const double paddingH = 14.0;
      const double paddingV = 7.0;
      final double pillWidth = textPainter.width + (paddingH * 2);
      final double pillHeight = textPainter.height + (paddingV * 2);
      const double arrowHeight = 7.0;

      final Paint paint = Paint()..color = const Color(0xFF54A5FF);

      final RRect rRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, pillWidth, pillHeight),
        const Radius.circular(16.0),
      );
      canvas.drawRRect(rRect, paint);

      final Path path = Path()
        ..moveTo((pillWidth / 2) - 6, pillHeight - 0.5)
        ..lineTo((pillWidth / 2) + 6, pillHeight - 0.5)
        ..lineTo(pillWidth / 2, pillHeight + arrowHeight)
        ..close();
      canvas.drawPath(path, paint);

      textPainter.paint(canvas, const Offset(paddingH, paddingV));

      final ui.Image image = await pictureRecorder.endRecording().toImage(
            pillWidth.toInt(),
            (pillHeight + arrowHeight).toInt(),
          );
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

      if (byteData != null) {
        return gm.BitmapDescriptor.fromBytes(byteData.buffer.asUint8List());
      }
    } catch (e) {
      debugPrint('Marker error: $e');
    }

    return gm.BitmapDescriptor.defaultMarkerWithHue(
        gm.BitmapDescriptor.hueCyan);
  }

  Future<bool> _isTapBlocked(gm.LatLng pos) async {
    final route = ModalRoute.of(context);
    if (route != null && !route.isCurrent) return true;

    final controller = _mapController;
    final box = context.findRenderObject() as RenderBox?;
    if (controller == null || box == null) return false;

    final sc = await controller.getScreenCoordinate(pos);
    if (!mounted) return true;
    final y = sc.y.toDouble();
    final h = box.size.height;

    const double topZone = 170.0;
    const double bottomZone = 200.0;
    return y < topZone || y > h - bottomZone;
  }

  Future<void> _loadCustomMarkers() async {
    if (widget.properties.isEmpty) {
      if (mounted) setState(() => _markers = {});
      return;
    }

    final Set<gm.Marker> newMarkers = <gm.Marker>{};
    final String currentCategory = (widget.selectedCategory ?? '').trim();

    for (var prop in widget.properties) {
      final Map<String, dynamic> data = Map<String, dynamic>.from(prop.data);

      double lat = 0.0;
      double lng = 0.0;

      dynamic loc =
          data['PropertyLocation'] ?? data['location'] ?? data['Location'];

      if (loc is String) {
        try {
          loc = jsonDecode(loc);
        } catch (_) {}
      }

      if (loc is Map) {
        final rawLat = loc['lat'] ?? loc['latitude'] ?? loc['y'];
        final rawLng = loc['lng'] ?? loc['longitude'] ?? loc['x'];
        lat = double.tryParse(rawLat?.toString() ?? '') ?? 0.0;
        lng = double.tryParse(rawLng?.toString() ?? '') ?? 0.0;
      }

      final rawPrice = data['Price'] ?? data['price'] ?? '0';
      final rawId = data['PropertyID'] ?? data['id'] ?? UniqueKey().toString();

      if (lat != 0.0 && lng != 0.0) {
        final icon = await _createPriceMarker(rawPrice.toString());

        newMarkers.add(
          gm.Marker(
            markerId: gm.MarkerId(rawId.toString()),
            position: gm.LatLng(lat, lng),
            icon: icon,
            infoWindow: gm.InfoWindow.noText,
            consumeTapEvents: true,
            onTap: () async {
              if (await _isTapBlocked(gm.LatLng(lat, lng))) return;
              if (!mounted) return;
              if (widget.onMarkerTap != null) {
                widget.onMarkerTap!(prop);
              }
              context.pushNamed(
                'PropertyDetails',
                queryParameters: {
                  'propertyItem': serializeParam(
                    prop,
                    ParamType.SupabaseRow,
                  ),
                }.withoutNulls,
              );
            },
          ),
        );
      }
    }

    if (mounted) {
      setState(() {
        _markers = newMarkers;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final double lat = (widget.initialLat == 0.0)
        ? 24.824
        : widget.initialLat;
    final double lng = (widget.initialLng == 0.0)
        ? 46.685
        : widget.initialLng;
    return gm.GoogleMap(
      initialCameraPosition: gm.CameraPosition(
        target: gm.LatLng(lat, lng),
        zoom: 12.5,
      ),
      markers: _markers,
      myLocationButtonEnabled: false,
      zoomControlsEnabled: false,
      onMapCreated: (controller) {
        _mapController = controller;
        _mapController?.setMapStyle(_cleanMapStyle);
        _loadCustomMarkers();
      },
    );
  }
}
