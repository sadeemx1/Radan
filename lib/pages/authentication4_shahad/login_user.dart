// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
// Imports other custom actions
// Imports custom functions
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<bool> loginUser(
  String email,
  String password,
) async {
  // Add your function code here!
  try {
    await SupaFlow.client.auth.signInWithPassword(
      email: email,
      password: password,
    );

    return true;
  } catch (e) {
    return false;
  }
}
