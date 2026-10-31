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

int ageToYearBuilt(String ageText) {
  final currentYear = DateTime.now().year;

  if (ageText == 'جديد') {
    return currentYear;
  } else if (ageText == 'سنة') {
    return currentYear - 1;
  } else if (ageText == 'سنتان') {
    return currentYear - 2;
  } else {
    final age = int.tryParse(ageText.split(' ').first) ?? 0;
    return currentYear - age;
  }
}
