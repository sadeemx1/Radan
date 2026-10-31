// Automatic FlutterFlow imports
import '/flutter_flow/ff_builtin_enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;

class PropertyLocationMap extends StatefulWidget {
  const PropertyLocationMap({
    super.key,
    this.width,
    this.height,
    this.initialLocation,
    this.onLocationSelected,
  });

  final double? width;
  final double? height;
  final LatLng? initialLocation;
  final Future Function(LatLng selectedLocation)? onLocationSelected;

  @override
  State<PropertyLocationMap> createState() => _PropertyLocationMapState();
}

class _PropertyLocationMapState extends State<PropertyLocationMap> {
  late gmaps.LatLng _selectedPosition;

  @override
  void initState() {
    super.initState();

    final initial = widget.initialLocation ?? LatLng(24.7136, 46.6753);

    _selectedPosition = gmaps.LatLng(
      initial.latitude,
      initial.longitude,
    );
  }

  Future<void> _selectLocation(gmaps.LatLng position) async {
    setState(() {
      _selectedPosition = position;
    });

    if (widget.onLocationSelected != null) {
      await widget.onLocationSelected!(
        LatLng(position.latitude, position.longitude),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: gmaps.GoogleMap(
        initialCameraPosition: gmaps.CameraPosition(
          target: _selectedPosition,
          zoom: 14,
        ),
        markers: {
          gmaps.Marker(
            markerId: const gmaps.MarkerId('property_location'),
            position: _selectedPosition,
          ),
        },
        onTap: _selectLocation,
        zoomControlsEnabled: true,
        myLocationButtonEnabled: false,
      ),
    );
  }
}
