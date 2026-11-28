// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct ProductReviewBreakdown
class ProductReviewBreakdownStruct extends FFFirebaseStruct {
  ProductReviewBreakdownStruct({
    /// ProductReviewBreakdown.star
    int? star,

    /// ProductReviewBreakdown.count
    int? count,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _star = star,
        _count = count,
        super(firestoreUtilData);

  // "star" field.
  int? _star;
  int get star => _star ?? 0;
  set star(int? val) => _star = val;

  void incrementStar(int amount) => star = star + amount;

  bool hasStar() => _star != null;

  // "count" field.
  int? _count;
  int get count => _count ?? 0;
  set count(int? val) => _count = val;

  void incrementCount(int amount) => count = count + amount;

  bool hasCount() => _count != null;

  static ProductReviewBreakdownStruct fromMap(Map<String, dynamic> data) =>
      ProductReviewBreakdownStruct(
        star: castToType<int>(data['star']),
        count: castToType<int>(data['count']),
      );

  static ProductReviewBreakdownStruct? maybeFromMap(dynamic data) => data is Map
      ? ProductReviewBreakdownStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'star': _star,
        'count': _count,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'star': serializeParam(
          _star,
          ParamType.int,
        ),
        'count': serializeParam(
          _count,
          ParamType.int,
        ),
      }.withoutNulls;

  static ProductReviewBreakdownStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ProductReviewBreakdownStruct(
        star: deserializeParam(
          data['star'],
          ParamType.int,
          false,
        ),
        count: deserializeParam(
          data['count'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'ProductReviewBreakdownStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ProductReviewBreakdownStruct &&
        star == other.star &&
        count == other.count;
  }

  @override
  int get hashCode => const ListEquality().hash([star, count]);
}

ProductReviewBreakdownStruct createProductReviewBreakdownStruct({
  int? star,
  int? count,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ProductReviewBreakdownStruct(
      star: star,
      count: count,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ProductReviewBreakdownStruct? updateProductReviewBreakdownStruct(
  ProductReviewBreakdownStruct? productReviewBreakdown, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    productReviewBreakdown
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addProductReviewBreakdownStructData(
  Map<String, dynamic> firestoreData,
  ProductReviewBreakdownStruct? productReviewBreakdown,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (productReviewBreakdown == null) {
    return;
  }
  if (productReviewBreakdown.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue &&
      productReviewBreakdown.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final productReviewBreakdownData = getProductReviewBreakdownFirestoreData(
      productReviewBreakdown, forFieldValue);
  final nestedData =
      productReviewBreakdownData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      productReviewBreakdown.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getProductReviewBreakdownFirestoreData(
  ProductReviewBreakdownStruct? productReviewBreakdown, [
  bool forFieldValue = false,
]) {
  if (productReviewBreakdown == null) {
    return {};
  }
  final firestoreData = mapToFirestore(productReviewBreakdown.toMap());

  // Add any Firestore field values
  mapToFirestore(productReviewBreakdown.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getProductReviewBreakdownListFirestoreData(
  List<ProductReviewBreakdownStruct>? productReviewBreakdowns,
) =>
    productReviewBreakdowns
        ?.map((e) => getProductReviewBreakdownFirestoreData(e, true))
        .toList() ??
    [];
