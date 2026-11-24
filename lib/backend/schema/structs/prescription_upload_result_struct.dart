// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct PrescriptionUploadResult
class PrescriptionUploadResultStruct extends FFFirebaseStruct {
  PrescriptionUploadResultStruct({
    /// PrescriptionUploadResult.statusCode
    int? statusCode,

    /// PrescriptionUploadResult.success
    bool? success,

    /// PrescriptionUploadResult.fileId
    String? fileId,

    /// PrescriptionUploadResult.errorMessage
    String? errorMessage,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _statusCode = statusCode,
        _success = success,
        _fileId = fileId,
        _errorMessage = errorMessage,
        super(firestoreUtilData);

  // "statusCode" field.
  int? _statusCode;
  int get statusCode => _statusCode ?? 0;
  set statusCode(int? val) => _statusCode = val;

  void incrementStatusCode(int amount) => statusCode = statusCode + amount;

  bool hasStatusCode() => _statusCode != null;

  // "success" field.
  bool? _success;
  bool get success => _success ?? false;
  set success(bool? val) => _success = val;

  bool hasSuccess() => _success != null;

  // "fileId" field.
  String? _fileId;
  String get fileId => _fileId ?? '';
  set fileId(String? val) => _fileId = val;

  bool hasFileId() => _fileId != null;

  // "errorMessage" field.
  String? _errorMessage;
  String get errorMessage => _errorMessage ?? '';
  set errorMessage(String? val) => _errorMessage = val;

  bool hasErrorMessage() => _errorMessage != null;

  static PrescriptionUploadResultStruct fromMap(Map<String, dynamic> data) =>
      PrescriptionUploadResultStruct(
        statusCode: castToType<int>(data['statusCode']),
        success: data['success'] as bool?,
        fileId: data['fileId'] as String?,
        errorMessage: data['errorMessage'] as String?,
      );

  static PrescriptionUploadResultStruct? maybeFromMap(dynamic data) =>
      data is Map
          ? PrescriptionUploadResultStruct.fromMap(data.cast<String, dynamic>())
          : null;

  Map<String, dynamic> toMap() => {
        'statusCode': _statusCode,
        'success': _success,
        'fileId': _fileId,
        'errorMessage': _errorMessage,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'statusCode': serializeParam(
          _statusCode,
          ParamType.int,
        ),
        'success': serializeParam(
          _success,
          ParamType.bool,
        ),
        'fileId': serializeParam(
          _fileId,
          ParamType.String,
        ),
        'errorMessage': serializeParam(
          _errorMessage,
          ParamType.String,
        ),
      }.withoutNulls;

  static PrescriptionUploadResultStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      PrescriptionUploadResultStruct(
        statusCode: deserializeParam(
          data['statusCode'],
          ParamType.int,
          false,
        ),
        success: deserializeParam(
          data['success'],
          ParamType.bool,
          false,
        ),
        fileId: deserializeParam(
          data['fileId'],
          ParamType.String,
          false,
        ),
        errorMessage: deserializeParam(
          data['errorMessage'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PrescriptionUploadResultStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is PrescriptionUploadResultStruct &&
        statusCode == other.statusCode &&
        success == other.success &&
        fileId == other.fileId &&
        errorMessage == other.errorMessage;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([statusCode, success, fileId, errorMessage]);
}

PrescriptionUploadResultStruct createPrescriptionUploadResultStruct({
  int? statusCode,
  bool? success,
  String? fileId,
  String? errorMessage,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PrescriptionUploadResultStruct(
      statusCode: statusCode,
      success: success,
      fileId: fileId,
      errorMessage: errorMessage,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PrescriptionUploadResultStruct? updatePrescriptionUploadResultStruct(
  PrescriptionUploadResultStruct? prescriptionUploadResult, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    prescriptionUploadResult
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPrescriptionUploadResultStructData(
  Map<String, dynamic> firestoreData,
  PrescriptionUploadResultStruct? prescriptionUploadResult,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (prescriptionUploadResult == null) {
    return;
  }
  if (prescriptionUploadResult.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue &&
      prescriptionUploadResult.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final prescriptionUploadResultData = getPrescriptionUploadResultFirestoreData(
      prescriptionUploadResult, forFieldValue);
  final nestedData =
      prescriptionUploadResultData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      prescriptionUploadResult.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPrescriptionUploadResultFirestoreData(
  PrescriptionUploadResultStruct? prescriptionUploadResult, [
  bool forFieldValue = false,
]) {
  if (prescriptionUploadResult == null) {
    return {};
  }
  final firestoreData = mapToFirestore(prescriptionUploadResult.toMap());

  // Add any Firestore field values
  mapToFirestore(prescriptionUploadResult.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPrescriptionUploadResultListFirestoreData(
  List<PrescriptionUploadResultStruct>? prescriptionUploadResults,
) =>
    prescriptionUploadResults
        ?.map((e) => getPrescriptionUploadResultFirestoreData(e, true))
        .toList() ??
    [];
