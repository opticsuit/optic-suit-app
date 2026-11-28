// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct ProductReviewsResponse
class ProductReviewsResponseStruct extends FFFirebaseStruct {
  ProductReviewsResponseStruct({
    /// ProductReviewsResponse.average_rating
    double? averageRating,

    /// ProductReviewsResponse.review_count
    int? reviewCount,

    /// ProductReviewsResponse.breakdown
    List<ProductReviewBreakdownStruct>? breakdown,

    /// ProductReviewsResponse.reviews
    List<ProductReviewStruct>? reviews,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _averageRating = averageRating,
        _reviewCount = reviewCount,
        _breakdown = breakdown,
        _reviews = reviews,
        super(firestoreUtilData);

  // "average_rating" field.
  double? _averageRating;
  double get averageRating => _averageRating ?? 0.0;
  set averageRating(double? val) => _averageRating = val;

  void incrementAverageRating(double amount) =>
      averageRating = averageRating + amount;

  bool hasAverageRating() => _averageRating != null;

  // "review_count" field.
  int? _reviewCount;
  int get reviewCount => _reviewCount ?? 0;
  set reviewCount(int? val) => _reviewCount = val;

  void incrementReviewCount(int amount) => reviewCount = reviewCount + amount;

  bool hasReviewCount() => _reviewCount != null;

  // "breakdown" field.
  List<ProductReviewBreakdownStruct>? _breakdown;
  List<ProductReviewBreakdownStruct> get breakdown => _breakdown ?? const [];
  set breakdown(List<ProductReviewBreakdownStruct>? val) => _breakdown = val;

  void updateBreakdown(Function(List<ProductReviewBreakdownStruct>) updateFn) {
    updateFn(_breakdown ??= []);
  }

  bool hasBreakdown() => _breakdown != null;

  // "reviews" field.
  List<ProductReviewStruct>? _reviews;
  List<ProductReviewStruct> get reviews => _reviews ?? const [];
  set reviews(List<ProductReviewStruct>? val) => _reviews = val;

  void updateReviews(Function(List<ProductReviewStruct>) updateFn) {
    updateFn(_reviews ??= []);
  }

  bool hasReviews() => _reviews != null;

  static ProductReviewsResponseStruct fromMap(Map<String, dynamic> data) =>
      ProductReviewsResponseStruct(
        averageRating: castToType<double>(data['average_rating']),
        reviewCount: castToType<int>(data['review_count']),
        breakdown: getStructList(
          data['breakdown'],
          ProductReviewBreakdownStruct.fromMap,
        ),
        reviews: getStructList(
          data['reviews'],
          ProductReviewStruct.fromMap,
        ),
      );

  static ProductReviewsResponseStruct? maybeFromMap(dynamic data) => data is Map
      ? ProductReviewsResponseStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'average_rating': _averageRating,
        'review_count': _reviewCount,
        'breakdown': _breakdown?.map((e) => e.toMap()).toList(),
        'reviews': _reviews?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'average_rating': serializeParam(
          _averageRating,
          ParamType.double,
        ),
        'review_count': serializeParam(
          _reviewCount,
          ParamType.int,
        ),
        'breakdown': serializeParam(
          _breakdown,
          ParamType.DataStruct,
          isList: true,
        ),
        'reviews': serializeParam(
          _reviews,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static ProductReviewsResponseStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ProductReviewsResponseStruct(
        averageRating: deserializeParam(
          data['average_rating'],
          ParamType.double,
          false,
        ),
        reviewCount: deserializeParam(
          data['review_count'],
          ParamType.int,
          false,
        ),
        breakdown: deserializeStructParam<ProductReviewBreakdownStruct>(
          data['breakdown'],
          ParamType.DataStruct,
          true,
          structBuilder: ProductReviewBreakdownStruct.fromSerializableMap,
        ),
        reviews: deserializeStructParam<ProductReviewStruct>(
          data['reviews'],
          ParamType.DataStruct,
          true,
          structBuilder: ProductReviewStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'ProductReviewsResponseStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is ProductReviewsResponseStruct &&
        averageRating == other.averageRating &&
        reviewCount == other.reviewCount &&
        listEquality.equals(breakdown, other.breakdown) &&
        listEquality.equals(reviews, other.reviews);
  }

  @override
  int get hashCode => const ListEquality().hash([
        averageRating,
        reviewCount,
        const ListEquality().hash(breakdown),
        const ListEquality().hash(reviews)
      ]);
}

ProductReviewsResponseStruct createProductReviewsResponseStruct({
  double? averageRating,
  int? reviewCount,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ProductReviewsResponseStruct(
      averageRating: averageRating,
      reviewCount: reviewCount,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ProductReviewsResponseStruct? updateProductReviewsResponseStruct(
  ProductReviewsResponseStruct? productReviewsResponse, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    productReviewsResponse
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addProductReviewsResponseStructData(
  Map<String, dynamic> firestoreData,
  ProductReviewsResponseStruct? productReviewsResponse,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (productReviewsResponse == null) {
    return;
  }
  if (productReviewsResponse.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue &&
      productReviewsResponse.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final productReviewsResponseData = getProductReviewsResponseFirestoreData(
      productReviewsResponse, forFieldValue);
  final nestedData =
      productReviewsResponseData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      productReviewsResponse.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getProductReviewsResponseFirestoreData(
  ProductReviewsResponseStruct? productReviewsResponse, [
  bool forFieldValue = false,
]) {
  if (productReviewsResponse == null) {
    return {};
  }
  final firestoreData = mapToFirestore(productReviewsResponse.toMap());

  // Add any Firestore field values
  mapToFirestore(productReviewsResponse.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getProductReviewsResponseListFirestoreData(
  List<ProductReviewsResponseStruct>? productReviewsResponses,
) =>
    productReviewsResponses
        ?.map((e) => getProductReviewsResponseFirestoreData(e, true))
        .toList() ??
    [];
