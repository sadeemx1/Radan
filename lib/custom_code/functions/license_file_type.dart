import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/backend/supabase/supabase.dart';
import '/auth/supabase_auth/auth_util.dart';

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
