import 'dart:convert';

import 'package:flutter/material.dart';
import '/backend/supabase/supabase.dart';

String cleanRecommendations(
  String? body,
  List<PropertyRow> rows,
  String? priority,
) {
  final valid = rows.map((p) => p.propertyID).toSet();
  final out = <Map<String, dynamic>>[];

  try {
    if (body != null && body.isNotEmpty) {
      final root = jsonDecode(body);
      final parts = root['candidates']?[0]?['content']?['parts'];
      if (parts is List) {
        final text = parts
            .map((p) => p is Map ? (p['text'] ?? '').toString() : '')
            .join();
        final s = text.indexOf('{');
        final e = text.lastIndexOf('}');
        if (s != -1 && e > s) {
          final decoded = jsonDecode(text.substring(s, e + 1));
          final recs = decoded is Map ? decoded['recommendations'] : null;
          if (recs is List) {
            for (final r in recs) {
              if (r is! Map) continue;
              final id = int.tryParse(r['id'].toString());
              if (id == null || !valid.contains(id)) continue;
              if (out.any((o) => o['id'] == id)) continue;
              final reasons = (r['reasons'] is List)
                  ? (r['reasons'] as List)
                      .map((x) => x.toString().trim())
                      .where((x) => x.isNotEmpty)
                      .take(4)
                      .toList()
                  : <String>[];
              out.add({'id': id, 'reasons': reasons});
              if (out.length == 3) break;
            }
          }
        }
      }
    }
  } catch (e) {
    debugPrint('cleanRecommendations error: $e');
  }

  if (out.isEmpty) {
    final pr = priority ?? '';
    for (final p in rows.take(3)) {
      String second;
      if (pr.contains('سعر')) {
        second = 'السعر ${p.price} ريال';
      } else if (pr.contains('مساحة')) {
        second = 'المساحة ${p.area} متر مربع';
      } else {
        second = 'عائد ${p.roi} بالمئة';
      }
      out.add({
        'id': p.propertyID,
        'reasons': ['يطابق اختياراتك', second],
      });
    }
  }

  return jsonEncode(out);
}
