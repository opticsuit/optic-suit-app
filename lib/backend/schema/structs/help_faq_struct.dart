// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct HelpFaq
class HelpFaqStruct extends FFFirebaseStruct {
  HelpFaqStruct({
    /// HelpFaq.topic
    String? topic,

    /// HelpFaq.question
    String? question,

    /// HelpFaq.answer
    String? answer,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _topic = topic,
        _question = question,
        _answer = answer,
        super(firestoreUtilData);

  // "topic" field.
  String? _topic;
  String get topic => _topic ?? '';
  set topic(String? val) => _topic = val;

  bool hasTopic() => _topic != null;

  // "question" field.
  String? _question;
  String get question => _question ?? '';
  set question(String? val) => _question = val;

  bool hasQuestion() => _question != null;

  // "answer" field.
  String? _answer;
  String get answer => _answer ?? '';
  set answer(String? val) => _answer = val;

  bool hasAnswer() => _answer != null;

  static HelpFaqStruct fromMap(Map<String, dynamic> data) => HelpFaqStruct(
        topic: data['topic'] as String?,
        question: data['question'] as String?,
        answer: data['answer'] as String?,
      );

  static HelpFaqStruct? maybeFromMap(dynamic data) =>
      data is Map ? HelpFaqStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'topic': _topic,
        'question': _question,
        'answer': _answer,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'topic': serializeParam(
          _topic,
          ParamType.String,
        ),
        'question': serializeParam(
          _question,
          ParamType.String,
        ),
        'answer': serializeParam(
          _answer,
          ParamType.String,
        ),
      }.withoutNulls;

  static HelpFaqStruct fromSerializableMap(Map<String, dynamic> data) =>
      HelpFaqStruct(
        topic: deserializeParam(
          data['topic'],
          ParamType.String,
          false,
        ),
        question: deserializeParam(
          data['question'],
          ParamType.String,
          false,
        ),
        answer: deserializeParam(
          data['answer'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'HelpFaqStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is HelpFaqStruct &&
        topic == other.topic &&
        question == other.question &&
        answer == other.answer;
  }

  @override
  int get hashCode => const ListEquality().hash([topic, question, answer]);
}

HelpFaqStruct createHelpFaqStruct({
  String? topic,
  String? question,
  String? answer,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    HelpFaqStruct(
      topic: topic,
      question: question,
      answer: answer,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

HelpFaqStruct? updateHelpFaqStruct(
  HelpFaqStruct? helpFaq, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    helpFaq
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addHelpFaqStructData(
  Map<String, dynamic> firestoreData,
  HelpFaqStruct? helpFaq,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (helpFaq == null) {
    return;
  }
  if (helpFaq.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && helpFaq.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final helpFaqData = getHelpFaqFirestoreData(helpFaq, forFieldValue);
  final nestedData = helpFaqData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = helpFaq.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getHelpFaqFirestoreData(
  HelpFaqStruct? helpFaq, [
  bool forFieldValue = false,
]) {
  if (helpFaq == null) {
    return {};
  }
  final firestoreData = mapToFirestore(helpFaq.toMap());

  // Add any Firestore field values
  mapToFirestore(helpFaq.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getHelpFaqListFirestoreData(
  List<HelpFaqStruct>? helpFaqs,
) =>
    helpFaqs?.map((e) => getHelpFaqFirestoreData(e, true)).toList() ?? [];
