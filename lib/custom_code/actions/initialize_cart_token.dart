// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '/flutter_flow/flutter_flow_util.dart';

Future<String?> initializeCartToken(BuildContext context) async {
  try {
    const storage = FlutterSecureStorage();
    final savedToken = (await storage.read(key: 'woo_cart_token'))?.trim();
    if (savedToken != null && savedToken.isNotEmpty) {
      final response = await http.get(
        Uri.parse('https://opticsuit.com/wp-json/wc/store/v1/cart'),
        headers: {'Cart-Token': savedToken},
      );
      if (response.statusCode < 200 || response.statusCode >= 300) return null;
      final latest = response.headers['cart-token']?.trim();
      final token = latest == null || latest.isEmpty ? savedToken : latest;
      await storage.write(key: 'woo_cart_token', value: token);
      final items = (jsonDecode(response.body) as Map<String, dynamic>)['items']
              as List? ??
          [];
      final count = items.fold<int>(
          0,
          (sum, item) =>
              sum +
              ((item as Map<String, dynamic>)['quantity'] as num).toInt());
      FFAppState().update(() {
        FFAppState().cartToken = token;
        FFAppState().cartBadgeCount = count;
      });
      return token;
    }

    final response = await http.get(
      Uri.parse('https://opticsuit.com/wp-json/wc/store/v1/cart'),
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      return null;
    }

    final token = response.headers['cart-token']?.trim();
    if (token == null || token.isEmpty) {
      return null;
    }
    await storage.write(key: 'woo_cart_token', value: token);
    final items =
        (jsonDecode(response.body) as Map<String, dynamic>)['items'] as List? ??
            [];
    final count = items.fold<int>(
        0,
        (sum, item) =>
            sum + ((item as Map<String, dynamic>)['quantity'] as num).toInt());
    FFAppState().update(() {
      FFAppState().cartToken = token;
      FFAppState().cartBadgeCount = count;
    });
    return token;
  } catch (_) {
    return null;
  }
}
