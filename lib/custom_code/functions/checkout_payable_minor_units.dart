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

String checkoutPayableMinorUnits(
  String? items,
  String? delivery,
  String? discount,
  String? codCharge,
  bool includeCod,
) {
  final itemAmount = double.tryParse(items ?? '') ?? 0;
  final deliveryAmount = double.tryParse(delivery ?? '') ?? 0;
  final discountAmount = double.tryParse(discount ?? '') ?? 0;
  final codAmount = includeCod ? (double.tryParse(codCharge ?? '') ?? 0) : 0;
  return (itemAmount + deliveryAmount - discountAmount + codAmount)
      .toStringAsFixed(2);
}
