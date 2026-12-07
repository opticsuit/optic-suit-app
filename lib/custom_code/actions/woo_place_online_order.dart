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

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import '/flutter_flow/flutter_flow_util.dart';

dynamic _redactOnlineCheckoutValue(dynamic value,
    [String key = '', List<String> sensitive = const []]) {
  final normalized = key.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
  if (normalized.contains('email') ||
      normalized.contains('phone') ||
      normalized.contains('address') ||
      normalized.contains('token') ||
      normalized.contains('nonce') ||
      normalized.contains('password')) return '[REDACTED]';
  if (value is Map)
    return value.map((key, item) => MapEntry(key.toString(),
        _redactOnlineCheckoutValue(item, key.toString(), sensitive)));
  if (value is List)
    return value
        .map((item) => _redactOnlineCheckoutValue(item, '', sensitive))
        .toList();
  if (value is String) {
    var safe = value.replaceAll(
        RegExp(r'[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}', caseSensitive: false),
        '[REDACTED]');
    for (final secret in sensitive.where((item) => item.isNotEmpty)) {
      safe = safe.replaceAll(secret, '[REDACTED]');
    }
    return safe;
  }
  return value;
}

Future<String> wooPlaceOnlineOrder(
  BuildContext context,
  String fullName,
  String email,
  String phone,
  String address1,
  String address2,
  String city,
  String state,
  String postcode,
  String country,
) async {
  final parts = fullName.trim().split(RegExp(r'\s+'));
  final firstName = parts.isEmpty ? '' : parts.first;
  final lastName = parts.length > 1 ? parts.skip(1).join(' ') : '';
  if (firstName.isEmpty ||
      email.trim().isEmpty ||
      phone.trim().isEmpty ||
      address1.trim().isEmpty ||
      city.trim().isEmpty ||
      state.trim().isEmpty ||
      postcode.trim().isEmpty ||
      country.trim().isEmpty) {
    return jsonEncode({
      'success': false,
      'message':
          'Complete your delivery address and account email before placing the order.'
    });
  }

  try {
    const storage = FlutterSecureStorage();
    var token = (await storage.read(key: 'woo_cart_token'))?.trim() ?? '';
    if (token.isEmpty) token = FFAppState().cartToken.trim();
    final cartResponse = await http.get(
      Uri.parse('https://opticsuit.com/wp-json/wc/store/v1/cart'),
      headers: token.isEmpty ? {} : {'Cart-Token': token},
    );
    if (cartResponse.statusCode < 200 || cartResponse.statusCode >= 300)
      return jsonEncode({
        'success': false,
        'message':
            'Unable to refresh your cart (${cartResponse.statusCode}). Please try again.'
      });
    final latestToken = cartResponse.headers['cart-token']?.trim();
    if (latestToken != null && latestToken.isNotEmpty) token = latestToken;
    final nonce = (cartResponse.headers['nonce'] ??
            cartResponse.headers['x-wc-store-api-nonce'] ??
            '')
        .trim();
    final cart = jsonDecode(cartResponse.body);
    final items = cart is Map ? cart['items'] : null;
    if (token.isEmpty || nonce.isEmpty)
      return jsonEncode({
        'success': false,
        'message': 'Cart security could not be refreshed. Please try again.'
      });
    if (items is! List || items.isEmpty)
      return jsonEncode({'success': false, 'message': 'Your cart is empty.'});
    final methods = cart is Map ? cart['payment_methods'] : null;
    if (methods is List &&
        !methods.map((value) => value.toString()).contains('razorpay'))
      return jsonEncode({
        'success': false,
        'message': 'Online payment is currently unavailable for this cart.'
      });
    await storage.write(key: 'woo_cart_token', value: token);
    FFAppState().update(() => FFAppState().cartToken = token);

    final billing = <String, String>{
      'first_name': firstName,
      'last_name': lastName,
      'company': '',
      'address_1': address1.trim(),
      'address_2': address2.trim(),
      'city': city.trim(),
      'state': state.trim(),
      'postcode': postcode.trim(),
      'country': country.trim().toUpperCase(),
      'phone': phone.trim(),
      'email': email.trim(),
    };
    final shipping = <String, String>{
      'first_name': firstName,
      'last_name': lastName,
      'company': '',
      'address_1': address1.trim(),
      'address_2': address2.trim(),
      'city': city.trim(),
      'state': state.trim(),
      'postcode': postcode.trim(),
      'country': country.trim().toUpperCase(),
      'phone': phone.trim(),
    };
    final response = await http.post(
      Uri.parse('https://opticsuit.com/wp-json/wc/store/v1/checkout'),
      headers: {
        'Cart-Token': token,
        'Nonce': nonce,
        'Content-Type': 'application/json'
      },
      body: jsonEncode({
        'payment_method': 'razorpay',
        'billing_address': billing,
        'shipping_address': shipping
      }),
    );
    dynamic decoded;
    try {
      decoded = jsonDecode(response.body);
    } catch (_) {
      decoded = null;
    }
    final body = decoded is Map ? decoded : <String, dynamic>{};
    final orderId = body['order_id'];
    final validId = orderId is int
        ? orderId > 0
        : orderId is String && (int.tryParse(orderId.trim()) ?? 0) > 0;
    final paymentResult = body['payment_result'];
    final redirectUrl = paymentResult is Map
        ? (paymentResult['redirect_url'] ?? '').toString()
        : '';
    if (response.statusCode < 200 ||
        response.statusCode >= 300 ||
        !validId ||
        redirectUrl.isEmpty) {
      final sensitive = [
        email,
        phone,
        address1,
        address2,
        city,
        state,
        postcode,
        fullName,
        token,
        nonce
      ];
      final safeBody = _redactOnlineCheckoutValue(body, '', sensitive);
      assert(() {
        debugPrint('[Woo online checkout diagnostic] ${jsonEncode({
              'status_code': response.statusCode,
              'response_body': safeBody,
              'request_payment_method': 'razorpay'
            })}');
        return true;
      }());
      return jsonEncode({
        'success': false,
        'message': (body['message'] ??
                'WooCommerce did not provide a payment redirect.')
            .toString()
      });
    }
    return jsonEncode({
      'success': true,
      'order_id': orderId.toString(),
      'order_key': body['order_key'] ?? '',
      'status': body['status'] ?? '',
      'payment_result': {'redirect_url': redirectUrl},
    });
  } catch (_) {
    return jsonEncode({
      'success': false,
      'message':
          'Checkout could not reach WooCommerce. Your cart has been kept; please try again.'
    });
  }
}
