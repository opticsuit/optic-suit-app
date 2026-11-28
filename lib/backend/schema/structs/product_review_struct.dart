// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct ProductReview
class ProductReviewStruct extends FFFirebaseStruct {
  ProductReviewStruct({
    /// ProductReview.id
    int? id,

    /// ProductReview.name
    String? name,

    /// ProductReview.title
    String? title,

    /// ProductReview.rating
    int? rating,

    /// ProductReview.review
    String? review,

    /// ProductReview.date
    String? date,

    /// ProductReview.verified
    bool? verified,

    /// ProductReview.images
    List<String>? images,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _name = name,
        _title = title,
        _rating = rating,
        _review = review,
        _date = date,
        _verified = verified,
        _images = images,
        super(firestoreUtilData);

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "rating" field.
  int? _rating;
  int get rating => _rating ?? 0;
  set rating(int? val) => _rating = val;

  void incrementRating(int amount) => rating = rating + amount;

  bool hasRating() => _rating != null;

  // "review" field.
  String? _review;
  String get review => _review ?? '';
  set review(String? val) => _review = val;

  bool hasReview() => _review != null;

  // "date" field.
  String? _date;
  String get date => _date ?? '';
  set date(String? val) => _date = val;

  bool hasDate() => _date != null;

  // "verified" field.
  bool? _verified;
  bool get verified => _verified ?? false;
  set verified(bool? val) => _verified = val;

  bool hasVerified() => _verified != null;

  // "images" field.
  List<String>? _images;
  List<String> get images => _images ?? const [];
  set images(List<String>? val) => _images = val;

  void updateImages(Function(List<String>) updateFn) {
    updateFn(_images ??= []);
  }

  bool hasImages() => _images != null;

  static ProductReviewStruct fromMap(Map<String, dynamic> data) =>
      ProductReviewStruct(
        id: castToType<int>(data['id']),
        name: data['name'] as String?,
        title: data['title'] as String?,
        rating: castToType<int>(data['rating']),
        review: data['review'] as String?,
        date: data['date'] as String?,
        verified: data['verified'] as bool?,
        images: getDataList(data['images']),
      );

  static ProductReviewStruct? maybeFromMap(dynamic data) => data is Map
      ? ProductReviewStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'title': _title,
        'rating': _rating,
        'review': _review,
        'date': _date,
        'verified': _verified,
        'images': _images,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'rating': serializeParam(
          _rating,
          ParamType.int,
        ),
        'review': serializeParam(
          _review,
          ParamType.String,
        ),
        'date': serializeParam(
          _date,
          ParamType.String,
        ),
        'verified': serializeParam(
          _verified,
          ParamType.bool,
        ),
        'images': serializeParam(
          _images,
          ParamType.String,
          isList: true,
        ),
      }.withoutNulls;

  static ProductReviewStruct fromSerializableMap(Map<String, dynamic> data) =>
      ProductReviewStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        rating: deserializeParam(
          data['rating'],
          ParamType.int,
          false,
        ),
        review: deserializeParam(
          data['review'],
          ParamType.String,
          false,
        ),
        date: deserializeParam(
          data['date'],
          ParamType.String,
          false,
        ),
        verified: deserializeParam(
          data['verified'],
          ParamType.bool,
          false,
        ),
        images: deserializeParam<String>(
          data['images'],
          ParamType.String,
          true,
        ),
      );

  @override
  String toString() => 'ProductReviewStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is ProductReviewStruct &&
        id == other.id &&
        name == other.name &&
        title == other.title &&
        rating == other.rating &&
        review == other.review &&
        date == other.date &&
        verified == other.verified &&
        listEquality.equals(images, other.images);
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        name,
        title,
        rating,
        review,
        date,
        verified,
        const ListEquality().hash(images)
      ]);
}

ProductReviewStruct createProductReviewStruct({
  int? id,
  String? name,
  String? title,
  int? rating,
  String? review,
  String? date,
  bool? verified,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ProductReviewStruct(
      id: id,
      name: name,
      title: title,
      rating: rating,
      review: review,
      date: date,
      verified: verified,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ProductReviewStruct? updateProductReviewStruct(
  ProductReviewStruct? productReview, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    productReview
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addProductReviewStructData(
  Map<String, dynamic> firestoreData,
  ProductReviewStruct? productReview,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (productReview == null) {
    return;
  }
  if (productReview.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && productReview.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final productReviewData =
      getProductReviewFirestoreData(productReview, forFieldValue);
  final nestedData =
      productReviewData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = productReview.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getProductReviewFirestoreData(
  ProductReviewStruct? productReview, [
  bool forFieldValue = false,
]) {
  if (productReview == null) {
    return {};
  }
  final firestoreData = mapToFirestore(productReview.toMap());

  // Add any Firestore field values
  mapToFirestore(productReview.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getProductReviewListFirestoreData(
  List<ProductReviewStruct>? productReviews,
) =>
    productReviews
        ?.map((e) => getProductReviewFirestoreData(e, true))
        .toList() ??
    [];
