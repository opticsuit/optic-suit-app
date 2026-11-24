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
import 'package:flutter/foundation.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';

Future<bool> saveSessionAddress(
  BuildContext context,
  String type,
  String fullName,
  String mobile,
  String phoneCountryCode,
  String country,
  String house,
  String street,
  String landmark,
  String city,
  String state,
  String pinCode,
  bool isDefault,
  String addressId,
) async {
  try {
    return await _saveSessionAddress(
      type,
      fullName,
      mobile,
      phoneCountryCode,
      country,
      house,
      street,
      landmark,
      city,
      state,
      pinCode,
      isDefault,
      addressId,
    );
  } catch (error) {
    debugPrint(
        'Save Address diagnostic: saveSessionAddress caught error: $error');
    try {
      FFAppState().saveAddressError =
          'Address could not be saved: ${error.toString()}';
    } catch (_) {}
    return false;
  }
}

Future<bool> _saveSessionAddress(
  String type,
  String fullName,
  String mobile,
  String phoneCountryCode,
  String country,
  String house,
  String street,
  String landmark,
  String city,
  String state,
  String pinCode,
  bool isDefault,
  String addressId,
) async {
  FFAppState().saveAddressError = '';
  final requiredFields = <String, String>{
    'address type': type,
    'full name': fullName,
    'mobile number': mobile,
    'phone country code': phoneCountryCode,
    'country': country,
    'house or building': house,
    'street or area': street,
    'city': city,
    'state': state,
    'PIN code': pinCode,
  };
  for (final field in requiredFields.entries) {
    if (field.value.trim().isEmpty) {
      FFAppState().saveAddressError = 'Enter or select your ${field.key}.';
      return false;
    }
  }
  if (!RegExp(r'^\+?[0-9][0-9 ()-]{6,18}[0-9]$').hasMatch(mobile.trim())) {
    FFAppState().saveAddressError = 'Enter a valid mobile number.';
    return false;
  }
  if (!RegExp(r'^[0-9]{6}$').hasMatch(pinCode.trim())) {
    FFAppState().saveAddressError = 'Enter a valid 6-digit PIN code.';
    return false;
  }
  final addresses = FFAppState().addresses;
  if (addresses.any((address) => address.id.trim().isEmpty)) {
    FFAppState().saveAddressError =
        'An existing address has invalid data. Please refresh and try again.';
    return false;
  }
  final index = addressId.isEmpty
      ? -1
      : addresses.indexWhere((address) => address.id == addressId);
  if (addressId.isNotEmpty && index < 0) {
    FFAppState().saveAddressError =
        'This address is no longer available. Please return and try again.';
    return false;
  }
  final id = index >= 0
      ? addresses[index].id
      : 'local-${DateTime.now().microsecondsSinceEpoch}';
  if (index < 0 && addresses.any((address) => address.id == id)) {
    FFAppState().saveAddressError =
        'Could not create a unique address record. Please try again.';
    return false;
  }
  final markDefault =
      isDefault || !addresses.any((address) => address.isDefault);
  final defaultId = markDefault
      ? id
      : addresses.firstWhere((address) => address.isDefault).id;
  final saved = AddressDataStruct(
    id: id,
    type: type.trim(),
    fullName: fullName.trim(),
    mobile: mobile.trim(),
    phoneCountryCode: phoneCountryCode.trim(),
    country: country.trim(),
    house: house.trim(),
    street: street.trim(),
    landmark: landmark.trim(),
    city: city.trim(),
    state: state.trim(),
    pinCode: pinCode.trim(),
    isDefault: markDefault,
  );
  debugPrint('Save Address diagnostic: writing address id=$id');
  FFAppState().update(() {
    for (final address in FFAppState().addresses) {
      address.isDefault = address.id == defaultId;
    }
    if (index >= 0) {
      FFAppState().addresses[index] = saved;
    } else {
      FFAppState().addresses.add(saved);
    }
    FFAppState().selectedAddressId = id;
  });
  debugPrint('Save Address diagnostic: address state update completed id=$id');
  final matchingAddresses =
      FFAppState().addresses.where((address) => address.id == id).toList();
  if (matchingAddresses.length != 1) {
    FFAppState().saveAddressError =
        'Address update did not complete correctly. Please try again.';
    return false;
  }
  FFAppState().saveAddressError = '';
  return true;
}
