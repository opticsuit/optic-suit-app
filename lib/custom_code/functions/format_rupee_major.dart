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

String formatRupeeMajor(
  String? price,
  String? symbol,
) {
  final amount = double.tryParse(price ?? '') ?? 0;
  final fixed = amount.toStringAsFixed(2);
  final parts = fixed.split('.');
  final whole = parts[0];
  final lastThree =
      whole.length > 3 ? whole.substring(whole.length - 3) : whole;
  final prefix = whole.length > 3 ? whole.substring(0, whole.length - 3) : '';
  final groupedPrefix = prefix.replaceAllMapped(
    RegExp(r'\B(?=(\d{2})+(?!\d))'),
    (match) => ',',
  );
  return '${symbol ?? ''}${prefix.isEmpty ? lastThree : '$groupedPrefix,$lastThree'}.${parts[1]}';
}
