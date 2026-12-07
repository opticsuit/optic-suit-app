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
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

bool _wooAddCartItemInProgress = false;

Future<bool> wooAddCartItem(
  BuildContext context,
  int productId,
  int quantity,
  String cartToken,
  bool navigateToCart,
  String lensType,
  String lensBrand,
  String lensPackage,
  String prescriptionMethod,
  String rightSph,
  String rightCyl,
  String rightAxis,
  String rightAdd,
  String leftSph,
  String leftCyl,
  String leftAxis,
  String leftAdd,
  String pd,
  String prescriptionFileId,
) async {
  if (_wooAddCartItemInProgress) return false;
  _wooAddCartItemInProgress = true;
  try {
    var token = (await const FlutterSecureStorage().read(key: 'woo_cart_token'))
            ?.trim() ??
        '';
    if (token.isEmpty) token = cartToken.trim();
    if (productId <= 0 || quantity <= 0) {
      _showCartMessage(
          context, 'Could not add item: invalid product or quantity.',
          isError: true);
      return false;
    }

    // Fetch a fresh Store API nonce and cart token before every mutation.
    final cartResponse = await http.get(
      Uri.parse('https://opticsuit.com/wp-json/wc/store/v1/cart'),
      headers: token.isEmpty ? {} : {'Cart-Token': token},
    );
    if (cartResponse.statusCode < 200 || cartResponse.statusCode >= 300) {
      _showCartMessage(
        context,
        'Could not load cart (${cartResponse.statusCode}): ${_cartErrorMessage(cartResponse.body)}',
        isError: true,
      );
      return false;
    }
    final responseHeaders = cartResponse.headers;
    token = responseHeaders['cart-token']?.trim().isNotEmpty == true
        ? responseHeaders['cart-token']!.trim()
        : token;
    final nonce = (responseHeaders['nonce'] ??
            responseHeaders['x-wc-store-api-nonce'] ??
            '')
        .trim();
    if (token.isEmpty || nonce.isEmpty) {
      _showCartMessage(
          context, 'Could not initialize cart security. Please try again.',
          isError: true);
      return false;
    }
    const storage = FlutterSecureStorage();
    await storage.write(key: 'woo_cart_token', value: token);
    FFAppState().update(() => FFAppState().cartToken = token);

    final body = <String, dynamic>{'id': productId, 'quantity': quantity};
    final metadata = <String, String>{
      'lens_type': lensType,
      'lens_brand': lensBrand,
      'lens_package': lensPackage,
      'prescription_method': prescriptionMethod,
      'Right SPH': rightSph,
      'Right CYL': rightCyl,
      'Right Axis': rightAxis,
      'Right ADD': rightAdd,
      'Left SPH': leftSph,
      'Left CYL': leftCyl,
      'Left Axis': leftAxis,
      'Left ADD': leftAdd,
      'PD': pd,
      'prescription_file_id': prescriptionFileId,
    };
    metadata.forEach((key, value) {
      if (value.trim().isNotEmpty) body[key] = value;
    });

    final response = await http.post(
      Uri.parse('https://opticsuit.com/wp-json/wc/store/v1/cart/add-item'),
      headers: {
        'Cart-Token': token,
        'Nonce': nonce,
        'Content-Type': 'application/json',
      },
      body: jsonEncode(body),
    );
    final postResponseToken = response.headers['cart-token']?.trim();
    debugPrint(
      'Woo add-item diagnostics: requested_product_id=$productId, '
      'quantity=$quantity, status=${response.statusCode}, '
      'response_token_present=${postResponseToken?.isNotEmpty == true}, '
      'response_token_matches_request=${postResponseToken == null || postResponseToken.isEmpty ? 'not_returned' : postResponseToken == token}, '
      'response_product_ids=${_cartProductIds(response.body)}',
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      _showCartMessage(
        context,
        'Could not add item (${response.statusCode}): ${_cartErrorMessage(response.body)}',
        isError: true,
      );
      return false;
    }
    if (postResponseToken != null && postResponseToken.isNotEmpty)
      token = postResponseToken;
    await storage.write(key: 'woo_cart_token', value: token);
    FFAppState().update(() => FFAppState().cartToken = token);
    final postResponseBody = _safeDecode(response.body);
    final postResponseItems =
        postResponseBody is Map ? postResponseBody['items'] : null;
    if (postResponseItems is List) {
      final itemCount = cartItemQuantitySum(postResponseItems);
      FFAppState().update(() => FFAppState().cartBadgeCount = itemCount);
    }

    try {
      final refreshedCart = await http.get(
        Uri.parse('https://opticsuit.com/wp-json/wc/store/v1/cart'),
        headers: {'Cart-Token': token},
      );
      debugPrint(
        'Woo cart refresh diagnostics: status=${refreshedCart.statusCode}, '
        'request_uses_post_token=true, '
        'response_token_present=${refreshedCart.headers['cart-token']?.trim().isNotEmpty == true}, '
        'response_product_ids=${_cartProductIds(refreshedCart.body)}, '
        'item_count=${_cartItemCount(refreshedCart.body)}',
      );
      if (refreshedCart.statusCode >= 200 && refreshedCart.statusCode < 300) {
        final refreshedToken = refreshedCart.headers['cart-token']?.trim();
        if (refreshedToken != null && refreshedToken.isNotEmpty)
          token = refreshedToken;
        await storage.write(key: 'woo_cart_token', value: token);
        final refreshedCartBody = _safeDecode(refreshedCart.body);
        final refreshedItems =
            refreshedCartBody is Map ? refreshedCartBody['items'] : null;
        if (postResponseItems is! List && refreshedItems is List) {
          final itemCount = cartItemQuantitySum(refreshedItems);
          FFAppState().update(() => FFAppState().cartBadgeCount = itemCount);
        }
        // TEMP DEBUG: remove after verifying Store API lens pricing.
        for (final item
            in refreshedItems is List ? refreshedItems : <dynamic>[]) {
          if (item is! Map<String, dynamic>) continue;
          final totals = item['totals'];
          final itemData = item['item_data'];
          debugPrint(
            'Cart item pricing: '
            'product_id=${item['id']}, '
            'name=${item['name']}, '
            'line_total=${totals is Map ? totals['line_total'] : null}, '
            'line_total_tax=${totals is Map ? totals['line_total_tax'] : null}, '
            'lens_brand=${item['lens_brand'] ?? (itemData is Map ? itemData['lens_brand'] : null)}, '
            'lens_type=${item['lens_type'] ?? (itemData is Map ? itemData['lens_type'] : null)}, '
            'lens_package=${item['lens_package'] ?? (itemData is Map ? itemData['lens_package'] : null)}',
          );
        }

        FFAppState().update(() => FFAppState().cartToken = token);
      }
    } catch (error) {
      debugPrint('Woo cart refresh skipped after add success: $error');
    }
    _showCartMessage(context, 'Added to cart.');
    if (navigateToCart && context.mounted) {
      GoRouter.of(context).push('/my-cart');
    }
    return true;
  } catch (error) {
    _showCartMessage(context, 'Could not add item: $error', isError: true);
    return false;
  } finally {
    _wooAddCartItemInProgress = false;
  }
}

String _cartErrorMessage(String body) {
  final decoded = _safeDecode(body);
  if (decoded is Map<String, dynamic>) {
    return (decoded['message'] ?? decoded['code'] ?? body).toString();
  }
  return body;
}

dynamic _safeDecode(String body) {
  if (body.trim().isEmpty) return null;
  try {
    return jsonDecode(body);
  } catch (_) {
    return null;
  }
}

List<String> _cartProductIds(String body) {
  final decoded = _safeDecode(body);
  if (decoded is! Map) return [];
  final items = decoded['items'];
  if (items is! List) return [];
  return items
      .whereType<Map>()
      .map((item) =>
          'id=${item['id']},product_id=${item['product_id']},variation_id=${item['variation_id']}')
      .toList();
}

int _cartItemCount(String body) {
  final decoded = _safeDecode(body);
  if (decoded is! Map || decoded['items'] is! List) return 0;
  return (decoded['items'] as List).length;
}

void _showCartMessage(
  BuildContext context,
  String message, {
  bool isError = false,
}) {
  if (!context.mounted) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
}
