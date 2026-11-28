// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct WooOrderImage
class WooOrderImageStruct extends FFFirebaseStruct {
  WooOrderImageStruct({
    /// WooOrderImage.src
    String? src,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _src = src,
        super(firestoreUtilData);

  // "src" field.
  String? _src;
  String get src => _src ?? '';
  set src(String? val) => _src = val;

  bool hasSrc() => _src != null;

  static WooOrderImageStruct fromMap(Map<String, dynamic> data) =>
      WooOrderImageStruct(
        src: data['src'] as String?,
      );

  static WooOrderImageStruct? maybeFromMap(dynamic data) => data is Map
      ? WooOrderImageStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'src': _src,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'src': serializeParam(
          _src,
          ParamType.String,
        ),
      }.withoutNulls;

  static WooOrderImageStruct fromSerializableMap(Map<String, dynamic> data) =>
      WooOrderImageStruct(
        src: deserializeParam(
          data['src'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'WooOrderImageStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is WooOrderImageStruct && src == other.src;
  }

  @override
  int get hashCode => const ListEquality().hash([src]);
}

WooOrderImageStruct createWooOrderImageStruct({
  String? src,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    WooOrderImageStruct(
      src: src,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

WooOrderImageStruct? updateWooOrderImageStruct(
  WooOrderImageStruct? wooOrderImage, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    wooOrderImage
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addWooOrderImageStructData(
  Map<String, dynamic> firestoreData,
  WooOrderImageStruct? wooOrderImage,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (wooOrderImage == null) {
    return;
  }
  if (wooOrderImage.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && wooOrderImage.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final wooOrderImageData =
      getWooOrderImageFirestoreData(wooOrderImage, forFieldValue);
  final nestedData =
      wooOrderImageData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = wooOrderImage.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getWooOrderImageFirestoreData(
  WooOrderImageStruct? wooOrderImage, [
  bool forFieldValue = false,
]) {
  if (wooOrderImage == null) {
    return {};
  }
  final firestoreData = mapToFirestore(wooOrderImage.toMap());

  // Add any Firestore field values
  mapToFirestore(wooOrderImage.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getWooOrderImageListFirestoreData(
  List<WooOrderImageStruct>? wooOrderImages,
) =>
    wooOrderImages
        ?.map((e) => getWooOrderImageFirestoreData(e, true))
        .toList() ??
    [];
