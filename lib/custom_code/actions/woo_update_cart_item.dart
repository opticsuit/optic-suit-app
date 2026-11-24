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

Future<bool> wooUpdateCartItem(
  BuildContext context,
  String itemKey,
  int quantity,
  String cartToken,
) async {
  try {
    var tokenValue = cartToken.trim().isNotEmpty
        ? cartToken.trim()
        : (await const FlutterSecureStorage().read(key: 'woo_cart_token')) ??
            '';
    if (tokenValue.isEmpty) {
      final initial = await http.get(
        Uri.parse('https://opticsuit.com/wp-json/wc/store/v1/cart'),
      );
      tokenValue = initial.headers['cart-token']?.trim() ?? '';
      if (initial.statusCode < 200 ||
          initial.statusCode >= 300 ||
          tokenValue.isEmpty) {
        return false;
      }
      await const FlutterSecureStorage()
          .write(key: 'woo_cart_token', value: tokenValue);
      FFAppState().update(() => FFAppState().cartToken = tokenValue);
    }
    if (tokenValue.isEmpty) return false;
    final response = await http.post(
      Uri.parse('https://opticsuit.com/wp-json/wc/store/v1/cart/update-item'),
      headers: {'Cart-Token': tokenValue, 'Content-Type': 'application/json'},
      body: '{"key":"$itemKey","quantity":$quantity}',
    );
    if (response.statusCode < 200 || response.statusCode >= 300) return false;
    final token = response.headers['cart-token']?.trim();
    if (token != null && token.isNotEmpty) {
      const storage = FlutterSecureStorage();
      await storage.write(key: 'woo_cart_token', value: token);
      FFAppState().update(() => FFAppState().cartToken = token);
    }
    final itemCount = cartItemQuantitySum(
      (jsonDecode(response.body) as Map<String, dynamic>)['items'] as List?,
    );
    FFAppState().update(() => FFAppState().cartBadgeCount = itemCount);
    return true;
  } catch (_) {
    return false;
  }
}
