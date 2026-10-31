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

Future deleteImageFromUrl(String imageUrl) async {
  if (imageUrl.isEmpty) return;

  try {
    final uri = Uri.parse(imageUrl);

    final bucketIndex = uri.pathSegments.indexOf('property-images');

    if (bucketIndex == -1 || bucketIndex + 1 >= uri.pathSegments.length) {
      print('Could not find property-images path in: $imageUrl');
      return;
    }

    final filePath = Uri.decodeComponent(
      uri.pathSegments.sublist(bucketIndex + 1).join('/'),
    );

    print('Deleting storage file: $filePath');

    await Supabase.instance.client.storage
        .from('property-images')
        .remove([filePath]);

    print('Storage image deleted successfully');
  } catch (e) {
    print('deleteImageFromUrl ERROR: $e');
    rethrow;
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!
