// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
// Imports other custom actions
// Imports custom functions
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!


Future<bool> updatePassword(String newPass) async {
  try {
    final response = await SupaFlow.client.auth.updateUser(
      UserAttributes(
        password: newPass,
      ),
    );

    return response.user != null;
  } catch (e) {
    return false;
  }
}
