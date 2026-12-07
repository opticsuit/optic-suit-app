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

String prescriptionCartSummary(dynamic item) {
  if (item is! Map) return '';
  final values = <String, String>{
    for (final key in [
      'Right SPH',
      'Right CYL',
      'Right Axis',
      'Right ADD',
      'Left SPH',
      'Left CYL',
      'Left Axis',
      'Left ADD',
      'PD',
    ])
      if ((item[key]?.toString() ?? '').isNotEmpty) key: item[key].toString(),
  };
  final data = item['item_data'];
  if (data is List) {
    for (final entry in data) {
      if (entry is Map) {
        final name = entry['name']?.toString() ?? '';
        final value = entry['value']?.toString() ?? '';
        if (name.isNotEmpty && value.isNotEmpty) values[name] = value;
      }
    }
  } else if (data is Map) {
    data.forEach((key, value) => values[key.toString()] = value.toString());
  }
  final extensions = item['extensions'];
  if (extensions is Map) {
    for (final extension in extensions.values) {
      if (extension is Map) {
        for (final entry in extension.entries) {
          final value = entry.value;
          if (value is Map && value['value'] != null) {
            values[entry.key.toString()] = value['value'].toString();
          }
        }
      }
    }
  }
  final right = <String>[
    if ((values['Right SPH'] ?? '').isNotEmpty) 'SPH ${values['Right SPH']}',
    if ((values['Right CYL'] ?? '').isNotEmpty) 'CYL ${values['Right CYL']}',
    if ((values['Right Axis'] ?? '').isNotEmpty) 'AX ${values['Right Axis']}',
    if ((values['Right ADD'] ?? '').isNotEmpty) 'ADD ${values['Right ADD']}',
  ];
  final left = <String>[
    if ((values['Left SPH'] ?? '').isNotEmpty) 'SPH ${values['Left SPH']}',
    if ((values['Left CYL'] ?? '').isNotEmpty) 'CYL ${values['Left CYL']}',
    if ((values['Left Axis'] ?? '').isNotEmpty) 'AX ${values['Left Axis']}',
    if ((values['Left ADD'] ?? '').isNotEmpty) 'ADD ${values['Left ADD']}',
  ];
  final parts = <String>[
    if (right.isNotEmpty) 'R: ${right.join(' ')}',
    if (left.isNotEmpty) 'L: ${left.join(' ')}',
    if ((values['PD'] ?? '').isNotEmpty) 'PD ${values['PD']}',
  ];
  return parts.join(' | ');
}
