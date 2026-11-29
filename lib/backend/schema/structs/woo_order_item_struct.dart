// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct WooOrderItem
class WooOrderItemStruct extends FFFirebaseStruct {
  WooOrderItemStruct({
    /// WooOrderItem.name
    String? name,

    /// WooOrderItem.qty
    int? qty,

    /// WooOrderItem.price
    String? price,

    /// WooOrderItem.image
    String? image,

    /// WooOrderItem.itemId
    int? itemId,

    /// WooOrderItem.returnEligible
    bool? returnEligible,

    /// WooOrderItem.price_incl_tax
    String? priceInclTax,

    /// WooOrderItem.unit_price_incl_tax
    String? unitPriceInclTax,

    /// WooOrderItem.productId
    int? productId,

    /// WooOrderItem.brand
    String? brand,

    /// WooOrderItem.lens_type
    String? lensType,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _qty = qty,
        _price = price,
        _image = image,
        _itemId = itemId,
        _returnEligible = returnEligible,
        _priceInclTax = priceInclTax,
        _unitPriceInclTax = unitPriceInclTax,
        _productId = productId,
        _brand = brand,
        _lensType = lensType,
        super(firestoreUtilData);

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "qty" field.
  int? _qty;
  int get qty => _qty ?? 0;
  set qty(int? val) => _qty = val;

  void incrementQty(int amount) => qty = qty + amount;

  bool hasQty() => _qty != null;

  // "price" field.
  String? _price;
  String get price => _price ?? '';
  set price(String? val) => _price = val;

  bool hasPrice() => _price != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "itemId" field.
  int? _itemId;
  int get itemId => _itemId ?? 0;
  set itemId(int? val) => _itemId = val;

  void incrementItemId(int amount) => itemId = itemId + amount;

  bool hasItemId() => _itemId != null;

  // "returnEligible" field.
  bool? _returnEligible;
  bool get returnEligible => _returnEligible ?? false;
  set returnEligible(bool? val) => _returnEligible = val;

  bool hasReturnEligible() => _returnEligible != null;

  // "price_incl_tax" field.
  String? _priceInclTax;
  String get priceInclTax => _priceInclTax ?? '';
  set priceInclTax(String? val) => _priceInclTax = val;

  bool hasPriceInclTax() => _priceInclTax != null;

  // "unit_price_incl_tax" field.
  String? _unitPriceInclTax;
  String get unitPriceInclTax => _unitPriceInclTax ?? '';
  set unitPriceInclTax(String? val) => _unitPriceInclTax = val;

  bool hasUnitPriceInclTax() => _unitPriceInclTax != null;

  // "productId" field.
  int? _productId;
  int get productId => _productId ?? 0;
  set productId(int? val) => _productId = val;

  void incrementProductId(int amount) => productId = productId + amount;

  bool hasProductId() => _productId != null;

  // "brand" field.
  String? _brand;
  String get brand => _brand ?? '';
  set brand(String? val) => _brand = val;

  bool hasBrand() => _brand != null;

  // "lens_type" field.
  String? _lensType;
  String get lensType => _lensType ?? '';
  set lensType(String? val) => _lensType = val;

  bool hasLensType() => _lensType != null;

  static WooOrderItemStruct fromMap(Map<String, dynamic> data) =>
      WooOrderItemStruct(
        name: data['name'] as String?,
        qty: castToType<int>(data['qty']),
        price: data['price'] as String?,
        image: data['image'] as String?,
        itemId: castToType<int>(data['itemId']),
        returnEligible: data['returnEligible'] as bool?,
        priceInclTax: data['price_incl_tax'] as String?,
        unitPriceInclTax: data['unit_price_incl_tax'] as String?,
        productId: castToType<int>(data['productId']),
        brand: data['brand'] as String?,
        lensType: data['lens_type'] as String?,
      );

  static WooOrderItemStruct? maybeFromMap(dynamic data) => data is Map
      ? WooOrderItemStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'qty': _qty,
        'price': _price,
        'image': _image,
        'itemId': _itemId,
        'returnEligible': _returnEligible,
        'price_incl_tax': _priceInclTax,
        'unit_price_incl_tax': _unitPriceInclTax,
        'productId': _productId,
        'brand': _brand,
        'lens_type': _lensType,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'qty': serializeParam(
          _qty,
          ParamType.int,
        ),
        'price': serializeParam(
          _price,
          ParamType.String,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'itemId': serializeParam(
          _itemId,
          ParamType.int,
        ),
        'returnEligible': serializeParam(
          _returnEligible,
          ParamType.bool,
        ),
        'price_incl_tax': serializeParam(
          _priceInclTax,
          ParamType.String,
        ),
        'unit_price_incl_tax': serializeParam(
          _unitPriceInclTax,
          ParamType.String,
        ),
        'productId': serializeParam(
          _productId,
          ParamType.int,
        ),
        'brand': serializeParam(
          _brand,
          ParamType.String,
        ),
        'lens_type': serializeParam(
          _lensType,
          ParamType.String,
        ),
      }.withoutNulls;

  static WooOrderItemStruct fromSerializableMap(Map<String, dynamic> data) =>
      WooOrderItemStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        qty: deserializeParam(
          data['qty'],
          ParamType.int,
          false,
        ),
        price: deserializeParam(
          data['price'],
          ParamType.String,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        itemId: deserializeParam(
          data['itemId'],
          ParamType.int,
          false,
        ),
        returnEligible: deserializeParam(
          data['returnEligible'],
          ParamType.bool,
          false,
        ),
        priceInclTax: deserializeParam(
          data['price_incl_tax'],
          ParamType.String,
          false,
        ),
        unitPriceInclTax: deserializeParam(
          data['unit_price_incl_tax'],
          ParamType.String,
          false,
        ),
        productId: deserializeParam(
          data['productId'],
          ParamType.int,
          false,
        ),
        brand: deserializeParam(
          data['brand'],
          ParamType.String,
          false,
        ),
        lensType: deserializeParam(
          data['lens_type'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'WooOrderItemStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is WooOrderItemStruct &&
        name == other.name &&
        qty == other.qty &&
        price == other.price &&
        image == other.image &&
        itemId == other.itemId &&
        returnEligible == other.returnEligible &&
        priceInclTax == other.priceInclTax &&
        unitPriceInclTax == other.unitPriceInclTax &&
        productId == other.productId &&
        brand == other.brand &&
        lensType == other.lensType;
  }

  @override
  int get hashCode => const ListEquality().hash([
        name,
        qty,
        price,
        image,
        itemId,
        returnEligible,
        priceInclTax,
        unitPriceInclTax,
        productId,
        brand,
        lensType
      ]);
}

WooOrderItemStruct createWooOrderItemStruct({
  String? name,
  int? qty,
  String? price,
  String? image,
  int? itemId,
  bool? returnEligible,
  String? priceInclTax,
  String? unitPriceInclTax,
  int? productId,
  String? brand,
  String? lensType,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    WooOrderItemStruct(
      name: name,
      qty: qty,
      price: price,
      image: image,
      itemId: itemId,
      returnEligible: returnEligible,
      priceInclTax: priceInclTax,
      unitPriceInclTax: unitPriceInclTax,
      productId: productId,
      brand: brand,
      lensType: lensType,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

WooOrderItemStruct? updateWooOrderItemStruct(
  WooOrderItemStruct? wooOrderItem, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    wooOrderItem
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addWooOrderItemStructData(
  Map<String, dynamic> firestoreData,
  WooOrderItemStruct? wooOrderItem,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (wooOrderItem == null) {
    return;
  }
  if (wooOrderItem.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && wooOrderItem.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final wooOrderItemData =
      getWooOrderItemFirestoreData(wooOrderItem, forFieldValue);
  final nestedData =
      wooOrderItemData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = wooOrderItem.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getWooOrderItemFirestoreData(
  WooOrderItemStruct? wooOrderItem, [
  bool forFieldValue = false,
]) {
  if (wooOrderItem == null) {
    return {};
  }
  final firestoreData = mapToFirestore(wooOrderItem.toMap());

  // Add any Firestore field values
  mapToFirestore(wooOrderItem.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getWooOrderItemListFirestoreData(
  List<WooOrderItemStruct>? wooOrderItems,
) =>
    wooOrderItems?.map((e) => getWooOrderItemFirestoreData(e, true)).toList() ??
    [];
