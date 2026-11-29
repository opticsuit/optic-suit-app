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

dynamic normalizeWooOrderJson(dynamic order) {
  if (order is! Map) return order;
  final normalized = Map<String, dynamic>.from(order);
  normalized['date_created'] =
      (normalized['date_created'] ?? normalized['date'] ?? '').toString();
  normalized['payment_method_title'] =
      (normalized['payment_method_title'] ?? normalized['payment'] ?? '')
          .toString();
  normalized['currency_symbol'] =
      (normalized['currency_symbol'] ?? '₹').toString();
  final shipping = normalized['shipping'] is Map
      ? Map<String, dynamic>.from(normalized['shipping'])
      : <String, dynamic>{};
  for (final field in [
    'first_name',
    'last_name',
    'address_1',
    'address_2',
    'city',
    'state',
    'postcode',
    'country',
  ]) {
    shipping[field] = (shipping[field] ?? '').toString();
  }
  normalized['shipping'] = shipping;
  for (final field in [
    'number',
    'date_created',
    'status',
    'total',
    'currency_symbol',
    'payment_method_title',
    'date',
    'payment',
    'shipping_total',
    'fees_total',
    'discount_total',
    'tax_total',
  ]) {
    normalized[field] = (normalized[field] ?? '').toString();
  }
  normalized['id'] = int.tryParse(normalized['id']?.toString() ?? '') ?? 0;
  normalized['canReturn'] =
      wooJsonBool(normalized['canReturn'] ?? normalized['can_return']);
  normalized['canClaim'] =
      wooJsonBool(normalized['canClaim'] ?? normalized['can_claim']);

  final items = normalized['items'] ?? normalized['line_items'] ?? [];
  if (items is List) {
    normalized['items'] = items.map((item) {
      if (item is! Map) return item;
      final normalizedItem = Map<String, dynamic>.from(item);
      final meta = normalizedItem['meta_data'] is List
          ? (normalizedItem['meta_data'] as List)
          : [];
      for (final entry in meta) {
        if (entry is! Map) continue;
        final key = (entry['key']?.toString() ?? '').toLowerCase();
        final value = entry['value']?.toString() ?? '';
        if (key.contains('brand') &&
            (normalizedItem['brand'] ?? '').toString().isEmpty) {
          normalizedItem['brand'] = value;
        }
        if ((key.contains('lens') || key.contains('package')) &&
            (normalizedItem['lens_type'] ?? '').toString().isEmpty) {
          normalizedItem['lens_type'] = value;
        }
      }
      for (final field in [
        'name',
        'price',
        'image',
        'price_incl_tax',
        'unit_price_incl_tax'
      ]) {
        normalizedItem[field] = (normalizedItem[field] ?? '').toString();
      }
      normalizedItem['brand'] = (normalizedItem['brand'] ?? '').toString();
      normalizedItem['lens_type'] =
          (normalizedItem['lens_type'] ?? '').toString();
      normalizedItem['qty'] = int.tryParse(
              (normalizedItem['qty'] ?? normalizedItem['quantity'])
                      ?.toString() ??
                  '') ??
          0;
      normalizedItem['itemId'] = int.tryParse(
              (normalizedItem['itemId'] ?? normalizedItem['item_id'])
                      ?.toString() ??
                  '') ??
          0;
      normalizedItem['productId'] = int.tryParse(
              (normalizedItem['product_id'] ?? normalizedItem['productId'])
                      ?.toString() ??
                  '') ??
          0;
      normalizedItem['returnEligible'] = wooJsonBool(
          normalizedItem['returnEligible'] ??
              normalizedItem['return_eligible']);
      return normalizedItem;
    }).toList();
  }
  normalized['line_items'] = (normalized['items'] as List).map((item) {
    if (item is! Map) return item;
    return <String, dynamic>{
      'name': item['name'] ?? '',
      'quantity': item['qty'] ?? 0,
      'price': item['price'] ?? '',
      'total': item['price_incl_tax'] ?? '',
      'image': <String, dynamic>{'src': item['image'] ?? ''},
      'itemId': item['itemId'] ?? 0,
      'productId': item['productId'] ?? 0,
      'returnEligible': item['returnEligible'] ?? false,
    };
  }).toList();
  return normalized;
}
