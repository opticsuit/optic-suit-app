import 'dart:convert';
import 'dart:typed_data';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Color, DateTimeRange;
// Redundant when the data-type schema export already re-exports it.
// ignore: unnecessary_import
import 'package:from_css_color/from_css_color.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class WooCommerceProductsCall {
  static Future<ApiCallResponse> call({
    String? perPage = '100',
    String? page = '1',
    String? category = '',
    String? exclude = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'WooCommerce Products',
      apiUrl: 'https://opticsuit.com/wp-json/wc/store/v1/products',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'per_page': "${perPage}",
        'page': "${page}",
        'category': "${category}",
        'exclude': "${exclude}",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? productsList(dynamic response) => getJsonField(
        response,
        r'''$''',
        true,
      ) as List?;
  static List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? image(dynamic response) => (getJsonField(
        response,
        r'''$[:].images[0].src''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? price(dynamic response) => (getJsonField(
        response,
        r'''$[:].prices.price''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List? categories(dynamic response) => getJsonField(
        response,
        r'''$[:].categories''',
        true,
      ) as List?;
  static List? brands(dynamic response) => getJsonField(
        response,
        r'''$[:].brands''',
        true,
      ) as List?;
}

class ProductDetailsCall {
  static Future<ApiCallResponse> call({
    int? id,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'ProductDetails',
      apiUrl: 'https://opticsuit.com/wp-json/wc/store/v1/products/${id}',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List<int>? id(dynamic response) => (getJsonField(
        response,
        r'''$[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? description(dynamic response) => (getJsonField(
        response,
        r'''$[:].description''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? shortDescription(dynamic response) => (getJsonField(
        response,
        r'''$[:].short_description''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? price(dynamic response) => (getJsonField(
        response,
        r'''$[:].prices.price''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? regularPrice(dynamic response) => (getJsonField(
        response,
        r'''$[:].prices.regular_price''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? currencySymbol(dynamic response) => (getJsonField(
        response,
        r'''$[:].prices.currency_symbol''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? rating(dynamic response) => (getJsonField(
        response,
        r'''$[:].average_rating''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<int>? reviewCount(dynamic response) => (getJsonField(
        response,
        r'''$[:].review_count''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List? images(dynamic response) => getJsonField(
        response,
        r'''$[:].images''',
        true,
      ) as List?;
  static List? brands(dynamic response) => getJsonField(
        response,
        r'''$[:].brands''',
        true,
      ) as List?;
  static List? attributes(dynamic response) => getJsonField(
        response,
        r'''$[:].attributes''',
        true,
      ) as List?;
  static List? categories(dynamic response) => getJsonField(
        response,
        r'''$[:].categories''',
        true,
      ) as List?;
  static int? firstCategoryId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.categories[0].id''',
      ));
  static List<bool>? inStock(dynamic response) => (getJsonField(
        response,
        r'''$[:].is_in_stock''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
  static List<String>? stockText(dynamic response) => (getJsonField(
        response,
        r'''$[:].stock_availability.text''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<bool>? onSale(dynamic response) => (getJsonField(
        response,
        r'''$[:].on_sale''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
  static List<String>? sku(dynamic response) => (getJsonField(
        response,
        r'''$[:].sku''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static int? stockQuantity(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.stock_quantity''',
      ));
  static bool? managingStock(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.manage_stock''',
      ));
}

class WooCommerceRelatedProductsCall {
  static Future<ApiCallResponse> call({
    String? id = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'WooCommerce Related Products',
      apiUrl: 'https://opticsuit.com/wp-json/wc/store/v1/products',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'related': "${id}",
        'per_page': "8",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? productsList(dynamic response) => getJsonField(
        response,
        r'''$''',
        true,
      ) as List?;
}

class GetCartCall {
  static Future<ApiCallResponse> call({
    String? cartToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'GetCart',
      apiUrl: 'https://opticsuit.com/wp-json/wc/store/v1/cart',
      callType: ApiCallType.GET,
      headers: {
        'Cart-Token': '${cartToken}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? items(dynamic response) => getJsonField(
        response,
        r'''$.items''',
        true,
      ) as List?;
  static List<String>? productNames(dynamic response) => (getJsonField(
        response,
        r'''$.items[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? images(dynamic response) => (getJsonField(
        response,
        r'''$.items[:].images[:].src''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<int>? quantities(dynamic response) => (getJsonField(
        response,
        r'''$.items[:].quantity''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<String>? prices(dynamic response) => (getJsonField(
        response,
        r'''$.items[:].prices.price''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static dynamic? totals(dynamic response) => getJsonField(
        response,
        r'''$.totals''',
      );
  static String? totalPrice(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.totals.total_price''',
      ));
  static String? subtotal(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.totals.total_items''',
      ));
  static String? deliveryCharge(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.totals.total_shipping''',
      ));
  static String? discount(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.totals.total_discount''',
      ));
  static String? currencySymbol(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.totals.currency_symbol''',
      ));
  static int? currencyMinorUnit(dynamic response) =>
      castToType<int>(getJsonField(
        response,
        r'''$.totals.currency_minor_unit''',
      ));
  static int? totalItems(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.items_count''',
      ));
  static String? totalFees(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.totals.total_fees''',
      ));
  static String? totalTax(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.totals.total_tax''',
      ));
  static String? errorCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.code''',
      ));
  static String? errorMessage(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class AddToCartCall {
  static Future<ApiCallResponse> call({
    int? id,
    int? quantity,
    String? cartToken = '',
    String? nonce = '',
  }) async {
    final ffApiRequestBody = '''
{"id": ${id}, "quantity": ${quantity}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AddToCart',
      apiUrl: 'https://opticsuit.com/wp-json/wc/store/v1/cart/add-item',
      callType: ApiCallType.POST,
      headers: {
        'Cart-Token': '${cartToken}',
        'Nonce': '${nonce}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? items(dynamic response) => getJsonField(
        response,
        r'''$.items''',
        true,
      ) as List?;
  static String? totalPrice(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.totals.total_price''',
      ));
}

class UpdateCartItemCall {
  static Future<ApiCallResponse> call({
    String? key = '',
    int? quantity,
    String? cartToken = '',
  }) async {
    final ffApiRequestBody = '''
{"key": ${key == null ? 'null' : '"${escapeStringForJson(key)}"'}, "quantity": ${quantity}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateCartItem',
      apiUrl: 'https://opticsuit.com/wp-json/wc/store/v1/cart/update-item',
      callType: ApiCallType.POST,
      headers: {
        'Cart-Token': '${cartToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class WooRegisterCall {
  static Future<ApiCallResponse> call({
    String? fullName = '',
    String? email = '',
    String? password = '',
  }) async {
    final ffApiRequestBody = '''
{"full_name": ${fullName == null ? 'null' : '"${escapeStringForJson(fullName)}"'}, "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'}, "password": ${password == null ? 'null' : '"${escapeStringForJson(password)}"'}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'WooRegister',
      apiUrl: 'https://opticsuit.com/wp-json/opticsuit/v1/register',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  static String? code(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.code''',
      ));
}

class WooLoginCall {
  static Future<ApiCallResponse> call({
    String? username = '',
    String? password = '',
  }) async {
    final ffApiRequestBody = '''
{"username": ${username == null ? 'null' : '"${escapeStringForJson(username)}"'}, "password": ${password == null ? 'null' : '"${escapeStringForJson(password)}"'}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'WooLogin',
      apiUrl: 'https://opticsuit.com/wp-json/jwt-auth/v1/token',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? token(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.token''',
      ));
  static String? userEmail(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user_email''',
      ));
  static String? userNicename(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.user_nicename''',
      ));
  static String? userDisplayName(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.user_display_name''',
      ));
  static String? code(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.code''',
      ));
  static String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class WooGetProfileCall {
  static Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'WooGetProfile',
      apiUrl: 'https://opticsuit.com/wp-json/opticsuit/v1/my-profile',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static int? customerId(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.customer_id''',
      ));
  static dynamic fullName(dynamic response) => getJsonField(
        response,
        r'''$.full_name''',
      );
  static dynamic firstName(dynamic response) => getJsonField(
        response,
        r'''$.first_name''',
      );
  static dynamic lastName(dynamic response) => getJsonField(
        response,
        r'''$.last_name''',
      );
  static dynamic email(dynamic response) => getJsonField(
        response,
        r'''$.email''',
      );
  static dynamic billingPhone(dynamic response) => getJsonField(
        response,
        r'''$.billing_phone''',
      );
  static dynamic dateOfBirth(dynamic response) => getJsonField(
        response,
        r'''$.date_of_birth''',
      );
}

class WooUpdateProfileCall {
  static Future<ApiCallResponse> call({
    String? token = '',
    String? fullName = '',
    String? email = '',
    String? billingPhone = '',
    String? dateOfBirth = '',
  }) async {
    final ffApiRequestBody = '''
  {"full_name": ${fullName == null ? 'null' : '"${escapeStringForJson(fullName)}"'}, "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'}, "billing_phone": ${billingPhone == null ? 'null' : '"${escapeStringForJson(billingPhone)}"'}, "date_of_birth": ${dateOfBirth == null ? 'null' : '"${escapeStringForJson(dateOfBirth)}"'}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'WooUpdateProfile',
      apiUrl: 'https://opticsuit.com/wp-json/opticsuit/v1/update-profile',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  static dynamic fullName(dynamic response) => getJsonField(
        response,
        r'''$.full_name''',
      );
  static dynamic firstName(dynamic response) => getJsonField(
        response,
        r'''$.first_name''',
      );
  static dynamic lastName(dynamic response) => getJsonField(
        response,
        r'''$.last_name''',
      );
  static dynamic email(dynamic response) => getJsonField(
        response,
        r'''$.email''',
      );
  static dynamic billingPhone(dynamic response) => getJsonField(
        response,
        r'''$.billing_phone''',
      );
  static dynamic dateOfBirth(dynamic response) => getJsonField(
        response,
        r'''$.date_of_birth''',
      );
}

class GetShippingAddressCall {
  static Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'GetShippingAddress',
      apiUrl: 'https://opticsuit.com/wp-json/opticsuit/v1/shipping-address',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  static String? firstName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.shipping_address.first_name''',
      ));
  static String? lastName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.shipping_address.last_name''',
      ));
  static String? fullName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.shipping_address.full_name''',
      ));
  static String? phone(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.shipping_address.phone''',
      ));
  static String? country(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.shipping_address.country''',
      ));
  static String? address1(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.shipping_address.address_1''',
      ));
  static String? address2(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.shipping_address.address_2''',
      ));
  static String? city(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.shipping_address.city''',
      ));
  static String? state(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.shipping_address.state''',
      ));
  static String? postcode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.shipping_address.postcode''',
      ));
}

class UpdateShippingAddressCall {
  static Future<ApiCallResponse> call({
    String? token = '',
    String? fullName = '',
    String? phone = '',
    String? country = '',
    String? address1 = '',
    String? address2 = '',
    String? city = '',
    String? state = '',
    String? postcode = '',
  }) async {
    final ffApiRequestBody = '''
{"full_name": ${fullName == null ? 'null' : '"${escapeStringForJson(fullName)}"'}, "phone": ${phone == null ? 'null' : '"${escapeStringForJson(phone)}"'}, "country": ${country == null ? 'null' : '"${escapeStringForJson(country)}"'}, "address_1": ${address1 == null ? 'null' : '"${escapeStringForJson(address1)}"'}, "address_2": ${address2 == null ? 'null' : '"${escapeStringForJson(address2)}"'}, "city": ${city == null ? 'null' : '"${escapeStringForJson(city)}"'}, "state": ${state == null ? 'null' : '"${escapeStringForJson(state)}"'}, "postcode": ${postcode == null ? 'null' : '"${escapeStringForJson(postcode)}"'}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateShippingAddress',
      apiUrl: 'https://opticsuit.com/wp-json/opticsuit/v1/shipping-address',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  static dynamic? shippingAddress(dynamic response) => getJsonField(
        response,
        r'''$.shipping_address''',
      );
}

class DeleteShippingAddressCall {
  static Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'DeleteShippingAddress',
      apiUrl: 'https://opticsuit.com/wp-json/opticsuit/v1/shipping-address',
      callType: ApiCallType.DELETE,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class GetLensPricingCall {
  static Future<ApiCallResponse> call({
    String? brand = 'jet',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'GetLensPricing',
      apiUrl: 'https://opticsuit.com/wp-json/opticsuit/v1/lens-pricing',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'brand': "${brand}",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic? pricing(dynamic response) => getJsonField(
        response,
        r'''$.pricing''',
      );
  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static String? currency(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.currency''',
      ));
  static String? brand(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.brand''',
      ));
  static double? singleVisionAntiReflectionRegularPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.pricing.single_vision.anti_reflection.regular_price''',
      ));
  static double? singleVisionAntiReflectionOfferPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.pricing.single_vision.anti_reflection.offer_price''',
      ));
  static dynamic? singleVisionAntiReflectionBadge(dynamic response) =>
      getJsonField(
        response,
        r'''$.pricing.single_vision.anti_reflection.badge''',
      );
  static double? singleVisionBlueCutRegularPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.pricing.single_vision.blue_cut.regular_price''',
      ));
  static double? singleVisionBlueCutOfferPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.pricing.single_vision.blue_cut.offer_price''',
      ));
  static dynamic? singleVisionBlueCutBadge(dynamic response) => getJsonField(
        response,
        r'''$.pricing.single_vision.blue_cut.badge''',
      );
  static double? singleVisionUvRegularPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.pricing.single_vision.uv.regular_price''',
      ));
  static double? singleVisionUvOfferPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.pricing.single_vision.uv.offer_price''',
      ));
  static double? singleVisionSuperRegularPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.pricing.single_vision.super.regular_price''',
      ));
  static double? singleVisionSuperOfferPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.pricing.single_vision.super.offer_price''',
      ));
  static double? progressiveAntiReflectionRegularPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.pricing.progressive.anti_reflection.regular_price''',
      ));
  static double? progressiveAntiReflectionOfferPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.pricing.progressive.anti_reflection.offer_price''',
      ));
  static double? progressiveBlueCutRegularPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.pricing.progressive.blue_cut.regular_price''',
      ));
  static double? progressiveBlueCutOfferPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.pricing.progressive.blue_cut.offer_price''',
      ));
  static double? progressiveExtraWideRegularPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.pricing.progressive.extra_wide.regular_price''',
      ));
  static double? progressiveExtraWideOfferPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.pricing.progressive.extra_wide.offer_price''',
      ));
}

