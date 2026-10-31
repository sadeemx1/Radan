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

String arabicTimeFormat(DateTime dateTime) {
  final difference = DateTime.now().difference(dateTime);

  if (difference.inSeconds < 60) {
    return 'منذ لحظات';
  }

  if (difference.inMinutes < 60) {
    final minutes = difference.inMinutes;

    if (minutes == 1) return 'منذ دقيقة';
    if (minutes == 2) return 'منذ دقيقتين';
    if (minutes >= 3 && minutes <= 10) {
      return 'منذ $minutes دقائق';
    }

    return 'منذ $minutes دقيقة';
  }

  if (difference.inHours < 24) {
    final hours = difference.inHours;

    if (hours == 1) return 'منذ ساعة';
    if (hours == 2) return 'منذ ساعتين';
    if (hours >= 3 && hours <= 10) {
      return 'منذ $hours ساعات';
    }

    return 'منذ $hours ساعة';
  }

  final days = difference.inDays;

  if (days == 1) return 'منذ يوم';
  if (days == 2) return 'منذ يومين';
  if (days >= 3 && days <= 10) {
    return 'منذ $days أيام';
  }

  return 'منذ $days يومًا';
}
