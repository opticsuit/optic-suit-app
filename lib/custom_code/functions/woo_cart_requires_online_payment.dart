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
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

bool wooCartRequiresOnlinePayment(
  List<dynamic>? items,
  int selectedLensProductId,
) {
  for (final item in items ?? const []) {
    if (item is! Map) continue;
    final name = (item['name'] ?? '').toString().toLowerCase();
    final itemId = int.tryParse((item['id'] ?? '').toString()) ?? 0;
    if (selectedLensProductId > 0 && itemId == selectedLensProductId)
      return true;
    if (name.contains('contact lens') ||
        name.contains('contact-lens') ||
        name.contains('contact_lens')) return true;
    final metadata = item['extensions'];
    final text = metadata is Map ? jsonEncode(metadata).toLowerCase() : '';
    if (text.contains('contact-lens') ||
        text.contains('contact lens') ||
        text.contains('prescription') ||
        text.contains('lens_package')) return true;
    final variation = item['variation'];
    if (variation is List &&
        variation.any((entry) =>
            entry is Map &&
            '${entry['attribute']} ${entry['value']}'
                .toLowerCase()
                .contains('contact lens'))) return true;
  }
  return false;
}
