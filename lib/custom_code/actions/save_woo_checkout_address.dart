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
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:country_picker/country_picker.dart';
import '/flutter_flow/flutter_flow_util.dart';

Future<bool> saveWooCheckoutAddress(
  BuildContext context,
  String token,
  String fullName,
  String email,
  String phone,
  String country,
  String address1,
  String address2,
  String city,
  String state,
  String postcode,
) async {
  final bearer = token.trim();
  final countryInput = country.trim();
  String? countryCode;
  if (RegExp(r'^[A-Za-z]{2}$').hasMatch(countryInput)) {
    countryCode = countryInput.toUpperCase();
  } else {
    for (final item in CountryService().getAll()) {
      if (item.name.trim().toLowerCase() == countryInput.toLowerCase()) {
        countryCode = item.countryCode.toUpperCase();
        break;
      }
    }
  }
  if (bearer.isEmpty) {
    FFAppState().update(() {
      FFAppState().saveAddressError =
          'Your session has expired. Sign in again.';
    });
    return false;
  }
  if (countryCode == null || countryCode.isEmpty) {
    FFAppState().update(() {
      FFAppState().saveAddressError =
          'Select a supported country before saving your address.';
    });
    return false;
  }
  if (fullName.trim().isEmpty ||
      email.trim().isEmpty ||
      phone.trim().isEmpty ||
      country.trim().isEmpty ||
      address1.trim().isEmpty ||
      city.trim().isEmpty ||
      state.trim().isEmpty ||
      postcode.trim().isEmpty) {
    FFAppState().update(() {
      FFAppState().saveAddressError = 'Complete all required address fields.';
    });
    return false;
  }

  String responseMessage(http.Response response) {
    try {
      final decoded = jsonDecode(response.body);
      if (decoded is Map) {
        final message =
            (decoded['message'] ?? decoded['error'] ?? '').toString();
        if (message.trim().isNotEmpty) return message.trim();
      }
    } catch (_) {}
    final body = response.body.trim();
    return body.isEmpty ? 'The server returned an empty response.' : body;
  }

  try {
    final profileResponse = await http.post(
      Uri.parse('https://opticsuit.com/wp-json/opticsuit/v1/update-profile'),
      headers: {
        'Authorization': 'Bearer $bearer',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'full_name': fullName.trim(),
        'email': email.trim(),
        'billing_phone': phone.trim(),
        'date_of_birth': '',
      }),
    );
    dynamic profileBody;
    try {
      profileBody = jsonDecode(profileResponse.body);
    } catch (_) {
      profileBody = null;
    }
    if (profileResponse.statusCode < 200 ||
        profileResponse.statusCode >= 300 ||
        profileBody is! Map ||
        profileBody['success'] != true) {
      final message = responseMessage(profileResponse);
      FFAppState().update(() {
        FFAppState().saveAddressError =
            'Profile update failed (HTTP ${profileResponse.statusCode}): $message';
      });
      return false;
    }

    final addressResponse = await http.put(
      Uri.parse('https://opticsuit.com/wp-json/opticsuit/v1/shipping-address'),
      headers: {
        'Authorization': 'Bearer $bearer',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'full_name': fullName.trim(),
        'phone': phone.trim(),
        'country': countryCode,
        'address_1': address1.trim(),
        'address_2': address2.trim(),
        'city': city.trim(),
        'state': state.trim(),
        'postcode': postcode.trim(),
      }),
    );
    dynamic addressBody;
    try {
      addressBody = jsonDecode(addressResponse.body);
    } catch (_) {
      addressBody = null;
    }
    if (addressResponse.statusCode < 200 ||
        addressResponse.statusCode >= 300 ||
        addressBody is! Map ||
        addressBody['success'] != true) {
      final message = responseMessage(addressResponse);
      FFAppState().update(() {
        FFAppState().saveAddressError =
            'Shipping address update failed (HTTP ${addressResponse.statusCode}): $message';
      });
      return false;
    }

    FFAppState().update(() {
      FFAppState().wooCustomerEmail = email.trim();
      FFAppState().saveAddressError = '';
    });
    return true;
  } catch (error) {
    if (kDebugMode) {
      debugPrint('WooCommerce profile/shipping address save failed: $error');
    }
    FFAppState().update(() {
      FFAppState().saveAddressError =
          'Address save request failed: ${error.toString()}';
    });
    return false;
  }
}
