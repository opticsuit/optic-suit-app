// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct ProductColoursResponse
class ProductColoursResponseStruct extends FFFirebaseStruct {
  ProductColoursResponseStruct({
    /// ProductColoursResponse.model_code
    String? modelCode,

    /// ProductColoursResponse.source
    String? source,

    /// ProductColoursResponse.colours
    List<ProductColourStruct>? colours,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _modelCode = modelCode,
        _source = source,
        _colours = colours,
        super(firestoreUtilData);

  // "model_code" field.
  String? _modelCode;
  String get modelCode => _modelCode ?? '';
  set modelCode(String? val) => _modelCode = val;

  bool hasModelCode() => _modelCode != null;

  // "source" field.
  String? _source;
  String get source => _source ?? '';
  set source(String? val) => _source = val;

  bool hasSource() => _source != null;

  // "colours" field.
  List<ProductColourStruct>? _colours;
  List<ProductColourStruct> get colours => _colours ?? const [];
  set colours(List<ProductColourStruct>? val) => _colours = val;

  void updateColours(Function(List<ProductColourStruct>) updateFn) {
    updateFn(_colours ??= []);
  }

  bool hasColours() => _colours != null;

  static ProductColoursResponseStruct fromMap(Map<String, dynamic> data) =>
      ProductColoursResponseStruct(
        modelCode: data['model_code'] as String?,
        source: data['source'] as String?,
        colours: getStructList(
          data['colours'],
          ProductColourStruct.fromMap,
        ),
      );

  static ProductColoursResponseStruct? maybeFromMap(dynamic data) => data is Map
      ? ProductColoursResponseStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'model_code': _modelCode,
        'source': _source,
        'colours': _colours?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'model_code': serializeParam(
          _modelCode,
          ParamType.String,
        ),
        'source': serializeParam(
          _source,
          ParamType.String,
        ),
        'colours': serializeParam(
          _colours,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static ProductColoursResponseStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ProductColoursResponseStruct(
        modelCode: deserializeParam(
          data['model_code'],
          ParamType.String,
          false,
        ),
        source: deserializeParam(
          data['source'],
          ParamType.String,
          false,
        ),
        colours: deserializeStructParam<ProductColourStruct>(
          data['colours'],
          ParamType.DataStruct,
          true,
          structBuilder: ProductColourStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'ProductColoursResponseStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is ProductColoursResponseStruct &&
        modelCode == other.modelCode &&
        source == other.source &&
        listEquality.equals(colours, other.colours);
  }

  @override
  int get hashCode => const ListEquality()
      .hash([modelCode, source, const ListEquality().hash(colours)]);
}

ProductColoursResponseStruct createProductColoursResponseStruct({
  String? modelCode,
  String? source,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ProductColoursResponseStruct(
      modelCode: modelCode,
      source: source,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ProductColoursResponseStruct? updateProductColoursResponseStruct(
  ProductColoursResponseStruct? productColoursResponse, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    productColoursResponse
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addProductColoursResponseStructData(
  Map<String, dynamic> firestoreData,
  ProductColoursResponseStruct? productColoursResponse,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (productColoursResponse == null) {
    return;
  }
  if (productColoursResponse.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue &&
      productColoursResponse.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final productColoursResponseData = getProductColoursResponseFirestoreData(
      productColoursResponse, forFieldValue);
  final nestedData =
      productColoursResponseData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      productColoursResponse.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getProductColoursResponseFirestoreData(
  ProductColoursResponseStruct? productColoursResponse, [
  bool forFieldValue = false,
]) {
  if (productColoursResponse == null) {
    return {};
  }
  final firestoreData = mapToFirestore(productColoursResponse.toMap());

  // Add any Firestore field values
  mapToFirestore(productColoursResponse.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getProductColoursResponseListFirestoreData(
  List<ProductColoursResponseStruct>? productColoursResponses,
) =>
    productColoursResponses
        ?.map((e) => getProductColoursResponseFirestoreData(e, true))
        .toList() ??
    [];
