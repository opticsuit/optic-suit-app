// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct WooOrder
class WooOrderStruct extends FFFirebaseStruct {
  WooOrderStruct({
    /// WooOrder.id
    int? id,

    /// WooOrder.number
    String? number,

    /// WooOrder.date_created
    String? dateCreated,

    /// WooOrder.status
    String? status,

    /// WooOrder.total
    String? total,

    /// WooOrder.currency_symbol
    String? currencySymbol,

    /// WooOrder.payment_method_title
    String? paymentMethodTitle,

    /// WooOrder.shipping
    WooOrderAddressStruct? shipping,

    /// WooOrder.line_items
    List<WooOrderLineItemStruct>? lineItems,

    /// WooOrder.date
    String? date,

    /// WooOrder.payment
    String? payment,

    /// WooOrder.items
    List<WooOrderItemStruct>? items,

    /// WooOrder.canReturn
    bool? canReturn,

    /// WooOrder.canClaim
    bool? canClaim,

    /// WooOrder.shipping_total
    String? shippingTotal,

    /// WooOrder.fees_total
    String? feesTotal,

    /// WooOrder.discount_total
    String? discountTotal,

    /// WooOrder.tax_total
    String? taxTotal,

    /// WooOrder.date_completed
    String? dateCompleted,

    /// WooOrder.date_modified
    String? dateModified,

    /// WooOrder.date_completed_gmt
    String? dateCompletedGmt,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _number = number,
        _dateCreated = dateCreated,
        _status = status,
        _total = total,
        _currencySymbol = currencySymbol,
        _paymentMethodTitle = paymentMethodTitle,
        _shipping = shipping,
        _lineItems = lineItems,
        _date = date,
        _payment = payment,
        _items = items,
        _canReturn = canReturn,
        _canClaim = canClaim,
        _shippingTotal = shippingTotal,
        _feesTotal = feesTotal,
        _discountTotal = discountTotal,
        _taxTotal = taxTotal,
        _dateCompleted = dateCompleted,
        _dateModified = dateModified,
        _dateCompletedGmt = dateCompletedGmt,
        super(firestoreUtilData);

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "number" field.
  String? _number;
  String get number => _number ?? '';
  set number(String? val) => _number = val;

  bool hasNumber() => _number != null;

  // "date_created" field.
  String? _dateCreated;
  String get dateCreated => _dateCreated ?? '';
  set dateCreated(String? val) => _dateCreated = val;

  bool hasDateCreated() => _dateCreated != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  set status(String? val) => _status = val;

  bool hasStatus() => _status != null;

  // "total" field.
  String? _total;
  String get total => _total ?? '';
  set total(String? val) => _total = val;

  bool hasTotal() => _total != null;

  // "currency_symbol" field.
  String? _currencySymbol;
  String get currencySymbol => _currencySymbol ?? '';
  set currencySymbol(String? val) => _currencySymbol = val;

  bool hasCurrencySymbol() => _currencySymbol != null;

  // "payment_method_title" field.
  String? _paymentMethodTitle;
  String get paymentMethodTitle => _paymentMethodTitle ?? '';
  set paymentMethodTitle(String? val) => _paymentMethodTitle = val;

  bool hasPaymentMethodTitle() => _paymentMethodTitle != null;

  // "shipping" field.
  WooOrderAddressStruct? _shipping;
  WooOrderAddressStruct get shipping => _shipping ?? WooOrderAddressStruct();
  set shipping(WooOrderAddressStruct? val) => _shipping = val;

  void updateShipping(Function(WooOrderAddressStruct) updateFn) {
    updateFn(_shipping ??= WooOrderAddressStruct());
  }

  bool hasShipping() => _shipping != null;

  // "line_items" field.
  List<WooOrderLineItemStruct>? _lineItems;
  List<WooOrderLineItemStruct> get lineItems => _lineItems ?? const [];
  set lineItems(List<WooOrderLineItemStruct>? val) => _lineItems = val;

  void updateLineItems(Function(List<WooOrderLineItemStruct>) updateFn) {
    updateFn(_lineItems ??= []);
  }

  bool hasLineItems() => _lineItems != null;

  // "date" field.
  String? _date;
  String get date => _date ?? '';
  set date(String? val) => _date = val;

  bool hasDate() => _date != null;

  // "payment" field.
  String? _payment;
  String get payment => _payment ?? '';
  set payment(String? val) => _payment = val;

  bool hasPayment() => _payment != null;

  // "items" field.
  List<WooOrderItemStruct>? _items;
  List<WooOrderItemStruct> get items => _items ?? const [];
  set items(List<WooOrderItemStruct>? val) => _items = val;

  void updateItems(Function(List<WooOrderItemStruct>) updateFn) {
    updateFn(_items ??= []);
  }

  bool hasItems() => _items != null;

  // "canReturn" field.
  bool? _canReturn;
  bool get canReturn => _canReturn ?? false;
  set canReturn(bool? val) => _canReturn = val;

  bool hasCanReturn() => _canReturn != null;

  // "canClaim" field.
  bool? _canClaim;
  bool get canClaim => _canClaim ?? false;
  set canClaim(bool? val) => _canClaim = val;

  bool hasCanClaim() => _canClaim != null;

  // "shipping_total" field.
  String? _shippingTotal;
  String get shippingTotal => _shippingTotal ?? '';
  set shippingTotal(String? val) => _shippingTotal = val;

  bool hasShippingTotal() => _shippingTotal != null;

  // "fees_total" field.
  String? _feesTotal;
  String get feesTotal => _feesTotal ?? '';
  set feesTotal(String? val) => _feesTotal = val;

  bool hasFeesTotal() => _feesTotal != null;

  // "discount_total" field.
  String? _discountTotal;
  String get discountTotal => _discountTotal ?? '';
  set discountTotal(String? val) => _discountTotal = val;

  bool hasDiscountTotal() => _discountTotal != null;

  // "tax_total" field.
  String? _taxTotal;
  String get taxTotal => _taxTotal ?? '';
  set taxTotal(String? val) => _taxTotal = val;

  bool hasTaxTotal() => _taxTotal != null;

  // "date_completed" field.
  String? _dateCompleted;
  String get dateCompleted => _dateCompleted ?? '';
  set dateCompleted(String? val) => _dateCompleted = val;

  bool hasDateCompleted() => _dateCompleted != null;

  // "date_modified" field.
  String? _dateModified;
  String get dateModified => _dateModified ?? '';
  set dateModified(String? val) => _dateModified = val;

  bool hasDateModified() => _dateModified != null;

  // "date_completed_gmt" field.
  String? _dateCompletedGmt;
  String get dateCompletedGmt => _dateCompletedGmt ?? '';
  set dateCompletedGmt(String? val) => _dateCompletedGmt = val;

  bool hasDateCompletedGmt() => _dateCompletedGmt != null;

  static WooOrderStruct fromMap(Map<String, dynamic> data) => WooOrderStruct(
        id: castToType<int>(data['id']),
        number: data['number'] as String?,
        dateCreated: data['date_created'] as String?,
        status: data['status'] as String?,
        total: data['total'] as String?,
        currencySymbol: data['currency_symbol'] as String?,
        paymentMethodTitle: data['payment_method_title'] as String?,
        shipping: data['shipping'] is WooOrderAddressStruct
            ? data['shipping']
            : WooOrderAddressStruct.maybeFromMap(data['shipping']),
        lineItems: getStructList(
          data['line_items'],
          WooOrderLineItemStruct.fromMap,
        ),
        date: data['date'] as String?,
        payment: data['payment'] as String?,
        items: getStructList(
          data['items'],
          WooOrderItemStruct.fromMap,
        ),
        canReturn: data['canReturn'] as bool?,
        canClaim: data['canClaim'] as bool?,
        shippingTotal: data['shipping_total'] as String?,
        feesTotal: data['fees_total'] as String?,
        discountTotal: data['discount_total'] as String?,
        taxTotal: data['tax_total'] as String?,
        dateCompleted: data['date_completed'] as String?,
        dateModified: data['date_modified'] as String?,
        dateCompletedGmt: data['date_completed_gmt'] as String?,
      );

  static WooOrderStruct? maybeFromMap(dynamic data) =>
      data is Map ? WooOrderStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'number': _number,
        'date_created': _dateCreated,
        'status': _status,
        'total': _total,
        'currency_symbol': _currencySymbol,
        'payment_method_title': _paymentMethodTitle,
        'shipping': _shipping?.toMap(),
        'line_items': _lineItems?.map((e) => e.toMap()).toList(),
        'date': _date,
        'payment': _payment,
        'items': _items?.map((e) => e.toMap()).toList(),
        'canReturn': _canReturn,
        'canClaim': _canClaim,
        'shipping_total': _shippingTotal,
        'fees_total': _feesTotal,
        'discount_total': _discountTotal,
        'tax_total': _taxTotal,
        'date_completed': _dateCompleted,
        'date_modified': _dateModified,
        'date_completed_gmt': _dateCompletedGmt,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'number': serializeParam(
          _number,
          ParamType.String,
        ),
        'date_created': serializeParam(
          _dateCreated,
          ParamType.String,
        ),
        'status': serializeParam(
          _status,
          ParamType.String,
        ),
        'total': serializeParam(
          _total,
          ParamType.String,
        ),
        'currency_symbol': serializeParam(
          _currencySymbol,
          ParamType.String,
        ),
        'payment_method_title': serializeParam(
          _paymentMethodTitle,
          ParamType.String,
        ),
        'shipping': serializeParam(
          _shipping,
          ParamType.DataStruct,
        ),
        'line_items': serializeParam(
          _lineItems,
          ParamType.DataStruct,
          isList: true,
        ),
        'date': serializeParam(
          _date,
          ParamType.String,
        ),
        'payment': serializeParam(
          _payment,
          ParamType.String,
        ),
        'items': serializeParam(
          _items,
          ParamType.DataStruct,
          isList: true,
        ),
        'canReturn': serializeParam(
          _canReturn,
          ParamType.bool,
        ),
        'canClaim': serializeParam(
          _canClaim,
          ParamType.bool,
        ),
        'shipping_total': serializeParam(
          _shippingTotal,
          ParamType.String,
        ),
        'fees_total': serializeParam(
          _feesTotal,
          ParamType.String,
        ),
        'discount_total': serializeParam(
          _discountTotal,
          ParamType.String,
        ),
        'tax_total': serializeParam(
          _taxTotal,
          ParamType.String,
        ),
        'date_completed': serializeParam(
          _dateCompleted,
          ParamType.String,
        ),
        'date_modified': serializeParam(
          _dateModified,
          ParamType.String,
        ),
        'date_completed_gmt': serializeParam(
          _dateCompletedGmt,
          ParamType.String,
        ),
      }.withoutNulls;

  static WooOrderStruct fromSerializableMap(Map<String, dynamic> data) =>
      WooOrderStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        number: deserializeParam(
          data['number'],
          ParamType.String,
          false,
        ),
        dateCreated: deserializeParam(
          data['date_created'],
          ParamType.String,
          false,
        ),
        status: deserializeParam(
          data['status'],
          ParamType.String,
          false,
        ),
        total: deserializeParam(
          data['total'],
          ParamType.String,
          false,
        ),
        currencySymbol: deserializeParam(
          data['currency_symbol'],
          ParamType.String,
          false,
        ),
        paymentMethodTitle: deserializeParam(
          data['payment_method_title'],
          ParamType.String,
          false,
        ),
        shipping: deserializeStructParam(
          data['shipping'],
          ParamType.DataStruct,
          false,
          structBuilder: WooOrderAddressStruct.fromSerializableMap,
        ),
        lineItems: deserializeStructParam<WooOrderLineItemStruct>(
          data['line_items'],
          ParamType.DataStruct,
          true,
          structBuilder: WooOrderLineItemStruct.fromSerializableMap,
        ),
        date: deserializeParam(
          data['date'],
          ParamType.String,
          false,
        ),
        payment: deserializeParam(
          data['payment'],
          ParamType.String,
          false,
        ),
        items: deserializeStructParam<WooOrderItemStruct>(
          data['items'],
          ParamType.DataStruct,
          true,
          structBuilder: WooOrderItemStruct.fromSerializableMap,
        ),
        canReturn: deserializeParam(
          data['canReturn'],
          ParamType.bool,
          false,
        ),
        canClaim: deserializeParam(
          data['canClaim'],
          ParamType.bool,
          false,
        ),
        shippingTotal: deserializeParam(
          data['shipping_total'],
          ParamType.String,
          false,
        ),
        feesTotal: deserializeParam(
          data['fees_total'],
          ParamType.String,
          false,
        ),
        discountTotal: deserializeParam(
          data['discount_total'],
          ParamType.String,
          false,
        ),
        taxTotal: deserializeParam(
          data['tax_total'],
          ParamType.String,
          false,
        ),
        dateCompleted: deserializeParam(
          data['date_completed'],
          ParamType.String,
          false,
        ),
        dateModified: deserializeParam(
          data['date_modified'],
          ParamType.String,
          false,
        ),
        dateCompletedGmt: deserializeParam(
          data['date_completed_gmt'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'WooOrderStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is WooOrderStruct &&
        id == other.id &&
        number == other.number &&
        dateCreated == other.dateCreated &&
        status == other.status &&
        total == other.total &&
        currencySymbol == other.currencySymbol &&
        paymentMethodTitle == other.paymentMethodTitle &&
        shipping == other.shipping &&
        listEquality.equals(lineItems, other.lineItems) &&
        date == other.date &&
        payment == other.payment &&
        listEquality.equals(items, other.items) &&
        canReturn == other.canReturn &&
        canClaim == other.canClaim &&
        shippingTotal == other.shippingTotal &&
        feesTotal == other.feesTotal &&
        discountTotal == other.discountTotal &&
        taxTotal == other.taxTotal &&
        dateCompleted == other.dateCompleted &&
        dateModified == other.dateModified &&
        dateCompletedGmt == other.dateCompletedGmt;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        number,
        dateCreated,
        status,
        total,
        currencySymbol,
        paymentMethodTitle,
        shipping,
        const ListEquality().hash(lineItems),
        date,
        payment,
        const ListEquality().hash(items),
        canReturn,
        canClaim,
        shippingTotal,
        feesTotal,
        discountTotal,
        taxTotal,
        dateCompleted,
        dateModified,
        dateCompletedGmt
      ]);
}

WooOrderStruct createWooOrderStruct({
  int? id,
  String? number,
  String? dateCreated,
  String? status,
  String? total,
  String? currencySymbol,
  String? paymentMethodTitle,
  WooOrderAddressStruct? shipping,
  String? date,
  String? payment,
  bool? canReturn,
  bool? canClaim,
  String? shippingTotal,
  String? feesTotal,
  String? discountTotal,
  String? taxTotal,
  String? dateCompleted,
  String? dateModified,
  String? dateCompletedGmt,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    WooOrderStruct(
      id: id,
      number: number,
      dateCreated: dateCreated,
      status: status,
      total: total,
      currencySymbol: currencySymbol,
      paymentMethodTitle: paymentMethodTitle,
      shipping: shipping ?? (clearUnsetFields ? WooOrderAddressStruct() : null),
      date: date,
      payment: payment,
      canReturn: canReturn,
      canClaim: canClaim,
      shippingTotal: shippingTotal,
      feesTotal: feesTotal,
      discountTotal: discountTotal,
      taxTotal: taxTotal,
      dateCompleted: dateCompleted,
      dateModified: dateModified,
      dateCompletedGmt: dateCompletedGmt,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

WooOrderStruct? updateWooOrderStruct(
  WooOrderStruct? wooOrder, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    wooOrder
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addWooOrderStructData(
  Map<String, dynamic> firestoreData,
  WooOrderStruct? wooOrder,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (wooOrder == null) {
    return;
  }
  if (wooOrder.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && wooOrder.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final wooOrderData = getWooOrderFirestoreData(wooOrder, forFieldValue);
  final nestedData = wooOrderData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = wooOrder.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getWooOrderFirestoreData(
  WooOrderStruct? wooOrder, [
  bool forFieldValue = false,
]) {
  if (wooOrder == null) {
    return {};
  }
  final firestoreData = mapToFirestore(wooOrder.toMap());

  // Handle nested data for "shipping" field.
  addWooOrderAddressStructData(
    firestoreData,
    wooOrder.hasShipping() ? wooOrder.shipping : null,
    'shipping',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(wooOrder.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getWooOrderListFirestoreData(
  List<WooOrderStruct>? wooOrders,
) =>
    wooOrders?.map((e) => getWooOrderFirestoreData(e, true)).toList() ?? [];
