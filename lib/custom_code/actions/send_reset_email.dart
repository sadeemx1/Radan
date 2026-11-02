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

import 'package:flutter/foundation.dart' show kIsWeb;

Future<bool> sendResetEmail(String email) async {
  final redirectUrl = kIsWeb
      ? 'https://radan-wjllfk.flutterflow.app/newPassword'
      : 'radan://radan.com/newPassword';

  try {
    await SupaFlow.client.auth.resetPasswordForEmail(
      email.trim(),
      redirectTo: redirectUrl,
    );
    return true;
  } catch (e) {
    debugPrint('Password reset request failed: $e');
    return false;
  }

  // Add your function code here!
}
