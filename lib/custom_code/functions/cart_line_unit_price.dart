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

String cartLineUnitPrice(dynamic item) {
  if (item is! Map) return '';
  final totals = item['totals'];
  if (totals is! Map) return '';
  final lineTotal = int.tryParse(totals['line_total'].toString()) ?? 0;
  final lineTax = int.tryParse(totals['line_total_tax'].toString()) ?? 0;
  final quantity = int.tryParse(item['quantity'].toString()) ?? 0;
  if (quantity == 0) return '';

  final amount = (lineTotal + lineTax) / quantity / 100;
  final amountText = amount == amount.roundToDouble()
      ? amount.toStringAsFixed(0)
      : amount.toStringAsFixed(2);
  final parts = amountText.split('.');
  final groupedWhole = parts.first.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => ',',
  );
  return '₹$groupedWhole${parts.length > 1 ? '.${parts[1]}' : ''}';
}
