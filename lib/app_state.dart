import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _cartToken = prefs.getString('ff_cartToken') ?? _cartToken;
    });
    _safeInit(() {
      _wishlistProductIds = prefs
              .getStringList('ff_wishlistProductIds')
              ?.map(int.parse)
              .toList() ??
          _wishlistProductIds;
    });
    _safeInit(() {
      _profileAvatar = prefs.getString('ff_profileAvatar') ?? _profileAvatar;
    });
    _safeInit(() {
      _profileFullName =
          prefs.getString('ff_profileFullName') ?? _profileFullName;
    });
    _safeInit(() {
      _wooCustomerEmail =
          prefs.getString('ff_wooCustomerEmail') ?? _wooCustomerEmail;
    });
    _safeInit(() {
      _onboardingSeen = prefs.getBool('ff_onboardingSeen') ?? _onboardingSeen;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _userDiet = '';
  String get userDiet => _userDiet;
  set userDiet(String value) {
    _userDiet = value;
  }

  List<String> _userAllergens = [];
  List<String> get userAllergens => _userAllergens;
  set userAllergens(List<String> value) {
    _userAllergens = value;
  }

  void addToUserAllergens(String value) {
    userAllergens.add(value);
  }

  void removeFromUserAllergens(String value) {
    userAllergens.remove(value);
  }

  void removeAtIndexFromUserAllergens(int index) {
    userAllergens.removeAt(index);
  }

  void updateUserAllergensAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    userAllergens[index] = updateFn(_userAllergens[index]);
  }

  void insertAtIndexInUserAllergens(int index, String value) {
    userAllergens.insert(index, value);
  }

  List<String> _userIngredientDislikes = [];
  List<String> get userIngredientDislikes => _userIngredientDislikes;
  set userIngredientDislikes(List<String> value) {
    _userIngredientDislikes = value;
  }

  void addToUserIngredientDislikes(String value) {
    userIngredientDislikes.add(value);
  }

  void removeFromUserIngredientDislikes(String value) {
    userIngredientDislikes.remove(value);
  }

  void removeAtIndexFromUserIngredientDislikes(int index) {
    userIngredientDislikes.removeAt(index);
  }

  void updateUserIngredientDislikesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    userIngredientDislikes[index] = updateFn(_userIngredientDislikes[index]);
  }

  void insertAtIndexInUserIngredientDislikes(int index, String value) {
    userIngredientDislikes.insert(index, value);
  }

  /// App state cartToken
  String _cartToken = '';
  String get cartToken => _cartToken;
  set cartToken(String value) {
    _cartToken = value;
    prefs.setString('ff_cartToken', value);
  }

  /// App state wishlistProductIds
  List<int> _wishlistProductIds = [];
  List<int> get wishlistProductIds => _wishlistProductIds;
  set wishlistProductIds(List<int> value) {
    _wishlistProductIds = value;
    prefs.setStringList(
        'ff_wishlistProductIds', value.map((x) => x.toString()).toList());
  }

  void addToWishlistProductIds(int value) {
    wishlistProductIds.add(value);
    prefs.setStringList('ff_wishlistProductIds',
        _wishlistProductIds.map((x) => x.toString()).toList());
  }

  void removeFromWishlistProductIds(int value) {
    wishlistProductIds.remove(value);
    prefs.setStringList('ff_wishlistProductIds',
        _wishlistProductIds.map((x) => x.toString()).toList());
  }

  void removeAtIndexFromWishlistProductIds(int index) {
    wishlistProductIds.removeAt(index);
    prefs.setStringList('ff_wishlistProductIds',
        _wishlistProductIds.map((x) => x.toString()).toList());
  }

  void updateWishlistProductIdsAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    wishlistProductIds[index] = updateFn(_wishlistProductIds[index]);
    prefs.setStringList('ff_wishlistProductIds',
        _wishlistProductIds.map((x) => x.toString()).toList());
  }

  void insertAtIndexInWishlistProductIds(int index, int value) {
    wishlistProductIds.insert(index, value);
    prefs.setStringList('ff_wishlistProductIds',
        _wishlistProductIds.map((x) => x.toString()).toList());
  }

  /// App state profilePhoneInternational
  String _profilePhoneInternational = '';
  String get profilePhoneInternational => _profilePhoneInternational;
  set profilePhoneInternational(String value) {
    _profilePhoneInternational = value;
  }

  /// App state cartBadgeCount
  int _cartBadgeCount = 0;
  int get cartBadgeCount => _cartBadgeCount;
  set cartBadgeCount(int value) {
    _cartBadgeCount = value;
  }

  /// App state addresses
  List<AddressDataStruct> _addresses = [];
  List<AddressDataStruct> get addresses => _addresses;
  set addresses(List<AddressDataStruct> value) {
    _addresses = value;
  }

  void addToAddresses(AddressDataStruct value) {
    addresses.add(value);
  }

  void removeFromAddresses(AddressDataStruct value) {
    addresses.remove(value);
  }

  void removeAtIndexFromAddresses(int index) {
    addresses.removeAt(index);
  }

  void updateAddressesAtIndex(
    int index,
    AddressDataStruct Function(AddressDataStruct) updateFn,
  ) {
    addresses[index] = updateFn(_addresses[index]);
  }

  void insertAtIndexInAddresses(int index, AddressDataStruct value) {
    addresses.insert(index, value);
  }

  /// App state selectedAddressId
  String _selectedAddressId = '';
  String get selectedAddressId => _selectedAddressId;
  set selectedAddressId(String value) {
    _selectedAddressId = value;
  }

  /// App state addressPhoneInternational
  String _addressPhoneInternational = '';
  String get addressPhoneInternational => _addressPhoneInternational;
  set addressPhoneInternational(String value) {
    _addressPhoneInternational = value;
  }

  /// App state addressPhoneCountryCode
  String _addressPhoneCountryCode = '+91';
  String get addressPhoneCountryCode => _addressPhoneCountryCode;
  set addressPhoneCountryCode(String value) {
    _addressPhoneCountryCode = value;
  }

  /// App state addressPhoneValid
  bool _addressPhoneValid = false;
  bool get addressPhoneValid => _addressPhoneValid;
  set addressPhoneValid(bool value) {
    _addressPhoneValid = value;
  }

  /// App state saveAddressError
  String _saveAddressError = '';
  String get saveAddressError => _saveAddressError;
  set saveAddressError(String value) {
    _saveAddressError = value;
  }

  /// App state selectedLensProductId
  int _selectedLensProductId = 0;
  int get selectedLensProductId => _selectedLensProductId;
  set selectedLensProductId(int value) {
    _selectedLensProductId = value;
  }

  /// App state selectedLensBrand
  String _selectedLensBrand = '';
  String get selectedLensBrand => _selectedLensBrand;
  set selectedLensBrand(String value) {
    _selectedLensBrand = value;
  }

  /// App state selectedLensType
  String _selectedLensType = '';
  String get selectedLensType => _selectedLensType;
  set selectedLensType(String value) {
    _selectedLensType = value;
  }

  /// App state selectedLensPackage
  String _selectedLensPackage = '';
  String get selectedLensPackage => _selectedLensPackage;
  set selectedLensPackage(String value) {
    _selectedLensPackage = value;
  }

  /// App state selectedLensRegularPrice
  String _selectedLensRegularPrice = '';
  String get selectedLensRegularPrice => _selectedLensRegularPrice;
  set selectedLensRegularPrice(String value) {
    _selectedLensRegularPrice = value;
  }

  /// App state selectedLensOfferPrice
  String _selectedLensOfferPrice = '';
  String get selectedLensOfferPrice => _selectedLensOfferPrice;
  set selectedLensOfferPrice(String value) {
    _selectedLensOfferPrice = value;
  }

  /// App state selectedPrescriptionMethod
  String _selectedPrescriptionMethod = '';
  String get selectedPrescriptionMethod => _selectedPrescriptionMethod;
  set selectedPrescriptionMethod(String value) {
    _selectedPrescriptionMethod = value;
  }

  /// App state selectedPrescriptionRightSphere
  String _selectedPrescriptionRightSphere = '';
  String get selectedPrescriptionRightSphere =>
      _selectedPrescriptionRightSphere;
  set selectedPrescriptionRightSphere(String value) {
    _selectedPrescriptionRightSphere = value;
  }

  /// App state selectedPrescriptionLeftSphere
  String _selectedPrescriptionLeftSphere = '';
  String get selectedPrescriptionLeftSphere => _selectedPrescriptionLeftSphere;
  set selectedPrescriptionLeftSphere(String value) {
    _selectedPrescriptionLeftSphere = value;
  }

  /// App state selectedPrescriptionRightCylinder
  String _selectedPrescriptionRightCylinder = '';
  String get selectedPrescriptionRightCylinder =>
      _selectedPrescriptionRightCylinder;
  set selectedPrescriptionRightCylinder(String value) {
    _selectedPrescriptionRightCylinder = value;
  }

  /// App state selectedPrescriptionLeftCylinder
  String _selectedPrescriptionLeftCylinder = '';
  String get selectedPrescriptionLeftCylinder =>
      _selectedPrescriptionLeftCylinder;
  set selectedPrescriptionLeftCylinder(String value) {
    _selectedPrescriptionLeftCylinder = value;
  }

  /// App state selectedPrescriptionAcknowledged
  bool _selectedPrescriptionAcknowledged = false;
  bool get selectedPrescriptionAcknowledged =>
      _selectedPrescriptionAcknowledged;
  set selectedPrescriptionAcknowledged(bool value) {
    _selectedPrescriptionAcknowledged = value;
  }

  /// App state selectedPrescriptionUrl
  String _selectedPrescriptionUrl = '';
  String get selectedPrescriptionUrl => _selectedPrescriptionUrl;
  set selectedPrescriptionUrl(String value) {
    _selectedPrescriptionUrl = value;
  }

  /// App state selectedPrescriptionRightAxis
  String _selectedPrescriptionRightAxis = '';
  String get selectedPrescriptionRightAxis => _selectedPrescriptionRightAxis;
  set selectedPrescriptionRightAxis(String value) {
    _selectedPrescriptionRightAxis = value;
  }

  /// App state selectedPrescriptionLeftAxis
  String _selectedPrescriptionLeftAxis = '';
  String get selectedPrescriptionLeftAxis => _selectedPrescriptionLeftAxis;
  set selectedPrescriptionLeftAxis(String value) {
    _selectedPrescriptionLeftAxis = value;
  }

  /// App state selectedPrescriptionRightAdd
  String _selectedPrescriptionRightAdd = '';
  String get selectedPrescriptionRightAdd => _selectedPrescriptionRightAdd;
  set selectedPrescriptionRightAdd(String value) {
    _selectedPrescriptionRightAdd = value;
  }

  /// App state selectedPrescriptionLeftAdd
  String _selectedPrescriptionLeftAdd = '';
  String get selectedPrescriptionLeftAdd => _selectedPrescriptionLeftAdd;
  set selectedPrescriptionLeftAdd(String value) {
    _selectedPrescriptionLeftAdd = value;
  }

  /// App state selectedPrescriptionPd
  String _selectedPrescriptionPd = '';
  String get selectedPrescriptionPd => _selectedPrescriptionPd;
  set selectedPrescriptionPd(String value) {
    _selectedPrescriptionPd = value;
  }

  /// App state profileAvatar
  String _profileAvatar = 'male';
  String get profileAvatar => _profileAvatar;
  set profileAvatar(String value) {
    _profileAvatar = value;
    prefs.setString('ff_profileAvatar', value);
  }

  /// App state profileFullName
  String _profileFullName = '';
  String get profileFullName => _profileFullName;
  set profileFullName(String value) {
    _profileFullName = value;
    prefs.setString('ff_profileFullName', value);
  }

  /// App state wooCustomerEmail
  String _wooCustomerEmail = '';
  String get wooCustomerEmail => _wooCustomerEmail;
  set wooCustomerEmail(String value) {
    _wooCustomerEmail = value;
    prefs.setString('ff_wooCustomerEmail', value);
  }

  /// App state onboardingSeen
  bool _onboardingSeen = false;
  bool get onboardingSeen => _onboardingSeen;
  set onboardingSeen(bool value) {
    _onboardingSeen = value;
    prefs.setBool('ff_onboardingSeen', value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
