// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct ProductColour
class ProductColourStruct extends FFFirebaseStruct {
  ProductColourStruct({
    /// ProductColour.product_id
    int? productId,

    /// ProductColour.name
    String? name,

    /// ProductColour.sku
    String? sku,

    /// ProductColour.image
    String? image,

    /// ProductColour.permalink
    String? permalink,

    /// ProductColour.is_current
    bool? isCurrent,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _productId = productId,
        _name = name,
        _sku = sku,
        _image = image,
        _permalink = permalink,
        _isCurrent = isCurrent,
        super(firestoreUtilData);

  // "product_id" field.
  int? _productId;
  int get productId => _productId ?? 0;
  set productId(int? val) => _productId = val;

  void incrementProductId(int amount) => productId = productId + amount;

  bool hasProductId() => _productId != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "sku" field.
  String? _sku;
  String get sku => _sku ?? '';
  set sku(String? val) => _sku = val;

  bool hasSku() => _sku != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  set image(String? val) => _image = val;

  bool hasImage() => _image != null;

  // "permalink" field.
  String? _permalink;
  String get permalink => _permalink ?? '';
  set permalink(String? val) => _permalink = val;

  bool hasPermalink() => _permalink != null;

  // "is_current" field.
  bool? _isCurrent;
  bool get isCurrent => _isCurrent ?? false;
  set isCurrent(bool? val) => _isCurrent = val;

  bool hasIsCurrent() => _isCurrent != null;

  static ProductColourStruct fromMap(Map<String, dynamic> data) =>
      ProductColourStruct(
        productId: castToType<int>(data['product_id']),
        name: data['name'] as String?,
        sku: data['sku'] as String?,
        image: data['image'] as String?,
        permalink: data['permalink'] as String?,
        isCurrent: data['is_current'] as bool?,
      );

  static ProductColourStruct? maybeFromMap(dynamic data) => data is Map
      ? ProductColourStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'product_id': _productId,
        'name': _name,
        'sku': _sku,
        'image': _image,
        'permalink': _permalink,
        'is_current': _isCurrent,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'product_id': serializeParam(
          _productId,
          ParamType.int,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'sku': serializeParam(
          _sku,
          ParamType.String,
        ),
        'image': serializeParam(
          _image,
          ParamType.String,
        ),
        'permalink': serializeParam(
          _permalink,
          ParamType.String,
        ),
        'is_current': serializeParam(
          _isCurrent,
          ParamType.bool,
        ),
      }.withoutNulls;

  static ProductColourStruct fromSerializableMap(Map<String, dynamic> data) =>
      ProductColourStruct(
        productId: deserializeParam(
          data['product_id'],
          ParamType.int,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        sku: deserializeParam(
          data['sku'],
          ParamType.String,
          false,
        ),
        image: deserializeParam(
          data['image'],
          ParamType.String,
          false,
        ),
        permalink: deserializeParam(
          data['permalink'],
          ParamType.String,
          false,
        ),
        isCurrent: deserializeParam(
          data['is_current'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'ProductColourStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ProductColourStruct &&
        productId == other.productId &&
        name == other.name &&
        sku == other.sku &&
        image == other.image &&
        permalink == other.permalink &&
        isCurrent == other.isCurrent;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([productId, name, sku, image, permalink, isCurrent]);
}

ProductColourStruct createProductColourStruct({
  int? productId,
  String? name,
  String? sku,
  String? image,
  String? permalink,
  bool? isCurrent,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ProductColourStruct(
      productId: productId,
      name: name,
      sku: sku,
      image: image,
      permalink: permalink,
      isCurrent: isCurrent,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ProductColourStruct? updateProductColourStruct(
  ProductColourStruct? productColour, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    productColour
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addProductColourStructData(
  Map<String, dynamic> firestoreData,
  ProductColourStruct? productColour,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (productColour == null) {
    return;
  }
  if (productColour.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && productColour.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final productColourData =
      getProductColourFirestoreData(productColour, forFieldValue);
  final nestedData =
      productColourData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = productColour.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getProductColourFirestoreData(
  ProductColourStruct? productColour, [
  bool forFieldValue = false,
]) {
  if (productColour == null) {
    return {};
  }
  final firestoreData = mapToFirestore(productColour.toMap());

  // Add any Firestore field values
  mapToFirestore(productColour.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getProductColourListFirestoreData(
  List<ProductColourStruct>? productColours,
) =>
    productColours
        ?.map((e) => getProductColourFirestoreData(e, true))
        .toList() ??
    [];
