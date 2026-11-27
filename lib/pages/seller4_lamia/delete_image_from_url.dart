// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
// Imports other custom actions
// Imports custom functions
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
