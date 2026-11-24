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

bool wooProductSupportsLensSelection(dynamic categories) {
  if (categories is! List) return false;
  var hasFrames = false;
  var excluded = false;
  for (final category in categories) {
    if (category is! Map) continue;
    final id = category['id'];
    final slug = category['slug']?.toString().toLowerCase();
    if (id == 240 || slug == 'frames') hasFrames = true;
    if (id == 69 ||
        id == 87 ||
        slug == 'sunglasses' ||
        slug == 'contact-lens') {
      excluded = true;
    }
  }
  return hasFrames && !excluded;
}
