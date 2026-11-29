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

List<WooOrderStruct> recentWooOrders(List<WooOrderStruct>? orders) {
  final sorted = [...(orders ?? <WooOrderStruct>[])];
  sorted.sort((a, b) {
    final aDate = DateTime.tryParse(a.dateCreated) ?? DateTime(1970);
    final bDate = DateTime.tryParse(b.dateCreated) ?? DateTime(1970);
    return aDate.compareTo(bDate);
  });
  return sorted.reversed.take(2).toList();
}
