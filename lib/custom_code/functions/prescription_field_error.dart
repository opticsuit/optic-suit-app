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

String prescriptionFieldError(
  String value,
  String field,
  bool required,
) {
  final text = value.trim();
  if (text.isEmpty) return required ? 'Required.' : '';
  final number = double.tryParse(text);
  if (number == null) return 'Enter a valid number.';
  switch (field) {
    case 'sph':
      if (number < -20 || number > 20) return 'Use -20.00 to +20.00.';
      if ((number * 4 - (number * 4).round()).abs() > 0.0001) {
        return 'Use steps of 0.25.';
      }
      break;
    case 'cyl':
      if (number < -6 || number > 6) return 'Use -6.00 to +6.00.';
      if ((number * 4 - (number * 4).round()).abs() > 0.0001) {
        return 'Use steps of 0.25.';
      }
      break;
    case 'axis':
      if (number < 0 || number > 180 || number != number.round()) {
        return 'Use a whole number from 0 to 180.';
      }
      break;
    case 'add':
      if (number < 0.75 || number > 3.5) return 'Use +0.75 to +3.50.';
      break;
    case 'pd':
      if (number < 50 || number > 80) return 'Use 50 to 80 mm.';
      break;
  }
  return '';
}
