// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Struct AddressData
class AddressDataStruct extends FFFirebaseStruct {
  AddressDataStruct({
    /// AddressData.id
    String? id,

    /// AddressData.type
    String? type,

    /// AddressData.fullName
    String? fullName,

    /// AddressData.mobile
    String? mobile,

    /// AddressData.country
    String? country,

    /// AddressData.house
    String? house,

    /// AddressData.street
    String? street,

    /// AddressData.landmark
    String? landmark,

    /// AddressData.city
    String? city,

    /// AddressData.state
    String? state,

    /// AddressData.pinCode
    String? pinCode,

    /// AddressData.isDefault
    bool? isDefault,

    /// AddressData.phoneCountryCode
    String? phoneCountryCode,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _type = type,
        _fullName = fullName,
        _mobile = mobile,
        _country = country,
        _house = house,
        _street = street,
        _landmark = landmark,
        _city = city,
        _state = state,
        _pinCode = pinCode,
        _isDefault = isDefault,
        _phoneCountryCode = phoneCountryCode,
        super(firestoreUtilData);

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  set type(String? val) => _type = val;

  bool hasType() => _type != null;

  // "fullName" field.
  String? _fullName;
  String get fullName => _fullName ?? '';
  set fullName(String? val) => _fullName = val;

  bool hasFullName() => _fullName != null;

  // "mobile" field.
  String? _mobile;
  String get mobile => _mobile ?? '';
  set mobile(String? val) => _mobile = val;

  bool hasMobile() => _mobile != null;

  // "country" field.
  String? _country;
  String get country => _country ?? '';
  set country(String? val) => _country = val;

  bool hasCountry() => _country != null;

  // "house" field.
  String? _house;
  String get house => _house ?? '';
  set house(String? val) => _house = val;

  bool hasHouse() => _house != null;

  // "street" field.
  String? _street;
  String get street => _street ?? '';
  set street(String? val) => _street = val;

  bool hasStreet() => _street != null;

  // "landmark" field.
  String? _landmark;
  String get landmark => _landmark ?? '';
  set landmark(String? val) => _landmark = val;

  bool hasLandmark() => _landmark != null;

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

  // "pinCode" field.
  String? _pinCode;
  String get pinCode => _pinCode ?? '';
  set pinCode(String? val) => _pinCode = val;

  bool hasPinCode() => _pinCode != null;

  // "isDefault" field.
  bool? _isDefault;
  bool get isDefault => _isDefault ?? false;
  set isDefault(bool? val) => _isDefault = val;

  bool hasIsDefault() => _isDefault != null;

  // "phoneCountryCode" field.
  String? _phoneCountryCode;
  String get phoneCountryCode => _phoneCountryCode ?? '';
  set phoneCountryCode(String? val) => _phoneCountryCode = val;

  bool hasPhoneCountryCode() => _phoneCountryCode != null;

  static AddressDataStruct fromMap(Map<String, dynamic> data) =>
      AddressDataStruct(
        id: data['id'] as String?,
        type: data['type'] as String?,
        fullName: data['fullName'] as String?,
        mobile: data['mobile'] as String?,
        country: data['country'] as String?,
        house: data['house'] as String?,
        street: data['street'] as String?,
        landmark: data['landmark'] as String?,
        city: data['city'] as String?,
        state: data['state'] as String?,
        pinCode: data['pinCode'] as String?,
        isDefault: data['isDefault'] as bool?,
        phoneCountryCode: data['phoneCountryCode'] as String?,
      );

  static AddressDataStruct? maybeFromMap(dynamic data) => data is Map
      ? AddressDataStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'type': _type,
        'fullName': _fullName,
        'mobile': _mobile,
        'country': _country,
        'house': _house,
        'street': _street,
        'landmark': _landmark,
        'city': _city,
        'state': _state,
        'pinCode': _pinCode,
        'isDefault': _isDefault,
        'phoneCountryCode': _phoneCountryCode,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'type': serializeParam(
          _type,
          ParamType.String,
        ),
        'fullName': serializeParam(
          _fullName,
          ParamType.String,
        ),
        'mobile': serializeParam(
          _mobile,
          ParamType.String,
        ),
        'country': serializeParam(
          _country,
          ParamType.String,
        ),
        'house': serializeParam(
          _house,
          ParamType.String,
        ),
        'street': serializeParam(
          _street,
          ParamType.String,
        ),
        'landmark': serializeParam(
          _landmark,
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
        'pinCode': serializeParam(
          _pinCode,
          ParamType.String,
        ),
        'isDefault': serializeParam(
          _isDefault,
          ParamType.bool,
        ),
        'phoneCountryCode': serializeParam(
          _phoneCountryCode,
          ParamType.String,
        ),
      }.withoutNulls;

  static AddressDataStruct fromSerializableMap(Map<String, dynamic> data) =>
      AddressDataStruct(
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
        type: deserializeParam(
          data['type'],
          ParamType.String,
          false,
        ),
        fullName: deserializeParam(
          data['fullName'],
          ParamType.String,
          false,
        ),
        mobile: deserializeParam(
          data['mobile'],
          ParamType.String,
          false,
        ),
        country: deserializeParam(
          data['country'],
          ParamType.String,
          false,
        ),
        house: deserializeParam(
          data['house'],
          ParamType.String,
          false,
        ),
        street: deserializeParam(
          data['street'],
          ParamType.String,
          false,
        ),
        landmark: deserializeParam(
          data['landmark'],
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
        pinCode: deserializeParam(
          data['pinCode'],
          ParamType.String,
          false,
        ),
        isDefault: deserializeParam(
          data['isDefault'],
          ParamType.bool,
          false,
        ),
        phoneCountryCode: deserializeParam(
          data['phoneCountryCode'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'AddressDataStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is AddressDataStruct &&
        id == other.id &&
        type == other.type &&
        fullName == other.fullName &&
        mobile == other.mobile &&
        country == other.country &&
        house == other.house &&
        street == other.street &&
        landmark == other.landmark &&
        city == other.city &&
        state == other.state &&
        pinCode == other.pinCode &&
        isDefault == other.isDefault &&
        phoneCountryCode == other.phoneCountryCode;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        type,
        fullName,
        mobile,
        country,
        house,
        street,
        landmark,
        city,
        state,
        pinCode,
        isDefault,
        phoneCountryCode
      ]);
}

AddressDataStruct createAddressDataStruct({
  String? id,
  String? type,
  String? fullName,
  String? mobile,
  String? country,
  String? house,
  String? street,
  String? landmark,
  String? city,
  String? state,
  String? pinCode,
  bool? isDefault,
  String? phoneCountryCode,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    AddressDataStruct(
      id: id,
      type: type,
      fullName: fullName,
      mobile: mobile,
      country: country,
      house: house,
      street: street,
      landmark: landmark,
      city: city,
      state: state,
      pinCode: pinCode,
      isDefault: isDefault,
      phoneCountryCode: phoneCountryCode,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

AddressDataStruct? updateAddressDataStruct(
  AddressDataStruct? addressData, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    addressData
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addAddressDataStructData(
  Map<String, dynamic> firestoreData,
  AddressDataStruct? addressData,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (addressData == null) {
    return;
  }
  if (addressData.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && addressData.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final addressDataData =
      getAddressDataFirestoreData(addressData, forFieldValue);
  final nestedData =
      addressDataData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = addressData.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getAddressDataFirestoreData(
  AddressDataStruct? addressData, [
  bool forFieldValue = false,
]) {
  if (addressData == null) {
    return {};
  }
  final firestoreData = mapToFirestore(addressData.toMap());

  // Add any Firestore field values
  mapToFirestore(addressData.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getAddressDataListFirestoreData(
  List<AddressDataStruct>? addressDatas,
) =>
    addressDatas?.map((e) => getAddressDataFirestoreData(e, true)).toList() ??
    [];
