import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'add_new_address_new_widget.dart' show AddNewAddressNewWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AddNewAddressNewModel extends FlutterFlowModel<AddNewAddressNewWidget> {
  ///  Local state fields for this page.

  String? selectedAddressType = 'Home';

  bool? setAsDefault = false;

  bool? savingAddress = false;

  String? saveAddressId = '';

  bool? saveAddressIsDefault = false;

  String? editPhoneCountryCode = '+91';

  String? editPhoneNumber = '';

  String? checkoutSaveName = '';

  String? checkoutSaveEmail = '';

  String? checkoutSavePhone = '';

  String? checkoutSaveCountry = '';

  String? checkoutSaveAddress1 = '';

  String? checkoutSaveAddress2 = '';

  String? checkoutSaveCity = '';

  String? checkoutSaveState = '';

  String? checkoutSavePostcode = '';

  String? editWooName = '';

  String? editWooEmail = '';

  String? fetchedNewAddressName = '';

  String? fetchedNewAddressPhone = '';

  String? originalEditName = '';

  String? originalEditPhone = '';

  String? originalEditCountry = '';

  String? originalEditAddress1 = '';

  String? originalEditHouse = '';

  String? originalEditStreet = '';

  String? originalEditCity = '';

  String? originalEditState = '';

  String? originalEditPostcode = '';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Stores action output result for [Custom Action - getWooJwt] action in AddNewAddressNew widget.
  String? editAddressProfileJwt;
  // Stores action output result for [Backend Call - API (WooGetProfile)] action in AddNewAddressNew widget.
  ApiCallResponse? editAddressProfileResponse;
  // Stores action output result for [Custom Action - getWooJwt] action in AddNewAddressNew widget.
  String? newAddressProfileJwt;
  // Stores action output result for [Backend Call - API (WooGetProfile)] action in AddNewAddressNew widget.
  ApiCallResponse? newAddressProfileResponse;
  // State field(s) for recipientNameInput widget.
  FocusNode? recipientNameInputFocusNode;
  TextEditingController? recipientNameInputTextController;
  String? Function(BuildContext, String?)?
      recipientNameInputTextControllerValidator;
  String? _recipientNameInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter your full name';
    }

    return null;
  }

  // State field(s) for addressEmailInput widget.
  FocusNode? addressEmailInputFocusNode;
  TextEditingController? addressEmailInputTextController;
  String? Function(BuildContext, String?)?
      addressEmailInputTextControllerValidator;
  String? _addressEmailInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter your email address';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Has to be a valid email address.';
    }
    return null;
  }

  // State field(s) for callingCodeInput widget.
  String? callingCodeInputValue;
  FormFieldController<String>? callingCodeInputValueController;
  // State field(s) for mobileNumberInput widget.
  FocusNode? mobileNumberInputFocusNode;
  TextEditingController? mobileNumberInputTextController;
  String? Function(BuildContext, String?)?
      mobileNumberInputTextControllerValidator;
  String? _mobileNumberInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter your mobile number';
    }

    if (!RegExp('^\\+?[0-9][0-9 ()-]{6,18}[0-9]\$').hasMatch(val)) {
      return 'Enter a valid mobile number';
    }
    return null;
  }

  // State field(s) for countryInput widget.
  FocusNode? countryInputFocusNode;
  TextEditingController? countryInputTextController;
  String? Function(BuildContext, String?)? countryInputTextControllerValidator;
  String? _countryInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter your country';
    }

    return null;
  }

  // State field(s) for houseInput widget.
  FocusNode? houseInputFocusNode;
  TextEditingController? houseInputTextController;
  String? Function(BuildContext, String?)? houseInputTextControllerValidator;
  String? _houseInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter your house or building';
    }

    return null;
  }

  // State field(s) for streetInput widget.
  FocusNode? streetInputFocusNode;
  TextEditingController? streetInputTextController;
  String? Function(BuildContext, String?)? streetInputTextControllerValidator;
  String? _streetInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter your street or area';
    }

    return null;
  }

  // State field(s) for landmarkInput widget.
  FocusNode? landmarkInputFocusNode;
  TextEditingController? landmarkInputTextController;
  String? Function(BuildContext, String?)? landmarkInputTextControllerValidator;
  // State field(s) for cityInput widget.
  FocusNode? cityInputFocusNode;
  TextEditingController? cityInputTextController;
  String? Function(BuildContext, String?)? cityInputTextControllerValidator;
  String? _cityInputTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter your city';
    }

    return null;
  }

  // State field(s) for stateInput widget.
  String? stateInputValue;
  FormFieldController<String>? stateInputValueController;
  // State field(s) for pinCodeInput widget.
  FocusNode? pinCodeInputFocusNode;
  TextEditingController? pinCodeInputTextController;
  String? Function(BuildContext, String?)? pinCodeInputTextControllerValidator;
  String? _pinCodeInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter your PIN code';
    }

    if (!RegExp('^[0-9]{6}\$').hasMatch(val)) {
      return 'Enter a valid 6-digit PIN code';
    }
    return null;
  }

  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Stores action output result for [Custom Action - getWooJwt] action in Button widget.
  String? addressJwtResult;
  // Stores action output result for [Custom Action - saveWooCheckoutAddress] action in Button widget.
  bool? addressSaveSucceeded;

  @override
  void initState(BuildContext context) {
    recipientNameInputTextControllerValidator =
        _recipientNameInputTextControllerValidator;
    addressEmailInputTextControllerValidator =
        _addressEmailInputTextControllerValidator;
    mobileNumberInputTextControllerValidator =
        _mobileNumberInputTextControllerValidator;
    countryInputTextControllerValidator = _countryInputTextControllerValidator;
    houseInputTextControllerValidator = _houseInputTextControllerValidator;
    streetInputTextControllerValidator = _streetInputTextControllerValidator;
    cityInputTextControllerValidator = _cityInputTextControllerValidator;
    pinCodeInputTextControllerValidator = _pinCodeInputTextControllerValidator;
  }

  @override
  void dispose() {
    recipientNameInputFocusNode?.dispose();
    recipientNameInputTextController?.dispose();

    addressEmailInputFocusNode?.dispose();
    addressEmailInputTextController?.dispose();

    mobileNumberInputFocusNode?.dispose();
    mobileNumberInputTextController?.dispose();

    countryInputFocusNode?.dispose();
    countryInputTextController?.dispose();

    houseInputFocusNode?.dispose();
    houseInputTextController?.dispose();

    streetInputFocusNode?.dispose();
    streetInputTextController?.dispose();

    landmarkInputFocusNode?.dispose();
    landmarkInputTextController?.dispose();

    cityInputFocusNode?.dispose();
    cityInputTextController?.dispose();

    pinCodeInputFocusNode?.dispose();
    pinCodeInputTextController?.dispose();
  }
}
