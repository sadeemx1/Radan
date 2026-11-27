// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
// Imports other custom actions
// Imports custom functions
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
