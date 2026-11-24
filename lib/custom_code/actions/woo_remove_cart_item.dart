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
import '/flutter_flow/flutter_flow_util.dart';

Future<bool> wooRemoveCartItem(
  BuildContext context,
  String key,
  String cartToken,
) async {
  try {
    var token = cartToken.trim();
    if (token.isEmpty) {
      token = (await const FlutterSecureStorage().read(key: 'woo_cart_token'))
              ?.trim() ??
          '';
    }
    final cartResponse = await http.get(
      Uri.parse('https://opticsuit.com/wp-json/wc/store/v1/cart'),
      headers: token.isEmpty ? {} : {'Cart-Token': token},
    );
    if (cartResponse.statusCode < 200 || cartResponse.statusCode >= 300)
      return false;

    final responseHeaders = cartResponse.headers;
    final responseToken = responseHeaders['cart-token']?.trim();
    if (responseToken != null && responseToken.isNotEmpty)
      token = responseToken;
    final nonce = (responseHeaders['nonce'] ??
            responseHeaders['x-wc-store-api-nonce'] ??
            '')
        .trim();
    if (token.isEmpty || nonce.isEmpty) return false;

    final storage = const FlutterSecureStorage();
    await storage.write(key: 'woo_cart_token', value: token);
    FFAppState().update(() => FFAppState().cartToken = token);

    final response = await http.post(
      Uri.parse('https://opticsuit.com/wp-json/wc/store/v1/cart/remove-item'),
      headers: {
        'Cart-Token': token,
        'Nonce': nonce,
        'Content-Type': 'application/json',
      },
      body: '{"key":"$key"}',
    );
    if (response.statusCode < 200 || response.statusCode >= 300) return false;

    final updatedToken = response.headers['cart-token']?.trim();
    if (updatedToken != null && updatedToken.isNotEmpty) {
      await storage.write(key: 'woo_cart_token', value: updatedToken);
      FFAppState().update(() => FFAppState().cartToken = updatedToken);
    }
    return true;
  } catch (_) {
    return false;
  }
}