class GetOrdersCall {
  static Future<ApiCallResponse> call({
    String? token = '',
    int? customerId,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'GetOrders',
      apiUrl: 'https://opticsuit.com/wp-json/opticsuit/v1/my-orders',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
      },
      params: {
        'customer_id': customerId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? orders(dynamic response) => getJsonField(
        response,
        r'''$''',
        true,
      ) as List?;
  static String? code(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.code''',
      ));
  static String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  static List<bool>? canReturn(dynamic response) => (getJsonField(
        response,
        r'''$[:].can_return''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
  static List<bool>? canClaim(dynamic response) => (getJsonField(
        response,
        r'''$[:].can_claim''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
  static List<int>? itemIds(dynamic response) => (getJsonField(
        response,
        r'''$.items[:].item_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<bool>? returnEligible(dynamic response) => (getJsonField(
        response,
        r'''$.items[:].return_eligible''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
  static List<String>? priceInclTax(dynamic response) => (getJsonField(
        response,
        r'''$[:].items[:].price_incl_tax''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? unitPriceInclTax(dynamic response) => (getJsonField(
        response,
        r'''$[:].items[:].unit_price_incl_tax''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? shippingTotal(dynamic response) => (getJsonField(
        response,
        r'''$[:].shipping_total''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? feesTotal(dynamic response) => (getJsonField(
        response,
        r'''$[:].fees_total''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? discountTotal(dynamic response) => (getJsonField(
        response,
        r'''$[:].discount_total''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? taxTotal(dynamic response) => (getJsonField(
        response,
        r'''$[:].tax_total''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class ReturnRequestCall {
  static Future<ApiCallResponse> call({
    String? token = '',
    int? orderId,
    String? type = '',
    List<int>? itemIdsList,
    String? reason = '',
    String? details = '',
  }) async {
    final itemIds = _serializeList(itemIdsList);

    final ffApiRequestBody = '''
{"order_id": ${orderId}, "type": ${type == null ? 'null' : '"${escapeStringForJson(type)}"'}, "item_ids": ${itemIds}, "reason": ${reason == null ? 'null' : '"${escapeStringForJson(reason)}"'}, "details": ${details == null ? 'null' : '"${escapeStringForJson(details)}"'}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'ReturnRequest',
      apiUrl: 'https://opticsuit.com/wp-json/opticsuit/v1/return-request',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  static String? code(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.code''',
      ));
}

class SupportClaimCall {
  static Future<ApiCallResponse> call({
    String? token = '',
    int? orderId,
    String? claimType = '',
    String? details = '',
  }) async {
    final ffApiRequestBody = '''
{"order_id": ${orderId}, "claim_type": ${claimType == null ? 'null' : '"${escapeStringForJson(claimType)}"'}, "details": ${details == null ? 'null' : '"${escapeStringForJson(details)}"'}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SupportClaim',
      apiUrl: 'https://opticsuit.com/wp-json/opticsuit/v1/support-claim',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  static String? code(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.code''',
      ));
}

class CancelOrderCall {
  static Future<ApiCallResponse> call({
    String? token = '',
    int? orderId,
    String? reason = '',
  }) async {
    final ffApiRequestBody = '''
{"order_id": ${orderId}, "reason": ${reason == null ? 'null' : '"${escapeStringForJson(reason)}"'}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'CancelOrder',
      apiUrl: 'https://opticsuit.com/wp-json/opticsuit/v1/cancel-order',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  static bool? refundPending(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.refund_pending''',
      ));
  static String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  static String? code(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.code''',
      ));
}

class SelectCartPaymentMethodCall {
  static Future<ApiCallResponse> call({
    String? cartToken = '',
    String? paymentMethod = '',
  }) async {
    final ffApiRequestBody = '''
{"payment_method": ${paymentMethod == null ? 'null' : '"${escapeStringForJson(paymentMethod)}"'}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'SelectCartPaymentMethod',
      apiUrl:
          'https://opticsuit.com/wp-json/wc/store/v1/cart/select-payment-method',
      callType: ApiCallType.POST,
      headers: {
        'Cart-Token': '${cartToken}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic? totals(dynamic response) => getJsonField(
        response,
        r'''$.totals''',
      );
  static String? totalPrice(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.totals.total_price''',
      ));
  static String? itemsSubtotal(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.totals.total_items''',
      ));
  static String? shippingTotal(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.totals.total_shipping''',
      ));
  static String? discountTotal(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.totals.total_discount''',
      ));
  static String? feeTotal(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.totals.total_fees''',
      ));
  static String? taxTotal(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.totals.total_tax''',
      ));
}

class GetProductReviewsCall {
  static Future<ApiCallResponse> call({
    int? productId = 0,
    int? page = 1,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'GetProductReviews',
      apiUrl: 'https://opticsuit.com/wp-json/opticsuit/v1/product-reviews',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'product_id': "${productId}",
        'page': "${page}",
        'per_page': "10",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static double? averageRating(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.average_rating''',
      ));
  static int? reviewCount(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.review_count''',
      ));
  static List? breakdown(dynamic response) => getJsonField(
        response,
        r'''$.breakdown''',
        true,
      ) as List?;
  static List? reviews(dynamic response) => getJsonField(
        response,
        r'''$.reviews''',
        true,
      ) as List?;
  static String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class PostProductReviewCall {
  static Future<ApiCallResponse> call({
    String? jwt = '',
    int? productId = 0,
    int? rating = 0,
    String? review = '',
    List<int>? imageIdsList,
  }) async {
    final imageIds = _serializeList(imageIdsList);

    final ffApiRequestBody = '''
{"product_id": ${productId}, "rating": ${rating}, "review": ${review == null ? 'null' : '"${escapeStringForJson(review)}"'}, "image_ids": ${imageIds}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'PostProductReview',
      apiUrl: 'https://opticsuit.com/wp-json/opticsuit/v1/product-reviews',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  static String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
}

class GetProductColoursCall {
  static Future<ApiCallResponse> call({
    int? productId,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'GetProductColours',
      apiUrl: 'https://opticsuit.com/wp-json/opticsuit/v1/product-colours',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'product_id': "${productId}",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? modelCode(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.model_code''',
      ));
  static String? source(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.source''',
      ));
  static List? colours(dynamic response) => getJsonField(
        response,
        r'''$.colours''',
        true,
      ) as List?;
  static List<int>? productIds(dynamic response) => (getJsonField(
        response,
        r'''$.colours[:].product_id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<int>(x))
          .withoutNulls
          .toList();
  static List<String>? names(dynamic response) => (getJsonField(
        response,
        r'''$.colours[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? skus(dynamic response) => (getJsonField(
        response,
        r'''$.colours[:].sku''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? images(dynamic response) => (getJsonField(
        response,
        r'''$.colours[:].image''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<String>? permalinks(dynamic response) => (getJsonField(
        response,
        r'''$.colours[:].permalink''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  static List<bool>? isCurrent(dynamic response) => (getJsonField(
        response,
        r'''$.colours[:].is_current''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<bool>(x))
          .withoutNulls
          .toList();
}

class WooUpdatePasswordCall {
  static Future<ApiCallResponse> call({
    String? token = '',
    String? password = '',
  }) async {
    final ffApiRequestBody = '''
{"password": ${password == null ? 'null' : '"${escapeStringForJson(password)}"'}}''';
    return ApiManager.instance.makeApiCall(
      callName: 'WooUpdatePassword',
      apiUrl: 'https://opticsuit.com/wp-json/wp/v2/users/me',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? id(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.id''',
      ));
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  if (item is DateTime) {
    return item.toIso8601String();
  }
  if (item is Color) {
    return item.toCssString();
  }
  if (item is LatLng) {
    return item.serialize();
  }
  if (item is DateTimeRange) {
    String millis(DateTime d) =>
        '${d.isUtc ? 'u' : 'l'}${d.millisecondsSinceEpoch}';
    return '${millis(item.start)}|${millis(item.end)}';
  }
  if (item is FFPlace) {
    return jsonEncode({
      'latLng': item.latLng.serialize(),
      'name': item.name,
      'address': item.address,
      'city': item.city,
      'state': item.state,
      'country': item.country,
      'zipCode': item.zipCode,
    });
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  final encoded = jsonEncode(input);
  return encoded.substring(1, encoded.length - 1);
}
