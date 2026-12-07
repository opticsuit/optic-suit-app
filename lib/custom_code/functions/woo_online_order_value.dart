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

String wooOnlineOrderValue(
  String result,
  String field,
) {
  try {
    final body = jsonDecode(result);
    if (body is! Map) return '';
    if (field == 'redirect_url') {
      final payment = body['payment_result'];
      return payment is Map ? (payment['redirect_url'] ?? '').toString() : '';
    }
    return (body[field] ?? '').toString();
  } catch (_) {
    return '';
  }
}
