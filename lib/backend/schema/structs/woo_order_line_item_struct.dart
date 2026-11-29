// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct WooOrderLineItem
class WooOrderLineItemStruct extends FFFirebaseStruct {
  WooOrderLineItemStruct({
    /// WooOrderLineItem.name
    String? name,

    /// WooOrderLineItem.quantity
    int? quantity,

    /// WooOrderLineItem.price
    String? price,

    /// WooOrderLineItem.total
    String? total,

    /// WooOrderLineItem.image
    WooOrderImageStruct? image,

    /// WooOrderLineItem.itemId
    int? itemId,

    /// WooOrderLineItem.returnEligible
    bool? returnEligible,

    /// WooOrderLineItem.productId
    int? productId,

    /// WooOrderLineItem.brand
    String? brand,

    /// WooOrderLineItem.lens_type
    String? lensType,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _name = name,
        _quantity = quantity,
        _price = price,
        _total = total,
        _image = image,
        _itemId = itemId,
        _returnEligible = returnEligible,
        _productId = productId,
        _brand = brand,
        _lensType = lensType,
        super(firestoreUtilData);

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "quantity" field.
  int? _quantity;
  int get quantity => _quantity ?? 0;
  set quantity(int? val) => _quantity = val;

  void incrementQuantity(int amount) => quantity = quantity + amount;

  bool hasQuantity() => _quantity != null;

  // "price" field.
  String? _price;
  String get price => _price ?? '';
  set price(String? val) => _price = val;

  bool hasPrice() => _price != null;

  // "total" field.
  String? _total;
  String get total => _total ?? '';
  set total(String? val) => _total = val;

  bool hasTotal() => _total != null;

  // "image" field.
  WooOrderImageStruct? _image;
  WooOrderImageStruct get image => _image ?? WooOrderImageStruct();
  set image(WooOrderImageStruct? val) => _image = val;

  void updateImage(Function(WooOrderImageStruct) updateFn) {
    updateFn(_image ??= WooOrderImageStruct());
  }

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

  static WooOrderLineItemStruct fromMap(Map<String, dynamic> data) =>
      WooOrderLineItemStruct(
        name: data['name'] as String?,
        quantity: castToType<int>(data['quantity']),
        price: data['price'] as String?,
        total: data['total'] as String?,
        image: data['image'] is WooOrderImageStruct
            ? data['image']
            : WooOrderImageStruct.maybeFromMap(data['image']),
        itemId: castToType<int>(data['itemId']),
        returnEligible: data['returnEligible'] as bool?,
        productId: castToType<int>(data['productId']),
        brand: data['brand'] as String?,
        lensType: data['lens_type'] as String?,
      );

  static WooOrderLineItemStruct? maybeFromMap(dynamic data) => data is Map
      ? WooOrderLineItemStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'name': _name,
        'quantity': _quantity,
        'price': _price,
        'total': _total,
        'image': _image?.toMap(),
        'itemId': _itemId,
        'returnEligible': _returnEligible,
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
        'quantity': serializeParam(
          _quantity,
          ParamType.int,
        ),
        'price': serializeParam(
          _price,
          ParamType.String,
        ),
        'total': serializeParam(
          _total,
          ParamType.String,
        ),
        'image': serializeParam(
          _image,
          ParamType.DataStruct,
        ),
        'itemId': serializeParam(
          _itemId,
          ParamType.int,
        ),
        'returnEligible': serializeParam(
          _returnEligible,
          ParamType.bool,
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

  static WooOrderLineItemStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      WooOrderLineItemStruct(
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        quantity: deserializeParam(
          data['quantity'],
          ParamType.int,
          false,
        ),
        price: deserializeParam(
          data['price'],
          ParamType.String,
          false,
        ),
        total: deserializeParam(
          data['total'],
          ParamType.String,
          false,
        ),
        image: deserializeStructParam(
          data['image'],
          ParamType.DataStruct,
          false,
          structBuilder: WooOrderImageStruct.fromSerializableMap,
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
  String toString() => 'WooOrderLineItemStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is WooOrderLineItemStruct &&
        name == other.name &&
        quantity == other.quantity &&
        price == other.price &&
        total == other.total &&
        image == other.image &&
        itemId == other.itemId &&
        returnEligible == other.returnEligible &&
        productId == other.productId &&
        brand == other.brand &&
        lensType == other.lensType;
  }

  @override
  int get hashCode => const ListEquality().hash([
        name,
        quantity,
        price,
        total,
        image,
        itemId,
        returnEligible,
        productId,
        brand,
        lensType
      ]);
}

WooOrderLineItemStruct createWooOrderLineItemStruct({
  String? name,
  int? quantity,
  String? price,
  String? total,
  WooOrderImageStruct? image,
  int? itemId,
  bool? returnEligible,
  int? productId,
  String? brand,
  String? lensType,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    WooOrderLineItemStruct(
      name: name,
      quantity: quantity,
      price: price,
      total: total,
      image: image ?? (clearUnsetFields ? WooOrderImageStruct() : null),
      itemId: itemId,
      returnEligible: returnEligible,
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

WooOrderLineItemStruct? updateWooOrderLineItemStruct(
  WooOrderLineItemStruct? wooOrderLineItem, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    wooOrderLineItem
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addWooOrderLineItemStructData(
  Map<String, dynamic> firestoreData,
  WooOrderLineItemStruct? wooOrderLineItem,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (wooOrderLineItem == null) {
    return;
  }
  if (wooOrderLineItem.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && wooOrderLineItem.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final wooOrderLineItemData =
      getWooOrderLineItemFirestoreData(wooOrderLineItem, forFieldValue);
  final nestedData =
      wooOrderLineItemData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = wooOrderLineItem.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getWooOrderLineItemFirestoreData(
  WooOrderLineItemStruct? wooOrderLineItem, [
  bool forFieldValue = false,
]) {
  if (wooOrderLineItem == null) {
    return {};
  }
  final firestoreData = mapToFirestore(wooOrderLineItem.toMap());

  // Handle nested data for "image" field.
  addWooOrderImageStructData(
    firestoreData,
    wooOrderLineItem.hasImage() ? wooOrderLineItem.image : null,
    'image',
    forFieldValue,
  );

  // Add any Firestore field values
  mapToFirestore(wooOrderLineItem.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getWooOrderLineItemListFirestoreData(
  List<WooOrderLineItemStruct>? wooOrderLineItems,
) =>
    wooOrderLineItems
        ?.map((e) => getWooOrderLineItemFirestoreData(e, true))
        .toList() ??
    [];
