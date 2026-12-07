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
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'add_new_address_new_model.dart';
export 'add_new_address_new_model.dart';

/// DSL page AddNewAddressNew
class AddNewAddressNewWidget extends StatefulWidget {
  const AddNewAddressNewWidget({
    super.key,
    this.address,
    this.addressId,
    this.returnToCheckout,
  });

  final AddressDataStruct? address;
  final String? addressId;
  final bool? returnToCheckout;

  static String routeName = 'AddNewAddressNew';
  static String routePath = 'add-new-address-new';

  @override
  State<AddNewAddressNewWidget> createState() => _AddNewAddressNewWidgetState();
}

class _AddNewAddressNewWidgetState extends State<AddNewAddressNewWidget> {
  late AddNewAddressNewModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AddNewAddressNewModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'AddNewAddressNew'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('ADD_NEW_ADDRESS_NEW_AddNewAddressNew_ON_');
      if (widget!.addressId != null && widget!.addressId != '') {
        logFirebaseEvent('AddNewAddressNew_update_page_state');
        _model.selectedAddressType = widget!.address?.type;
        safeSetState(() {});
        logFirebaseEvent('AddNewAddressNew_update_page_state');
        _model.setAsDefault = widget!.address?.isDefault;
        safeSetState(() {});
        logFirebaseEvent('AddNewAddressNew_update_page_state');
        _model.editPhoneCountryCode = widget!.address?.phoneCountryCode != ''
            ? widget!.address?.phoneCountryCode
            : '+91';
        safeSetState(() {});
        logFirebaseEvent('AddNewAddressNew_update_page_state');
        _model.editPhoneNumber =
            functions.savedIndianPhoneNumber(widget!.address!.mobile);
        safeSetState(() {});
        logFirebaseEvent('AddNewAddressNew_update_page_state');
        _model.originalEditName = widget!.address!.fullName.trim();
        safeSetState(() {});
        logFirebaseEvent('AddNewAddressNew_update_page_state');
        _model.originalEditPhone =
            functions.savedIndianPhoneNumber(widget!.address!.mobile);
        safeSetState(() {});
        logFirebaseEvent('AddNewAddressNew_update_page_state');
        _model.originalEditCountry = widget!.address!.country.trim();
        safeSetState(() {});
        logFirebaseEvent('AddNewAddressNew_update_page_state');
        _model.originalEditHouse = widget!.address!.house.trim();
        safeSetState(() {});
        logFirebaseEvent('AddNewAddressNew_update_page_state');
        _model.originalEditStreet = !((widget!.address!.street.trim()) == '')
            ? (widget!.address!.street.trim())
            : (widget!.address!.house.trim());
        safeSetState(() {});
        logFirebaseEvent('AddNewAddressNew_update_page_state');
        _model.originalEditAddress1 = ((String a0, String a1) {
          return a0.trim() != '' && a1.trim() != '';
        }(widget!.address!.house, widget!.address!.street))!
            ? '${widget!.address!.house.trim()}, ${widget!.address!.street.trim()}'
            : (!((widget!.address!.house.trim()) == '')
                ? (widget!.address!.house.trim())
                : (widget!.address!.street.trim()));
        safeSetState(() {});
        logFirebaseEvent('AddNewAddressNew_update_page_state');
        _model.originalEditCity = widget!.address!.city.trim();
        safeSetState(() {});
        logFirebaseEvent('AddNewAddressNew_update_page_state');
        _model.originalEditState = widget!.address!.state.trim();
        safeSetState(() {});
        logFirebaseEvent('AddNewAddressNew_update_page_state');
        _model.originalEditPostcode = widget!.address!.pinCode.trim();
        safeSetState(() {});
        logFirebaseEvent('AddNewAddressNew_update_page_state');
        _model.editWooName = !((FFAppState().profileFullName.trim()) == '')
            ? (FFAppState().profileFullName.trim())
            : (widget!.address!.fullName.trim());
        safeSetState(() {});
        logFirebaseEvent('AddNewAddressNew_update_page_state');
        _model.editWooEmail = FFAppState().wooCustomerEmail;
        safeSetState(() {});
        logFirebaseEvent('AddNewAddressNew_custom_action');
        _model.editAddressProfileJwt = await actions.getWooJwt(
          context,
        );
        if ((_model.editAddressProfileJwt != null &&
                _model.editAddressProfileJwt != '') &&
            (_model.editAddressProfileJwt != '')) {
          logFirebaseEvent('AddNewAddressNew_backend_call');
          _model.editAddressProfileResponse = await WooGetProfileCall.call(
            token: _model.editAddressProfileJwt,
          );

          if ((_model.editAddressProfileResponse?.succeeded ?? true)) {
            if (((_model.editAddressProfileResponse?.statusCode ?? 200) >=
                    200) &&
                ((_model.editAddressProfileResponse?.statusCode ?? 200) <
                    300) &&
                (WooGetProfileCall.success(
                      (_model.editAddressProfileResponse?.jsonBody ?? ''),
                    ) ==
                    true)) {
              logFirebaseEvent('AddNewAddressNew_update_page_state');
              _model.editWooName = !(((dynamic a0) {
                        return (a0 ?? '').trim();
                      }(WooGetProfileCall.fullName(
                        (_model.editAddressProfileResponse?.jsonBody ?? ''),
                      ))) ==
                      '')
                  ? (WooGetProfileCall.fullName(
                      (_model.editAddressProfileResponse?.jsonBody ?? ''),
                    ).trim())
                  : ((dynamic a0, dynamic a1) {
                      return '${a0 ?? ''} ${a1 ?? ''}'.trim();
                    }(
                      WooGetProfileCall.firstName(
                        (_model.editAddressProfileResponse?.jsonBody ?? ''),
                      ),
                      WooGetProfileCall.lastName(
                        (_model.editAddressProfileResponse?.jsonBody ?? ''),
                      )));
              safeSetState(() {});
              if (_model.editWooName != '') {
                logFirebaseEvent('AddNewAddressNew_update_app_state');
                FFAppState().profileFullName = _model.editWooName!;
                safeSetState(() {});
                logFirebaseEvent('AddNewAddressNew_set_form_field');
                safeSetState(() {
                  _model.recipientNameInputTextController?.text =
                      _model.editWooName!;
                });
              }
              logFirebaseEvent('AddNewAddressNew_update_page_state');
              _model.editWooEmail = (dynamic a0) {
                return (a0 ?? '').trim();
              }(WooGetProfileCall.email(
                (_model.editAddressProfileResponse?.jsonBody ?? ''),
              ));
              safeSetState(() {});
              if (_model.editWooEmail != '') {
                logFirebaseEvent('AddNewAddressNew_update_app_state');
                FFAppState().wooCustomerEmail = _model.editWooEmail!;
                safeSetState(() {});
                logFirebaseEvent('AddNewAddressNew_set_form_field');
                safeSetState(() {
                  _model.addressEmailInputTextController?.text =
                      _model.editWooEmail!;
                });
              }
              if (((widget!.address!.mobile.trim()) == '') &&
                  !(((dynamic a0) {
                        return (a0 ?? '').trim();
                      }(WooGetProfileCall.billingPhone(
                        (_model.editAddressProfileResponse?.jsonBody ?? ''),
                      ))) ==
                      '')) {
                logFirebaseEvent('AddNewAddressNew_update_page_state');
                _model.editPhoneNumber = functions
                    .savedIndianPhoneNumber(WooGetProfileCall.billingPhone(
                  (_model.editAddressProfileResponse?.jsonBody ?? ''),
                ).toString());
                safeSetState(() {});
                logFirebaseEvent('AddNewAddressNew_set_form_field');
                safeSetState(() {
                  _model.mobileNumberInputTextController?.text =
                      _model.editPhoneNumber!;
                });
              }
            }
          }
        }
      } else if (((FFAppState().profileFullName.trim()) == '') ||
          ((FFAppState().profilePhoneInternational.trim()) == '')) {
        logFirebaseEvent('AddNewAddressNew_custom_action');
        _model.newAddressProfileJwt = await actions.getWooJwt(
          context,
        );
        if ((_model.newAddressProfileJwt != null &&
                _model.newAddressProfileJwt != '') &&
            (_model.newAddressProfileJwt != '')) {
          logFirebaseEvent('AddNewAddressNew_backend_call');
          _model.newAddressProfileResponse = await WooGetProfileCall.call(
            token: _model.newAddressProfileJwt,
          );

          if ((_model.newAddressProfileResponse?.succeeded ?? true)) {
            if (((int a0, int a1, bool a2) {
              return (a0 ?? 0) >= 200 && (a1 ?? 0) < 300 && a2 == true;
            }(
                (_model.newAddressProfileResponse?.statusCode ?? 200),
                (_model.newAddressProfileResponse?.statusCode ?? 200),
                WooGetProfileCall.success(
                  (_model.newAddressProfileResponse?.jsonBody ?? ''),
                )!))!) {
              logFirebaseEvent('AddNewAddressNew_update_page_state');
              _model.fetchedNewAddressName = !(((dynamic a0) {
                        return (a0 ?? '').trim();
                      }(WooGetProfileCall.fullName(
                        (_model.newAddressProfileResponse?.jsonBody ?? ''),
                      ))) ==
                      '')
                  ? (WooGetProfileCall.fullName(
                      (_model.newAddressProfileResponse?.jsonBody ?? ''),
                    ).trim())
                  : ((dynamic a0, dynamic a1) {
                      return '${a0 ?? ''} ${a1 ?? ''}'.trim();
                    }(
                      WooGetProfileCall.firstName(
                        (_model.newAddressProfileResponse?.jsonBody ?? ''),
                      ),
                      WooGetProfileCall.lastName(
                        (_model.newAddressProfileResponse?.jsonBody ?? ''),
                      )));
              safeSetState(() {});
              logFirebaseEvent('AddNewAddressNew_update_page_state');
              _model.fetchedNewAddressPhone =
                  functions.savedIndianPhoneNumber(((dynamic a0) {
                return a0 ?? '';
              }(WooGetProfileCall.billingPhone(
                (_model.newAddressProfileResponse?.jsonBody ?? ''),
              )))!
                      .toString());
              safeSetState(() {});
              if (((String a0, String a1) {
                return (a0.trim()) == '' && a1 != '';
              }(FFAppState().profileFullName,
                  _model.fetchedNewAddressName!))!) {
                logFirebaseEvent('AddNewAddressNew_update_app_state');
                FFAppState().profileFullName = _model.fetchedNewAddressName!;
                safeSetState(() {});
                logFirebaseEvent('AddNewAddressNew_set_form_field');
                safeSetState(() {
                  _model.recipientNameInputTextController?.text =
                      _model.fetchedNewAddressName!;
                });
              }
              if (((String a0, String a1) {
                return (a0.trim()) == '' && a1 != '';
              }(FFAppState().profilePhoneInternational,
                  _model.fetchedNewAddressPhone!))!) {
                logFirebaseEvent('AddNewAddressNew_update_app_state');
                FFAppState().profilePhoneInternational =
                    _model.fetchedNewAddressPhone!;
                safeSetState(() {});
                logFirebaseEvent('AddNewAddressNew_set_form_field');
                safeSetState(() {
                  _model.mobileNumberInputTextController?.text =
                      _model.fetchedNewAddressPhone!;
                });
              }
            }
          }
        }
      }
    });

    _model.recipientNameInputTextController ??= TextEditingController(
        text: widget!.addressId != null && widget!.addressId != ''
            ? _model.editWooName
            : FFAppState().profileFullName);
    _model.recipientNameInputFocusNode ??= FocusNode();

    _model.addressEmailInputTextController ??= TextEditingController(text: () {
      if (_model.editWooEmail != '') {
        return _model.editWooEmail;
      } else if (FFAppState().wooCustomerEmail != '') {
        return FFAppState().wooCustomerEmail;
      } else {
        return FFAppState().wooCustomerEmail;
      }
    }());
    _model.addressEmailInputFocusNode ??= FocusNode();

    _model.mobileNumberInputTextController ??= TextEditingController(
        text: widget!.addressId != null && widget!.addressId != ''
            ? functions.savedIndianPhoneNumber(widget!.address!.mobile)
            : FFAppState().profilePhoneInternational);
    _model.mobileNumberInputFocusNode ??= FocusNode();

    _model.countryInputTextController ??= TextEditingController(
        text: widget!.addressId != null && widget!.addressId != ''
            ? widget!.address?.country
            : 'India');
    _model.countryInputFocusNode ??= FocusNode();

    _model.houseInputTextController ??= TextEditingController(
        text: widget!.addressId != null && widget!.addressId != ''
            ? widget!.address?.house
            : '');
    _model.houseInputFocusNode ??= FocusNode();

    _model.streetInputTextController ??= TextEditingController(
        text: widget!.addressId != null && widget!.addressId != ''
            ? (widget!.address?.street != ''
                ? widget!.address?.street
                : widget!.address?.house)
            : '');
    _model.streetInputFocusNode ??= FocusNode();

    _model.landmarkInputTextController ??= TextEditingController(
        text: widget!.addressId != null && widget!.addressId != ''
            ? widget!.address?.landmark
            : '');
    _model.landmarkInputFocusNode ??= FocusNode();

    _model.cityInputTextController ??= TextEditingController(
        text: widget!.addressId != null && widget!.addressId != ''
            ? widget!.address?.city
            : '');
    _model.cityInputFocusNode ??= FocusNode();

    _model.pinCodeInputTextController ??= TextEditingController(
        text: widget!.addressId != null && widget!.addressId != ''
            ? widget!.address?.pinCode
            : '');
    _model.pinCodeInputFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFF7F8FA),
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: true,
          leading: FlutterFlowIconButton(
            buttonSize: 40.0,
            icon: Icon(
              Icons.arrow_back,
              color: FlutterFlowTheme.of(context).lensBlue,
              size: 22.0,
            ),
            onPressed: () async {
              logFirebaseEvent('ADD_NEW_ADDRESS_NEW_IconButton_ON_TAP');
              logFirebaseEvent('IconButton_navigate_back');
              context.safePop();
            },
          ),
          title: Text(
            widget!.addressId != null && widget!.addressId != ''
                ? 'Edit Address'
                : 'Add New Address',
            style: FlutterFlowTheme.of(context).titleLarge.override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).titleLarge.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleLarge.fontStyle,
                  ),
                  color: Color(0xFF1F2937),
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).titleLarge.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
            crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Form(
                  key: _model.formKey,
                  autovalidateMode: AutovalidateMode.disabled,
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(18.0, 20.0, 18.0, 24.0),
                    child: ListView(
                      padding: EdgeInsets.zero,
                      primary: false,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.stretch).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              'Personal Details',
                              style: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF111827),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                            ),
                            TextFormField(
                              controller:
                                  _model.recipientNameInputTextController,
                              focusNode: _model.recipientNameInputFocusNode,
                              textCapitalization: TextCapitalization.words,
                              obscureText: false,
                              decoration: InputDecoration(
                                labelText: 'Full Name',
                                labelStyle: TextStyle(
                                  color: Color(0xFF374151),
                                ),
                                hintText: 'Enter your full name',
                                hintStyle: TextStyle(
                                  color: Color(0xFF6B7280),
                                ),
                                errorStyle: TextStyle(
                                  color: FlutterFlowTheme.of(context).error,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lensBorder,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lensBlue,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: EdgeInsets.all(14.0),
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF1F2937),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              maxLines: null,
                              keyboardType: (FFKeyboardType.name).flutterValue,
                              validator: _model
                                  .recipientNameInputTextControllerValidator
                                  .asValidator(context),
                              inputFormatters: [
                                if (!isAndroid && !isiOS)
                                  TextInputFormatter.withFunction(
                                      (oldValue, newValue) {
                                    return TextEditingValue(
                                      selection: newValue.selection,
                                      text: newValue.text.toCapitalization(
                                          TextCapitalization.words),
                                    );
                                  }),
                              ],
                            ),
                            TextFormField(
                              controller:
                                  _model.addressEmailInputTextController,
                              focusNode: _model.addressEmailInputFocusNode,
                              obscureText: false,
                              decoration: InputDecoration(
                                labelText: 'Email',
                                labelStyle: TextStyle(
                                  color: Color(0xFF374151),
                                ),
                                hintText: 'name@example.com',
                                hintStyle: TextStyle(
                                  color: Color(0xFF6B7280),
                                ),
                                errorStyle: TextStyle(
                                  color: FlutterFlowTheme.of(context).error,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lensBorder,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lensBlue,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: EdgeInsets.all(14.0),
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF1F2937),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              maxLines: null,
                              keyboardType:
                                  (FFKeyboardType.emailAddress).flutterValue,
                              validator: _model
                                  .addressEmailInputTextControllerValidator
                                  .asValidator(context),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.start).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Expanded(
                                  child: FlutterFlowDropDown<String>(
                                    controller: _model
                                            .callingCodeInputValueController ??=
                                        FormFieldController<String>(
                                      _model.callingCodeInputValue ??=
                                          widget!.addressId != null &&
                                                  widget!.addressId != ''
                                              ? _model.editPhoneCountryCode
                                              : '+91',
                                    ),
                                    options: [
                                      '+91',
                                      '+1',
                                      '+44',
                                      '+61',
                                      '+65',
                                      '+971',
                                      '+33',
                                      '+49',
                                      '+81',
                                      '+86',
                                      '+977',
                                      '+94',
                                      '+880',
                                      '+92',
                                      '+27'
                                    ],
                                    onChanged: (val) => safeSetState(() =>
                                        _model.callingCodeInputValue = val),
                                    height: 56.0,
                                    searchHintTextStyle:
                                        FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF9CA3AF),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                    searchTextStyle:
                                        FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF1F2937),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF1F2937),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    searchHintText: 'Search country code',
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                    fillColor: Colors.white,
                                    elevation: 2.0,
                                    borderColor:
                                        FlutterFlowTheme.of(context).lensBorder,
                                    borderWidth: 1.0,
                                    borderRadius: 12.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        12.0, 0.0, 12.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: true,
                                    isMultiSelect: false,
                                    labelText: 'Code',
                                    labelTextStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF374151),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Expanded(
                                  child: TextFormField(
                                    controller:
                                        _model.mobileNumberInputTextController,
                                    focusNode:
                                        _model.mobileNumberInputFocusNode,
                                    obscureText: false,
                                    decoration: InputDecoration(
                                      labelText: 'Mobile Number',
                                      labelStyle: TextStyle(
                                        color: Color(0xFF374151),
                                      ),
                                      hintText: 'Enter mobile number',
                                      hintStyle: TextStyle(
                                        color: Color(0xFF6B7280),
                                      ),
                                      errorStyle: TextStyle(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: FlutterFlowTheme.of(context)
                                              .lensBorder,
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: FlutterFlowTheme.of(context)
                                              .lensBlue,
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Color(0x00000000),
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Color(0x00000000),
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                      ),
                                      filled: true,
                                      fillColor: Colors.white,
                                      contentPadding: EdgeInsets.all(14.0),
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF1F2937),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    maxLines: null,
                                    keyboardType:
                                        (FFKeyboardType.phone).flutterValue,
                                    validator: _model
                                        .mobileNumberInputTextControllerValidator
                                        .asValidator(context),
                                  ),
                                ),
                              ].divide(SizedBox(width: 10.0)),
                            ),
                          ].divide(SizedBox(height: 12.0)),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.stretch).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              'Address Details',
                              style: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF111827),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                            ),
                            TextFormField(
                              controller: _model.countryInputTextController,
                              focusNode: _model.countryInputFocusNode,
                              obscureText: false,
                              decoration: InputDecoration(
                                labelText: 'Country',
                                labelStyle: TextStyle(
                                  color: Color(0xFF374151),
                                ),
                                hintText: 'Enter country',
                                hintStyle: TextStyle(
                                  color: Color(0xFF6B7280),
                                ),
                                errorStyle: TextStyle(
                                  color: FlutterFlowTheme.of(context).error,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lensBorder,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lensBlue,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: EdgeInsets.all(14.0),
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF1F2937),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              maxLines: null,
                              validator: _model
                                  .countryInputTextControllerValidator
                                  .asValidator(context),
                            ),
                            TextFormField(
                              controller: _model.houseInputTextController,
                              focusNode: _model.houseInputFocusNode,
                              textCapitalization: TextCapitalization.words,
                              obscureText: false,
                              decoration: InputDecoration(
                                labelText: 'House / Building Name',
                                labelStyle: TextStyle(
                                  color: Color(0xFF374151),
                                ),
                                hintText: 'Flat, house number, building',
                                hintStyle: TextStyle(
                                  color: Color(0xFF6B7280),
                                ),
                                errorStyle: TextStyle(
                                  color: FlutterFlowTheme.of(context).error,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lensBorder,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lensBlue,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: EdgeInsets.all(14.0),
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF1F2937),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              maxLines: null,
                              keyboardType:
                                  (FFKeyboardType.streetAddress).flutterValue,
                              validator: _model
                                  .houseInputTextControllerValidator
                                  .asValidator(context),
                              inputFormatters: [
                                if (!isAndroid && !isiOS)
                                  TextInputFormatter.withFunction(
                                      (oldValue, newValue) {
                                    return TextEditingValue(
                                      selection: newValue.selection,
                                      text: newValue.text.toCapitalization(
                                          TextCapitalization.words),
                                    );
                                  }),
                              ],
                            ),
                            TextFormField(
                              controller: _model.streetInputTextController,
                              focusNode: _model.streetInputFocusNode,
                              textCapitalization: TextCapitalization.words,
                              obscureText: false,
                              decoration: InputDecoration(
                                labelText: 'Street / Area',
                                labelStyle: TextStyle(
                                  color: Color(0xFF374151),
                                ),
                                hintText: 'Street, neighbourhood or area',
                                hintStyle: TextStyle(
                                  color: Color(0xFF6B7280),
                                ),
                                errorStyle: TextStyle(
                                  color: FlutterFlowTheme.of(context).error,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lensBorder,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lensBlue,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: EdgeInsets.all(14.0),
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF1F2937),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              maxLines: null,
                              keyboardType:
                                  (FFKeyboardType.streetAddress).flutterValue,
                              validator: _model
                                  .streetInputTextControllerValidator
                                  .asValidator(context),
                              inputFormatters: [
                                if (!isAndroid && !isiOS)
                                  TextInputFormatter.withFunction(
                                      (oldValue, newValue) {
                                    return TextEditingValue(
                                      selection: newValue.selection,
                                      text: newValue.text.toCapitalization(
                                          TextCapitalization.words),
                                    );
                                  }),
                              ],
                            ),
                            TextFormField(
                              controller: _model.landmarkInputTextController,
                              focusNode: _model.landmarkInputFocusNode,
                              obscureText: false,
                              decoration: InputDecoration(
                                labelText: 'Landmark (Optional)',
                                labelStyle: TextStyle(
                                  color: Color(0xFF374151),
                                ),
                                hintText: 'Nearby landmark',
                                hintStyle: TextStyle(
                                  color: Color(0xFF6B7280),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lensBorder,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lensBlue,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: EdgeInsets.all(14.0),
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF1F2937),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              maxLines: null,
                              keyboardType:
                                  (FFKeyboardType.streetAddress).flutterValue,
                              validator: _model
                                  .landmarkInputTextControllerValidator
                                  .asValidator(context),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.start).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _model.cityInputTextController,
                                    focusNode: _model.cityInputFocusNode,
                                    textCapitalization:
                                        TextCapitalization.words,
                                    obscureText: false,
                                    decoration: InputDecoration(
                                      labelText: 'City',
                                      labelStyle: TextStyle(
                                        color: Color(0xFF374151),
                                      ),
                                      hintText: 'Enter city',
                                      hintStyle: TextStyle(
                                        color: Color(0xFF6B7280),
                                      ),
                                      errorStyle: TextStyle(
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: FlutterFlowTheme.of(context)
                                              .lensBorder,
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: FlutterFlowTheme.of(context)
                                              .lensBlue,
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Color(0x00000000),
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: Color(0x00000000),
                                          width: 1.0,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                      ),
                                      filled: true,
                                      fillColor: Colors.white,
                                      contentPadding: EdgeInsets.all(14.0),
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF1F2937),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    maxLines: null,
                                    keyboardType:
                                        (FFKeyboardType.text).flutterValue,
                                    validator: _model
                                        .cityInputTextControllerValidator
                                        .asValidator(context),
                                    inputFormatters: [
                                      if (!isAndroid && !isiOS)
                                        TextInputFormatter.withFunction(
                                            (oldValue, newValue) {
                                          return TextEditingValue(
                                            selection: newValue.selection,
                                            text: newValue.text
                                                .toCapitalization(
                                                    TextCapitalization.words),
                                          );
                                        }),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: FlutterFlowDropDown<String>(
                                    controller:
                                        _model.stateInputValueController ??=
                                            FormFieldController<String>(
                                      _model.stateInputValue ??=
                                          widget!.addressId != null &&
                                                  widget!.addressId != ''
                                              ? widget!.address?.state
                                              : 'null',
                                    ),
                                    options: List<String>.from([
                                      'AP',
                                      'AR',
                                      'AS',
                                      'BR',
                                      'CG',
                                      'GA',
                                      'GJ',
                                      'HR',
                                      'HP',
                                      'JH',
                                      'KA',
                                      'KL',
                                      'MP',
                                      'MH',
                                      'MN',
                                      'ML',
                                      'MZ',
                                      'NL',
                                      'OR',
                                      'PB',
                                      'RJ',
                                      'SK',
                                      'TN',
                                      'TS',
                                      'TR',
                                      'UP',
                                      'UK',
                                      'WB',
                                      'AN',
                                      'CH',
                                      'DN',
                                      'DL',
                                      'JK',
                                      'LA',
                                      'LD',
                                      'PY'
                                    ]),
                                    optionLabels: [
                                      'Andhra Pradesh',
                                      'Arunachal Pradesh',
                                      'Assam',
                                      'Bihar',
                                      'Chhattisgarh',
                                      'Goa',
                                      'Gujarat',
                                      'Haryana',
                                      'Himachal Pradesh',
                                      'Jharkhand',
                                      'Karnataka',
                                      'Kerala',
                                      'Madhya Pradesh',
                                      'Maharashtra',
                                      'Manipur',
                                      'Meghalaya',
                                      'Mizoram',
                                      'Nagaland',
                                      'Odisha',
                                      'Punjab',
                                      'Rajasthan',
                                      'Sikkim',
                                      'Tamil Nadu',
                                      'Telangana',
                                      'Tripura',
                                      'Uttar Pradesh',
                                      'Uttarakhand',
                                      'West Bengal',
                                      'Andaman and Nicobar Islands',
                                      'Chandigarh',
                                      'Dadra and Nagar Haveli and Daman and Diu',
                                      'Delhi',
                                      'Jammu and Kashmir',
                                      'Ladakh',
                                      'Lakshadweep',
                                      'Puducherry'
                                    ],
                                    onChanged: (val) => safeSetState(
                                        () => _model.stateInputValue = val),
                                    height: 56.0,
                                    searchHintTextStyle:
                                        FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF9CA3AF),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                            ),
                                    searchTextStyle:
                                        FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF1F2937),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF1F2937),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    hintText: 'Select state',
                                    searchHintText: 'Search state or UT',
                                    icon: Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                    fillColor: Colors.white,
                                    elevation: 2.0,
                                    borderColor:
                                        FlutterFlowTheme.of(context).lensBorder,
                                    borderWidth: 1.0,
                                    borderRadius: 12.0,
                                    margin: EdgeInsetsDirectional.fromSTEB(
                                        12.0, 0.0, 12.0, 0.0),
                                    hidesUnderline: true,
                                    isOverButton: false,
                                    isSearchable: true,
                                    isMultiSelect: false,
                                    labelText: 'State',
                                    labelTextStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF374151),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 10.0)),
                            ),
                            TextFormField(
                              controller: _model.pinCodeInputTextController,
                              focusNode: _model.pinCodeInputFocusNode,
                              obscureText: false,
                              decoration: InputDecoration(
                                labelText: 'PIN Code',
                                labelStyle: TextStyle(
                                  color: Color(0xFF374151),
                                ),
                                hintText: '6-digit PIN code',
                                hintStyle: TextStyle(
                                  color: Color(0xFF6B7280),
                                ),
                                errorStyle: TextStyle(
                                  color: FlutterFlowTheme.of(context).error,
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lensBorder,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color:
                                        FlutterFlowTheme.of(context).lensBlue,
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                filled: true,
                                fillColor: Colors.white,
                                contentPadding: EdgeInsets.all(14.0),
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF1F2937),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                              maxLines: null,
                              maxLength: 6,
                              keyboardType:
                                  (FFKeyboardType.number).flutterValue,
                              validator: _model
                                  .pinCodeInputTextControllerValidator
                                  .asValidator(context),
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegExp('[0-9]'))
                              ],
                            ),
                          ].divide(SizedBox(height: 12.0)),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.stretch).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              'Save Address As',
                              style: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF111827),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ADD_NEW_ADDRESS_NEW_Container_ON_TAP');
                                      logFirebaseEvent(
                                          'Container_update_page_state');
                                      _model.selectedAddressType = 'Home';
                                      safeSetState(() {});
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color:
                                            _model.selectedAddressType == 'Home'
                                                ? Color(0xFFEAF0FF)
                                                : Colors.white,
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                        border: Border.all(
                                          color:
                                              _model.selectedAddressType ==
                                                      'Home'
                                                  ? FlutterFlowTheme.of(context)
                                                      .lensBlue
                                                  : FlutterFlowTheme.of(context)
                                                      .lensBorder,
                                          width: _model.selectedAddressType ==
                                                  'Home'
                                              ? 1.5
                                              : 1.0,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(12.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              (FFMainAxisAlignment.start)
                                                  .flutterValue,
                                          crossAxisAlignment:
                                              (FFCrossAxisAlignment.center)
                                                  .flutterValue,
                                          textBaseline: TextBaseline.alphabetic,
                                          children: [
                                            Icon(
                                              Icons.home_rounded,
                                              color:
                                                  _model.selectedAddressType ==
                                                          'Home'
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .lensBlue
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .lensMuted,
                                              size: 22.0,
                                            ),
                                            Text(
                                              'Home',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color: _model
                                                                    .selectedAddressType ==
                                                                'Home'
                                                            ? FlutterFlowTheme
                                                                    .of(context)
                                                                .lensBlue
                                                            : Color(0xFF1F2937),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                            ),
                                          ].divide(SizedBox(height: 7.0)),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ADD_NEW_ADDRESS_NEW_Container_ON_TAP');
                                      logFirebaseEvent(
                                          'Container_update_page_state');
                                      _model.selectedAddressType = 'Work';
                                      safeSetState(() {});
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color:
                                            _model.selectedAddressType == 'Work'
                                                ? Color(0xFFEAF0FF)
                                                : Colors.white,
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                        border: Border.all(
                                          color:
                                              _model.selectedAddressType ==
                                                      'Work'
                                                  ? FlutterFlowTheme.of(context)
                                                      .lensBlue
                                                  : FlutterFlowTheme.of(context)
                                                      .lensBorder,
                                          width: _model.selectedAddressType ==
                                                  'Work'
                                              ? 1.5
                                              : 1.0,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(12.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              (FFMainAxisAlignment.start)
                                                  .flutterValue,
                                          crossAxisAlignment:
                                              (FFCrossAxisAlignment.center)
                                                  .flutterValue,
                                          textBaseline: TextBaseline.alphabetic,
                                          children: [
                                            Icon(
                                              Icons.work_outline_rounded,
                                              color:
                                                  _model.selectedAddressType ==
                                                          'Work'
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .lensBlue
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .lensMuted,
                                              size: 22.0,
                                            ),
                                            Text(
                                              'Work',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color: _model
                                                                    .selectedAddressType ==
                                                                'Work'
                                                            ? FlutterFlowTheme
                                                                    .of(context)
                                                                .lensBlue
                                                            : Color(0xFF1F2937),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                            ),
                                          ].divide(SizedBox(height: 7.0)),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'ADD_NEW_ADDRESS_NEW_Container_ON_TAP');
                                      logFirebaseEvent(
                                          'Container_update_page_state');
                                      _model.selectedAddressType = 'Other';
                                      safeSetState(() {});
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: _model.selectedAddressType ==
                                                'Other'
                                            ? Color(0xFFEAF0FF)
                                            : Colors.white,
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                        border: Border.all(
                                          color: _model.selectedAddressType ==
                                                  'Other'
                                              ? FlutterFlowTheme.of(context)
                                                  .lensBlue
                                              : FlutterFlowTheme.of(context)
                                                  .lensBorder,
                                          width: _model.selectedAddressType ==
                                                  'Other'
                                              ? 1.5
                                              : 1.0,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(12.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              (FFMainAxisAlignment.start)
                                                  .flutterValue,
                                          crossAxisAlignment:
                                              (FFCrossAxisAlignment.center)
                                                  .flutterValue,
                                          textBaseline: TextBaseline.alphabetic,
                                          children: [
                                            Icon(
                                              Icons.location_on_outlined,
                                              color:
                                                  _model.selectedAddressType ==
                                                          'Other'
                                                      ? FlutterFlowTheme.of(
                                                              context)
                                                          .lensBlue
                                                      : FlutterFlowTheme.of(
                                                              context)
                                                          .lensMuted,
                                              size: 22.0,
                                            ),
                                            Text(
                                              'Other',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color: _model
                                                                    .selectedAddressType ==
                                                                'Other'
                                                            ? FlutterFlowTheme
                                                                    .of(context)
                                                                .lensBlue
                                                            : Color(0xFF1F2937),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                            ),
                                          ].divide(SizedBox(height: 7.0)),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 8.0)),
                            ),
                          ].divide(SizedBox(height: 12.0)),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Theme(
                              data: ThemeData(
                                checkboxTheme: CheckboxThemeData(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4.0),
                                  ),
                                ),
                                unselectedWidgetColor: Color(0xFF6B7280),
                              ),
                              child: Checkbox(
                                value: _model.checkboxValue ??=
                                    _model.setAsDefault!,
                                onChanged: (newValue) async {
                                  safeSetState(
                                      () => _model.checkboxValue = newValue!);
                                  if (newValue!) {
                                    logFirebaseEvent(
                                        'ADD_NEW_ADDRESS_NEW_Checkbox_ON_TOGGLE_O');
                                    logFirebaseEvent(
                                        'Checkbox_update_page_state');
                                    _model.setAsDefault = _model.checkboxValue;
                                    safeSetState(() {});
                                  } else {
                                    logFirebaseEvent(
                                        'ADD_NEW_ADDRESS_NEW_Checkbox_ON_TOGGLE_O');
                                    logFirebaseEvent(
                                        'Checkbox_update_page_state');
                                    _model.setAsDefault = _model.checkboxValue;
                                    safeSetState(() {});
                                  }
                                },
                                side: (Color(0xFF6B7280) != null)
                                    ? BorderSide(
                                        width: 2,
                                        color: Color(0xFF6B7280)!,
                                      )
                                    : null,
                                activeColor:
                                    FlutterFlowTheme.of(context).lensBlue,
                                checkColor: Colors.white,
                              ),
                            ),
                            Text(
                              'Set as Default Address',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF1F2937),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ].divide(SizedBox(width: 8.0)),
                        ),
                      ].divide(SizedBox(height: 24.0)),
                    ),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                ),
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(18.0, 12.0, 18.0, 20.0),
                  child: FFButtonWidget(
                    onPressed: _model.savingAddress!
                        ? null
                        : () async {
                            logFirebaseEvent(
                                'ADD_NEW_ADDRESS_NEW_PAGE_Button_ON_TAP');
                            var _shouldSetState = false;
                            if (_model.savingAddress!) {
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }
                            logFirebaseEvent('Button_validate_form');
                            if (_model.formKey.currentState == null ||
                                !_model.formKey.currentState!.validate()) {
                              return;
                            }
                            if (_model.callingCodeInputValue == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Select a country code',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              return;
                            }
                            if (_model.stateInputValue == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Select your state',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              return;
                            }
                            if (_model.recipientNameInputTextController.text ==
                                    null ||
                                _model.recipientNameInputTextController.text ==
                                    '') {
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Enter your full name.',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }
                            if (((_model.addressEmailInputTextController.text
                                        .trim()) ==
                                    '') ||
                                !((String a0) {
                                  return a0.contains('@');
                                }(_model
                                    .addressEmailInputTextController.text))! ||
                                !((String a0) {
                                  return a0.contains('.');
                                }(_model
                                    .addressEmailInputTextController.text))!) {
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Enter a valid email address.',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }
                            if (_model.mobileNumberInputTextController.text ==
                                    null ||
                                _model.mobileNumberInputTextController.text ==
                                    '') {
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Enter your mobile number.',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }
                            if (_model.callingCodeInputValue == '') {
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Select a country calling code.',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }
                            if ((_model.countryInputTextController.text
                                    .trim()) ==
                                '') {
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Select a country.',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }
                            if ((_model.houseInputTextController.text == null ||
                                    _model.houseInputTextController.text ==
                                        '') &&
                                ((widget!.addressId == null ||
                                        widget!.addressId == '') ||
                                    ((_model.streetInputTextController.text
                                            .trim()) ==
                                        ''))) {
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Enter your house or building.',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }
                            if ((widget!.addressId == null ||
                                    widget!.addressId == '') &&
                                ((_model.streetInputTextController.text
                                        .trim()) ==
                                    '')) {
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Enter your street or area.',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }
                            if (_model.cityInputTextController.text == null ||
                                _model.cityInputTextController.text == '') {
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Enter your city.',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }
                            if (_model.stateInputValue == '') {
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Select your state.',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }
                            if (_model.pinCodeInputTextController.text ==
                                    null ||
                                _model.pinCodeInputTextController.text == '') {
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Enter your PIN code.',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }
                            if ((widget!.addressId != null &&
                                    widget!.addressId != '') &&
                                ((_model.recipientNameInputTextController.text
                                        .trim()) ==
                                    _model.originalEditName) &&
                                ((_model.mobileNumberInputTextController.text
                                        .trim()) ==
                                    _model.originalEditPhone) &&
                                (valueOrDefault<String>(
                                      _model.callingCodeInputValue,
                                      '+91',
                                    ) ==
                                    _model.editPhoneCountryCode) &&
                                ((_model.countryInputTextController.text
                                        .trim()) ==
                                    _model.originalEditCountry) &&
                                ((_model.houseInputTextController.text
                                        .trim()) ==
                                    _model.originalEditHouse) &&
                                ((_model.streetInputTextController.text
                                        .trim()) ==
                                    _model.originalEditStreet) &&
                                ((_model.landmarkInputTextController.text
                                        .trim()) ==
                                    (widget!.address!.landmark.trim())) &&
                                ((_model.cityInputTextController.text.trim()) ==
                                    _model.originalEditCity) &&
                                (((String a0) {
                                      return (a0 ?? '').trim();
                                    }(_model.stateInputValue!)) ==
                                    _model.originalEditState) &&
                                ((_model.pinCodeInputTextController.text
                                        .trim()) ==
                                    _model.originalEditPostcode)) {
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'No address changes to save.',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }
                            if ((widget!.addressId != null &&
                                    widget!.addressId != '') &&
                                (FFAppState()
                                        .addresses
                                        .where((e) => e.id == widget!.addressId)
                                        .toList()
                                        .length ==
                                    0)) {
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'This address is no longer available. Please return and try again.',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }
                            logFirebaseEvent('Button_update_page_state');
                            _model.savingAddress = true;
                            safeSetState(() {});
                            logFirebaseEvent('Button_update_app_state');
                            FFAppState().saveAddressError = '';
                            safeSetState(() {});
                            logFirebaseEvent('Button_custom_action');
                            _model.addressJwtResult = await actions.getWooJwt(
                              context,
                            );
                            _shouldSetState = true;
                            if ((_model.addressJwtResult == null ||
                                    _model.addressJwtResult == '') ||
                                (_model.addressJwtResult == '')) {
                              logFirebaseEvent('Button_update_page_state');
                              _model.savingAddress = false;
                              safeSetState(() {});
                              logFirebaseEvent('Button_update_app_state');
                              FFAppState().saveAddressError =
                                  'Your session has expired. Sign in again to save your address.';
                              safeSetState(() {});
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    FFAppState().saveAddressError,
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              if (_shouldSetState) safeSetState(() {});
                              return;
                            }
                            logFirebaseEvent('Button_update_page_state');
                            _model.saveAddressId = widget!.addressId != null &&
                                    widget!.addressId != ''
                                ? widget!.addressId
                                : 'woocommerce-shipping-address';
                            safeSetState(() {});
                            logFirebaseEvent('Button_update_page_state');
                            _model.saveAddressIsDefault =
                                _model.setAsDefault! ||
                                    ((widget!.addressId != null &&
                                            widget!.addressId != '') &&
                                        widget!.address!.isDefault) ||
                                    (FFAppState()
                                            .addresses
                                            .where((e) => e.isDefault)
                                            .toList()
                                            .length ==
                                        0);
                            safeSetState(() {});
                            logFirebaseEvent('Button_update_page_state');
                            _model.checkoutSaveName = _model
                                .recipientNameInputTextController.text
                                .trim();
                            safeSetState(() {});
                            logFirebaseEvent('Button_update_page_state');
                            _model.checkoutSaveEmail = _model
                                .addressEmailInputTextController.text
                                .trim();
                            safeSetState(() {});
                            logFirebaseEvent('Button_update_page_state');
                            _model.checkoutSavePhone = '${(String a0) {
                              return a0 ?? '+91';
                            }(_model.callingCodeInputValue!)} ${_model.mobileNumberInputTextController.text.trim()}';
                            safeSetState(() {});
                            logFirebaseEvent('Button_update_page_state');
                            _model.checkoutSaveCountry =
                                _model.countryInputTextController.text.trim();
                            safeSetState(() {});
                            logFirebaseEvent('Button_update_page_state');
                            _model.checkoutSaveAddress1 =
                                (widget!.addressId != null &&
                                            widget!.addressId != '') &&
                                        ((_model.houseInputTextController.text
                                                .trim()) ==
                                            _model.originalEditHouse) &&
                                        ((_model.streetInputTextController.text
                                                .trim()) ==
                                            _model.originalEditStreet)
                                    ? _model.originalEditAddress1
                                    : ((String a0, String a1) {
                                        return [a0.trim(), a1.trim()]
                                            .where((part) => part != '')
                                            .join(', ');
                                      }(_model.houseInputTextController.text,
                                        _model.streetInputTextController.text));
                            safeSetState(() {});
                            logFirebaseEvent('Button_update_page_state');
                            _model.checkoutSaveAddress2 =
                                _model.landmarkInputTextController.text.trim();
                            safeSetState(() {});
                            logFirebaseEvent('Button_update_page_state');
                            _model.checkoutSaveCity =
                                _model.cityInputTextController.text.trim();
                            safeSetState(() {});
                            logFirebaseEvent('Button_update_page_state');
                            _model.checkoutSaveState = _model.stateInputValue;
                            safeSetState(() {});
                            logFirebaseEvent('Button_update_page_state');
                            _model.checkoutSavePostcode =
                                _model.pinCodeInputTextController.text.trim();
                            safeSetState(() {});
                            logFirebaseEvent('Button_custom_action');
                            _model.addressSaveSucceeded =
                                await actions.saveWooCheckoutAddress(
                              context,
                              _model.addressJwtResult!,
                              _model.checkoutSaveName!,
                              _model.checkoutSaveEmail!,
                              _model.checkoutSavePhone!,
                              _model.checkoutSaveCountry!,
                              _model.checkoutSaveAddress1!,
                              _model.checkoutSaveAddress2!,
                              _model.checkoutSaveCity!,
                              _model.checkoutSaveState!,
                              _model.checkoutSavePostcode!,
                            );
                            _shouldSetState = true;
                            if (_model.addressSaveSucceeded!) {
                              logFirebaseEvent('Button_update_app_state');
                              FFAppState().addresses = [];
                              safeSetState(() {});
                              logFirebaseEvent('Button_update_app_state');
                              FFAppState().addToAddresses(AddressDataStruct(
                                id: _model.saveAddressId,
                                type: _model.selectedAddressType,
                                fullName: _model
                                    .recipientNameInputTextController.text
                                    .trim(),
                                mobile: _model
                                    .mobileNumberInputTextController.text
                                    .trim(),
                                phoneCountryCode: (String a0) {
                                  return a0 ?? '+91';
                                }(_model.callingCodeInputValue!),
                                country: _model.countryInputTextController.text
                                    .trim(),
                                house:
                                    _model.houseInputTextController.text.trim(),
                                street: _model.streetInputTextController.text
                                    .trim(),
                                landmark: _model
                                    .landmarkInputTextController.text
                                    .trim(),
                                city:
                                    _model.cityInputTextController.text.trim(),
                                state: (String a0) {
                                  return a0 ?? '';
                                }(_model.stateInputValue!),
                                pinCode: _model.pinCodeInputTextController.text
                                    .trim(),
                                isDefault: true,
                              ));
                              safeSetState(() {});
                              logFirebaseEvent('Button_update_app_state');
                              FFAppState().selectedAddressId =
                                  _model.saveAddressId!;
                              safeSetState(() {});
                              logFirebaseEvent('Button_update_app_state');
                              FFAppState().wooCustomerEmail = (_model
                                  .addressEmailInputTextController.text
                                  .trim())!;
                              safeSetState(() {});
                              logFirebaseEvent('Button_update_page_state');
                              _model.savingAddress = false;
                              safeSetState(() {});
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Address Saved Successfully',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              if (valueOrDefault<bool>(
                                widget!.returnToCheckout,
                                false,
                              )) {
                                logFirebaseEvent('Button_navigate_to');

                                context.pushNamed(ChekoutWidget.routeName);
                              } else {
                                logFirebaseEvent('Button_navigate_to');

                                context.pushNamed(SavedAddressWidget.routeName);
                              }
                            } else {
                              logFirebaseEvent('Button_update_page_state');
                              _model.savingAddress = false;
                              safeSetState(() {});
                              if ((FFAppState().saveAddressError.trim()) ==
                                  '') {
                                logFirebaseEvent('Button_update_app_state');
                                FFAppState().saveAddressError =
                                    'Address save failed without a server error message.';
                                safeSetState(() {});
                              }
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    FFAppState().saveAddressError,
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                            }

                            if (_shouldSetState) safeSetState(() {});
                          },
                    text: _model.savingAddress!
                        ? 'Saving address...'
                        : (widget!.addressId != null && widget!.addressId != ''
                            ? 'Update Address'
                            : 'Save Address'),
                    options: FFButtonOptions(
                      width: double.infinity,
                      height: 54.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).lensBlue,
                      textStyle:
                          FlutterFlowTheme.of(context).titleSmall.override(
                                font: GoogleFonts.inter(
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                                color: Colors.white,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontStyle,
                              ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    showLoadingIndicator: _model.savingAddress!,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
