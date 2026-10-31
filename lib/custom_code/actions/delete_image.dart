// Automatic FlutterFlow imports
import '/flutter_flow/ff_builtin_enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<bool> deleteImage(
  String imageUrl,
) async {
  try {
    final uri = Uri.parse(imageUrl);

    final marker = '/storage/v1/object/public/property-images/';
    final index = uri.path.indexOf(marker);

    if (index == -1) {
      return false;
    }

    final filePath = Uri.decodeComponent(
      uri.path.substring(index + marker.length),
    );

    final storage = Supabase.instance.client.storage.from('property-images');

    await storage.remove([filePath]);

    return true;
  } catch (e) {
    print('deletePropertyImage error: $e');
    return false;
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!
