
import '/flutter_flow/uploaded_file.dart';

String licenseFileType(
  String? fileName,
  FFUploadedFile? fileSize,
) {
  if (fileName == null || fileName.trim().isEmpty) {
    return 'invalid';
  }
  if (fileSize != null && fileSize.bytes != null) {
    const maxSize = 5 * 1024 * 1024; // 5 MB

    if (fileSize.bytes!.length > maxSize) {
      return 'invalid';
    }
  }

  final name = fileName.trim().toLowerCase();

  if (name.endsWith('.pdf')) {
    return 'pdf';
  }

  if (name.endsWith('.jpg') ||
      name.endsWith('.jpeg') ||
      name.endsWith('.png')) {
    return 'image';
  }

  return 'invalid';
}
