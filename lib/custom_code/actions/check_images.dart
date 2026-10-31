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

import 'package:crypto/crypto.dart';

Future<String> checkImages(
  FFUploadedFile imageFile,
) async {
  try {
    final bytes = imageFile.bytes;

    if (bytes == null || bytes.isEmpty) {
      return '';
    }

    // Create a unique fingerprint based on the actual image content
    final hash = sha256.convert(bytes).toString();

    // Get file extension
    String extension = 'jpg';

    if (imageFile.name != null && imageFile.name!.contains('.')) {
      extension = imageFile.name!.split('.').last.toLowerCase();
    }

    String contentType = 'image/jpeg';

    if (extension == 'png') {
      contentType = 'image/png';
    } else if (extension == 'webp') {
      contentType = 'image/webp';
    } else if (extension == 'jpeg' || extension == 'jpg') {
      contentType = 'image/jpeg';
    }

    final filePath =
        'properties/${DateTime.now().microsecondsSinceEpoch}_$hash.$extension';

    final storage = Supabase.instance.client.storage.from('property-images');

    try {
      // upsert:false prevents replacing/duplicating the same hash path
      await storage.uploadBinary(
        filePath,
        bytes,
        fileOptions: FileOptions(
          upsert: false,
          contentType: contentType,
        ),
      );
    } on StorageException catch (e) {
      // If it already exists, that's okay.
      // We simply use the existing file.
      if (e.statusCode != '409' &&
          !e.message.toLowerCase().contains('already exists') &&
          !e.message.toLowerCase().contains('duplicate')) {
        rethrow;
      }
    }

    return storage.getPublicUrl(filePath);
  } catch (e) {
    print('checkImages error: $e');
    return '';
  }
}

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!
