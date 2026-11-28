// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct WooOrderAddress
class WooOrderAddressStruct extends FFFirebaseStruct {
  WooOrderAddressStruct({
    /// WooOrderAddress.first_name
    String? firstName,

    /// WooOrderAddress.last_name
    String? lastName,

    /// WooOrderAddress.address_1
    String? address1,

    /// WooOrderAddress.address_2
    String? address2,

    /// WooOrderAddress.city
    String? city,

    /// WooOrderAddress.state
    String? state,

    /// WooOrderAddress.postcode
    String? postcode,

    /// WooOrderAddress.country
    String? country,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _firstName = firstName,
        _lastName = lastName,
        _address1 = address1,
        _address2 = address2,
        _city = city,
        _state = state,
        _postcode = postcode,
        _country = country,
        super(firestoreUtilData);

  // "first_name" field.
  String? _firstName;
  String get firstName => _firstName ?? '';
  set firstName(String? val) => _firstName = val;

  bool hasFirstName() => _firstName != null;

  // "last_name" field.
  String? _lastName;
  String get lastName => _lastName ?? '';
  set lastName(String? val) => _lastName = val;

  bool hasLastName() => _lastName != null;

  // "address_1" field.
  String? _address1;
  String get address1 => _address1 ?? '';
  set address1(String? val) => _address1 = val;

  bool hasAddress1() => _address1 != null;

  // "address_2" field.
  String? _address2;
  String get address2 => _address2 ?? '';
  set address2(String? val) => _address2 = val;

  bool hasAddress2() => _address2 != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  set city(String? val) => _city = val;

  bool hasCity() => _city != null;

  // "state" field.
  String? _state;
  String get state => _state ?? '';
  set state(String? val) => _state = val;

  bool hasState() => _state != null;

  // "postcode" field.
  String? _postcode;
  String get postcode => _postcode ?? '';
  set postcode(String? val) => _postcode = val;

  bool hasPostcode() => _postcode != null;

  // "country" field.
  String? _country;
  String get country => _country ?? '';
  set country(String? val) => _country = val;

  bool hasCountry() => _country != null;

  static WooOrderAddressStruct fromMap(Map<String, dynamic> data) =>
      WooOrderAddressStruct(
        firstName: data['first_name'] as String?,
        lastName: data['last_name'] as String?,
        address1: data['address_1'] as String?,
        address2: data['address_2'] as String?,
        city: data['city'] as String?,
        state: data['state'] as String?,
        postcode: data['postcode'] as String?,
        country: data['country'] as String?,
      );

  static WooOrderAddressStruct? maybeFromMap(dynamic data) => data is Map
      ? WooOrderAddressStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'first_name': _firstName,
        'last_name': _lastName,
        'address_1': _address1,
        'address_2': _address2,
        'city': _city,
        'state': _state,
        'postcode': _postcode,
        'country': _country,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'first_name': serializeParam(
          _firstName,
          ParamType.String,
        ),
        'last_name': serializeParam(
          _lastName,
          ParamType.String,
        ),
        'address_1': serializeParam(
          _address1,
          ParamType.String,
        ),
        'address_2': serializeParam(
          _address2,
          ParamType.String,
        ),
        'city': serializeParam(
          _city,
          ParamType.String,
        ),
        'state': serializeParam(
          _state,
          ParamType.String,
        ),
        'postcode': serializeParam(
          _postcode,
          ParamType.String,
        ),
        'country': serializeParam(
          _country,
          ParamType.String,
        ),
      }.withoutNulls;

  static WooOrderAddressStruct fromSerializableMap(Map<String, dynamic> data) =>
      WooOrderAddressStruct(
        firstName: deserializeParam(
          data['first_name'],
          ParamType.String,
          false,
        ),
        lastName: deserializeParam(
          data['last_name'],
          ParamType.String,
          false,
        ),
        address1: deserializeParam(
          data['address_1'],
          ParamType.String,
          false,
        ),
        address2: deserializeParam(
          data['address_2'],
          ParamType.String,
          false,
        ),
        city: deserializeParam(
          data['city'],
          ParamType.String,
          false,
        ),
        state: deserializeParam(
          data['state'],
          ParamType.String,
          false,
        ),
        postcode: deserializeParam(
          data['postcode'],
          ParamType.String,
          false,
        ),
        country: deserializeParam(
          data['country'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'WooOrderAddressStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is WooOrderAddressStruct &&
        firstName == other.firstName &&
        lastName == other.lastName &&
        address1 == other.address1 &&
        address2 == other.address2 &&
        city == other.city &&
        state == other.state &&
        postcode == other.postcode &&
        country == other.country;
  }

  @override
  int get hashCode => const ListEquality().hash([
        firstName,
        lastName,
        address1,
        address2,
        city,
        state,
        postcode,
        country
      ]);
}

WooOrderAddressStruct createWooOrderAddressStruct({
  String? firstName,
  String? lastName,
  String? address1,
  String? address2,
  String? city,
  String? state,
  String? postcode,
  String? country,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    WooOrderAddressStruct(
      firstName: firstName,
      lastName: lastName,
      address1: address1,
      address2: address2,
      city: city,
      state: state,
      postcode: postcode,
      country: country,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

WooOrderAddressStruct? updateWooOrderAddressStruct(
  WooOrderAddressStruct? wooOrderAddress, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    wooOrderAddress
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addWooOrderAddressStructData(
  Map<String, dynamic> firestoreData,
  WooOrderAddressStruct? wooOrderAddress,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (wooOrderAddress == null) {
    return;
  }
  if (wooOrderAddress.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && wooOrderAddress.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final wooOrderAddressData =
      getWooOrderAddressFirestoreData(wooOrderAddress, forFieldValue);
  final nestedData =
      wooOrderAddressData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = wooOrderAddress.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getWooOrderAddressFirestoreData(
  WooOrderAddressStruct? wooOrderAddress, [
  bool forFieldValue = false,
]) {
  if (wooOrderAddress == null) {
    return {};
  }
  final firestoreData = mapToFirestore(wooOrderAddress.toMap());

  // Add any Firestore field values
  mapToFirestore(wooOrderAddress.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getWooOrderAddressListFirestoreData(
  List<WooOrderAddressStruct>? wooOrderAddresss,
) =>
    wooOrderAddresss
        ?.map((e) => getWooOrderAddressFirestoreData(e, true))
        .toList() ??
    [];
