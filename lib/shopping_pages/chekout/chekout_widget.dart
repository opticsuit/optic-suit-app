import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'chekout_model.dart';
export 'chekout_model.dart';

/// chekout
class ChekoutWidget extends StatefulWidget {
  const ChekoutWidget({super.key});

  static String routeName = 'Chekout';
  static String routePath = 'chekout';

  @override
  State<ChekoutWidget> createState() => _ChekoutWidgetState();
}

class _ChekoutWidgetState extends State<ChekoutWidget> {
  late ChekoutModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChekoutModel());
    _model.setOnUpdate(onUpdate: () => safeSetState(() {}));

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'Chekout'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('CHEKOUT_PAGE_Chekout_ON_INIT_STATE');
      logFirebaseEvent('Chekout_update_page_state');
      _model.selectedAddressId = FFAppState().selectedAddressId;
      safeSetState(() {});
      logFirebaseEvent('Chekout_custom_action');
      _model.checkoutAddressJwt = await actions.getWooJwt(
        context,
      );
      if ((_model.checkoutAddressJwt == null ||
              _model.checkoutAddressJwt == '') ||
          (_model.checkoutAddressJwt == '')) {
        logFirebaseEvent('Chekout_update_page_state');
        _model.loadingAddress = false;
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.deliveryAddressError =
            'Sign in to load your saved shipping address.';
        safeSetState(() {});
      } else {
        logFirebaseEvent('Chekout_backend_call');
        _model.checkoutCustomerProfile = await WooGetProfileCall.call(
          token: _model.checkoutAddressJwt,
        );

        if ((_model.checkoutCustomerProfile?.succeeded ?? true)) {
          logFirebaseEvent('Chekout_update_page_state');
          _model.loadingCustomerProfile = false;
          safeSetState(() {});
          if (((int a0, int a1, bool a2) {
            return (a0 ?? 0) >= 200 && (a1 ?? 0) < 300 && a2 == true;
          }(
              (_model.checkoutCustomerProfile?.statusCode ?? 200),
              (_model.checkoutCustomerProfile?.statusCode ?? 200),
              WooGetProfileCall.success(
                (_model.checkoutCustomerProfile?.jsonBody ?? ''),
              )!))!) {
            logFirebaseEvent('Chekout_update_page_state');
            _model.customerEmail = (dynamic a0) {
              return (a0 ?? '').trim();
            }(WooGetProfileCall.email(
              (_model.checkoutCustomerProfile?.jsonBody ?? ''),
            ));
            safeSetState(() {});
            logFirebaseEvent('Chekout_update_app_state');
            FFAppState().wooCustomerEmail = _model.customerEmail!;
            safeSetState(() {});
            if (_model.customerEmail == '') {
              logFirebaseEvent('Chekout_update_page_state');
              _model.customerProfileError =
                  'Add an email address to your WooCommerce account before checkout.';
              safeSetState(() {});
            }
          } else {
            logFirebaseEvent('Chekout_update_page_state');
            _model.customerProfileError =
                'Unable to load your WooCommerce account email.';
            safeSetState(() {});
          }
        } else {
          logFirebaseEvent('Chekout_update_page_state');
          _model.loadingCustomerProfile = false;
          safeSetState(() {});
          logFirebaseEvent('Chekout_update_page_state');
          _model.customerProfileError =
              'Unable to load your WooCommerce account email.';
          safeSetState(() {});
        }

        logFirebaseEvent('Chekout_backend_call');
        _model.checkoutShippingAddress = await GetShippingAddressCall.call(
          token: _model.checkoutAddressJwt,
        );

        if ((_model.checkoutShippingAddress?.succeeded ?? true)) {
          logFirebaseEvent('Chekout_update_page_state');
          _model.loadingAddress = false;
          safeSetState(() {});
          if (((int a0, int a1, bool a2) {
            return (a0 ?? 0) >= 200 && (a1 ?? 0) < 300 && a2 == true;
          }(
              (_model.checkoutShippingAddress?.statusCode ?? 200),
              (_model.checkoutShippingAddress?.statusCode ?? 200),
              GetShippingAddressCall.success(
                (_model.checkoutShippingAddress?.jsonBody ?? ''),
              )!))!) {
            logFirebaseEvent('Chekout_update_page_state');
            _model.deliveryName = (String a0) {
              return a0 ?? '';
            }(GetShippingAddressCall.fullName(
              (_model.checkoutShippingAddress?.jsonBody ?? ''),
            )!);
            safeSetState(() {});
            logFirebaseEvent('Chekout_update_page_state');
            _model.deliveryPhone = (String a0) {
              return a0 ?? '';
            }(GetShippingAddressCall.phone(
              (_model.checkoutShippingAddress?.jsonBody ?? ''),
            )!);
            safeSetState(() {});
            logFirebaseEvent('Chekout_update_page_state');
            _model.deliveryStreet = (String a0) {
              return a0 ?? '';
            }(GetShippingAddressCall.address1(
              (_model.checkoutShippingAddress?.jsonBody ?? ''),
            )!);
            safeSetState(() {});
            logFirebaseEvent('Chekout_update_page_state');
            _model.deliveryAddress2 = GetShippingAddressCall.address2(
              (_model.checkoutShippingAddress?.jsonBody ?? ''),
            );
            safeSetState(() {});
            logFirebaseEvent('Chekout_update_page_state');
            _model.deliveryCountry = GetShippingAddressCall.country(
              (_model.checkoutShippingAddress?.jsonBody ?? ''),
            );
            safeSetState(() {});
            logFirebaseEvent('Chekout_update_page_state');
            _model.deliveryCity = GetShippingAddressCall.city(
              (_model.checkoutShippingAddress?.jsonBody ?? ''),
            );
            safeSetState(() {});
            logFirebaseEvent('Chekout_update_page_state');
            _model.deliveryState = GetShippingAddressCall.state(
              (_model.checkoutShippingAddress?.jsonBody ?? ''),
            );
            safeSetState(() {});
            logFirebaseEvent('Chekout_update_page_state');
            _model.deliveryPostcode = GetShippingAddressCall.postcode(
              (_model.checkoutShippingAddress?.jsonBody ?? ''),
            );
            safeSetState(() {});
            logFirebaseEvent('Chekout_update_page_state');
            _model.deliveryCountryCode =
                ((_model.deliveryCountry!).trim().toLowerCase()) == 'india'
                    ? 'IN'
                    : _model.deliveryCountry;
            safeSetState(() {});
            logFirebaseEvent('Chekout_update_page_state');
            _model.deliveryCityStatePin = '${(String a0) {
              return a0 ?? '';
            }(GetShippingAddressCall.city(
              (_model.checkoutShippingAddress?.jsonBody ?? ''),
            )!)}${!(((String a0) {
                  return a0 ?? '';
                }(GetShippingAddressCall.state(
                  (_model.checkoutShippingAddress?.jsonBody ?? ''),
                )!)) == '') ? ', ${GetShippingAddressCall.state(
                (_model.checkoutShippingAddress?.jsonBody ?? ''),
              )}' : ''}${!(((String a0) {
                  return a0 ?? '';
                }(GetShippingAddressCall.postcode(
                  (_model.checkoutShippingAddress?.jsonBody ?? ''),
                )!)) == '') ? ' ${GetShippingAddressCall.postcode(
                (_model.checkoutShippingAddress?.jsonBody ?? ''),
              )}' : ''}';
            safeSetState(() {});
            logFirebaseEvent('Chekout_update_page_state');
            _model.hasShippingAddress =
                (String a0, String a1, String a2, String a3) {
              return a0 != '' || a1 != '' || a2 != '' || a3 != '';
            }(_model.deliveryName!, _model.deliveryPhone!,
                    _model.deliveryStreet!, _model.deliveryCityStatePin!);
            safeSetState(() {});
            if (_model.hasShippingAddress!) {
              logFirebaseEvent('Chekout_update_app_state');
              FFAppState().addresses = [];
              safeSetState(() {});
              logFirebaseEvent('Chekout_update_app_state');
              FFAppState().addToAddresses(AddressDataStruct(
                id: 'woocommerce-shipping-address',
                type: 'Shipping Address',
                fullName: _model.deliveryName,
                mobile: _model.deliveryPhone,
                phoneCountryCode: '',
                country: _model.deliveryCountry,
                house: _model.deliveryStreet,
                street: '',
                landmark: _model.deliveryAddress2,
                city: (String a0) {
                  return a0 ?? '';
                }(GetShippingAddressCall.city(
                  (_model.checkoutShippingAddress?.jsonBody ?? ''),
                )!),
                state: (String a0) {
                  return a0 ?? '';
                }(GetShippingAddressCall.state(
                  (_model.checkoutShippingAddress?.jsonBody ?? ''),
                )!),
                pinCode: (String a0) {
                  return a0 ?? '';
                }(GetShippingAddressCall.postcode(
                  (_model.checkoutShippingAddress?.jsonBody ?? ''),
                )!),
                isDefault: true,
              ));
              safeSetState(() {});
              logFirebaseEvent('Chekout_update_app_state');
              FFAppState().selectedAddressId = 'woocommerce-shipping-address';
              safeSetState(() {});
            }
          } else {
            logFirebaseEvent('Chekout_update_page_state');
            _model.deliveryAddressError = valueOrDefault<String>(
              GetShippingAddressCall.message(
                (_model.checkoutShippingAddress?.jsonBody ?? ''),
              ),
              'Saved delivery address is incomplete. Update it before checkout.',
            );
            safeSetState(() {});
          }
        } else {
          logFirebaseEvent('Chekout_update_page_state');
          _model.loadingAddress = false;
          safeSetState(() {});
          logFirebaseEvent('Chekout_update_page_state');
          _model.deliveryAddressError =
              'Unable to load your saved shipping address.';
          safeSetState(() {});
        }
      }

      if (FFAppState().cartToken == '') {
        logFirebaseEvent('Chekout_custom_action');
        await actions.initializeCartToken(
          context,
        );
      }
      logFirebaseEvent('Chekout_backend_call');
      _model.checkoutCart = await GetCartCall.call(
        cartToken: FFAppState().cartToken,
      );

      if ((_model.checkoutCart?.succeeded ?? true)) {
        logFirebaseEvent('Chekout_update_page_state');
        _model.cartItems = GetCartCall.items(
          (_model.checkoutCart?.jsonBody ?? ''),
        )!
            .toList()
            .cast<dynamic>();
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.onlinePaymentRequired = functions.wooCartRequiresOnlinePayment(
            _model.cartItems.toList(), FFAppState().selectedLensProductId);
        safeSetState(() {});
        if (_model.onlinePaymentRequired!) {
          logFirebaseEvent('Chekout_update_page_state');
          _model.selectedPaymentMethod = 'razorpay';
          safeSetState(() {});
        }
        logFirebaseEvent('Chekout_update_page_state');
        _model.cartSubtotal = functions.wooCartMajorItemsIncludingTax(
            (_model.checkoutCart?.jsonBody ?? ''));
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.cartDiscount = functions.wooCartMajorAmount(
            (_model.checkoutCart?.jsonBody ?? ''), 'total_discount');
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.cartShipping = functions.wooCartMajorAmount(
            (_model.checkoutCart?.jsonBody ?? ''), 'total_shipping');
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.cartCodCharge = functions
            .wooCartCodChargeValue((_model.checkoutCart?.jsonBody ?? ''));
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.cartTax = functions
            .wooCartMajorTaxAmount((_model.checkoutCart?.jsonBody ?? ''));
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.hasTax = functions.hasPositiveAmount(_model.cartTax!);
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.cartTotal = functions.checkoutPayableMinorUnits(
            _model.cartSubtotal,
            _model.cartShipping,
            _model.cartDiscount,
            _model.cartCodCharge,
            _model.selectedPaymentMethod == 'cod');
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.currencySymbol = functions.wooCartTotalValue(
                    (_model.checkoutCart?.jsonBody ?? ''), 'currency_symbol') !=
                ''
            ? functions.wooCartTotalValue(
                (_model.checkoutCart?.jsonBody ?? ''), 'currency_symbol')
            : '₹';
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_app_state');
        FFAppState().cartBadgeCount =
            functions.cartItemQuantitySum(GetCartCall.items(
          (_model.checkoutCart?.jsonBody ?? ''),
        )?.toList());
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.loadingCart = false;
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.totalsFailed = false;
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.totalsErrorMessage = '';
        safeSetState(() {});
        if ((_model.cartItems.toList().isEmpty)!) {
          logFirebaseEvent('Chekout_update_page_state');
          _model.loadingTotals = false;
          safeSetState(() {});
          logFirebaseEvent('Chekout_update_page_state');
          _model.totalsLoaded = true;
          safeSetState(() {});
          return;
        }
        logFirebaseEvent('Chekout_update_page_state');
        _model.loadingTotals = false;
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.totalsLoaded = true;
        safeSetState(() {});
      } else {
        logFirebaseEvent('Chekout_update_page_state');
        _model.loadingCart = false;
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.cartFailed = true;
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.loadingTotals = false;
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.totalsLoaded = false;
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.totalsFailed = true;
        safeSetState(() {});
        logFirebaseEvent('Chekout_update_page_state');
        _model.totalsErrorMessage =
            'HTTP ${(_model.checkoutCart?.statusCode ?? 200).toString()}, ${valueOrDefault<String>(
          GetCartCall.errorCode(
            (_model.checkoutCart?.jsonBody ?? ''),
          ),
          'request_failed',
        )}: ${(GetCartCall.errorMessage(
                  (_model.checkoutCart?.jsonBody ?? ''),
                ) != null && GetCartCall.errorMessage(
                  (_model.checkoutCart?.jsonBody ?? ''),
                ) != '' ? GetCartCall.errorMessage(
                (_model.checkoutCart?.jsonBody ?? ''),
              ) : (_model.checkoutCart?.exceptionMessage ?? '')) != null && (GetCartCall.errorMessage(
                  (_model.checkoutCart?.jsonBody ?? ''),
                ) != null && GetCartCall.errorMessage(
                  (_model.checkoutCart?.jsonBody ?? ''),
                ) != '' ? GetCartCall.errorMessage(
                (_model.checkoutCart?.jsonBody ?? ''),
              ) : (_model.checkoutCart?.exceptionMessage ?? '')) != '' ? (GetCartCall.errorMessage(
                  (_model.checkoutCart?.jsonBody ?? ''),
                ) != null && GetCartCall.errorMessage(
                  (_model.checkoutCart?.jsonBody ?? ''),
                ) != '' ? GetCartCall.errorMessage(
                (_model.checkoutCart?.jsonBody ?? ''),
              ) : (_model.checkoutCart?.exceptionMessage ?? '')) : (_model.checkoutCart?.bodyText ?? '')}';
        safeSetState(() {});
      }
    });

    _model.textFieldTextController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();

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
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: true,
          leading: FlutterFlowIconButton(
            buttonSize: 40.0,
            icon: Icon(
              Icons.chevron_left,
              color: FlutterFlowTheme.of(context).lensBlue,
              size: 24.0,
            ),
            onPressed: () async {
              logFirebaseEvent('CHEKOUT_PAGE_IconButton_ON_TAP');
              logFirebaseEvent('IconButton_navigate_back');
              context.safePop();
            },
          ),
          title: Text(
            'Checkout',
            style: FlutterFlowTheme.of(context).titleLarge.override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).titleLarge.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleLarge.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).checkoutNavy,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).titleLarge.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: false,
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
                child: Padding(
                  padding: EdgeInsets.all(18.0),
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
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment:
                                (FFMainAxisAlignment.start).flutterValue,
                            crossAxisAlignment:
                                (FFCrossAxisAlignment.center).flutterValue,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Expanded(
                                child: Text(
                                  _model.loadingCustomerProfile!
                                      ? 'Loading account email...'
                                      : (_model.customerEmail != ''
                                          ? _model.customerEmail!
                                          : _model.customerProfileError!),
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
                                        color: _model.customerEmail != ''
                                            ? FlutterFlowTheme.of(context)
                                                .checkoutGrey
                                            : FlutterFlowTheme.of(context)
                                                .checkoutError,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                              FFButtonWidget(
                                onPressed: () async {
                                  logFirebaseEvent(
                                      'CHEKOUT_PAGE_Button_ON_TAP');
                                  logFirebaseEvent('Button_navigate_to');

                                  context.pushNamed(
                                      PersonalInformationEditPageWidget
                                          .routeName);
                                },
                                text: _model.customerEmail != ''
                                    ? 'Edit Profile'
                                    : 'Add Email',
                                options: FFButtonOptions(
                                  height: 44.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: FlutterFlowTheme.of(context).lensBlue,
                                  textStyle: TextStyle(
                                    color: Colors.white,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                              ),
                            ].divide(SizedBox(width: 12.0)),
                          ),
                          Text(
                            'Delivery address',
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
                                  color:
                                      FlutterFlowTheme.of(context).checkoutNavy,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: Color(0xFFF5F6F8),
                              borderRadius: BorderRadius.circular(14.0),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    (FFMainAxisAlignment.start).flutterValue,
                                crossAxisAlignment:
                                    (FFCrossAxisAlignment.center).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Icon(
                                    Icons.location_on_outlined,
                                    color:
                                        FlutterFlowTheme.of(context).lensBlue,
                                    size: 24.0,
                                  ),
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.start)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Text(
                                          _model.loadingAddress!
                                              ? 'Loading saved address...'
                                              : (_model.hasShippingAddress!
                                                  ? _model.deliveryName!
                                                  : 'No saved shipping address'),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyLarge
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyLarge
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyLarge
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .checkoutGrey,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontStyle,
                                              ),
                                        ),
                                        if (_model.hasShippingAddress! &&
                                            (_model.deliveryPhone != ''))
                                          Text(
                                            _model.deliveryPhone!,
                                            style: FlutterFlowTheme.of(context)
                                                .bodySmall
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmall
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .checkoutGrey,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontStyle,
                                                ),
                                          ),
                                        if (_model.hasShippingAddress! &&
                                            (_model.deliveryStreet != ''))
                                          Text(
                                            _model.deliveryStreet!,
                                            style: FlutterFlowTheme.of(context)
                                                .bodySmall
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmall
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .checkoutGrey,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontStyle,
                                                ),
                                          ),
                                        if (_model.hasShippingAddress! &&
                                            (_model.deliveryAddress2 != ''))
                                          Text(
                                            _model.deliveryAddress2!,
                                            style: FlutterFlowTheme.of(context)
                                                .bodySmall
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmall
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .checkoutGrey,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontStyle,
                                                ),
                                          ),
                                        if (_model.hasShippingAddress! &&
                                            (_model.deliveryCityStatePin != ''))
                                          Text(
                                            _model.deliveryCityStatePin!,
                                            style: FlutterFlowTheme.of(context)
                                                .bodySmall
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmall
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .checkoutGrey,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontStyle,
                                                ),
                                          ),
                                        if (_model.hasShippingAddress! &&
                                            (_model.deliveryCountry != ''))
                                          Text(
                                            _model.deliveryCountry!,
                                            style: FlutterFlowTheme.of(context)
                                                .bodySmall
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmall
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .checkoutGrey,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontStyle,
                                                ),
                                          ),
                                        if (_model.deliveryAddressError != '')
                                          Text(
                                            _model.deliveryAddressError!,
                                            style: FlutterFlowTheme.of(context)
                                                .bodySmall
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodySmall
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .checkoutError,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontStyle,
                                                ),
                                          ),
                                      ].divide(SizedBox(height: 4.0)),
                                    ),
                                  ),
                                  FFButtonWidget(
                                    onPressed: () async {
                                      logFirebaseEvent(
                                          'CHEKOUT_PAGE_Button_ON_TAP');
                                      logFirebaseEvent('Button_navigate_to');

                                      context.pushNamed(
                                        SavedAddressWidget.routeName,
                                        queryParameters: {
                                          'returnToCheckout': serializeParam(
                                            true,
                                            ParamType.bool,
                                          ),
                                        }.withoutNulls,
                                      );
                                    },
                                    text: _model.hasShippingAddress!
                                        ? 'Change'
                                        : 'Add Address',
                                    options: FFButtonOptions(
                                      height: 44.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color:
                                          FlutterFlowTheme.of(context).lensBlue,
                                      textStyle: TextStyle(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(12.0),
                                    ),
                                  ),
                                ].divide(SizedBox(width: 12.0)),
                              ),
                            ),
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
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment:
                                (FFMainAxisAlignment.start).flutterValue,
                            crossAxisAlignment:
                                (FFCrossAxisAlignment.center).flutterValue,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                'Order summary',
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
                                      color: FlutterFlowTheme.of(context)
                                          .checkoutNavy,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                              ),
                              Spacer(),
                              Text(
                                '${_model.cartItems.length.toString()} items',
                                style: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .lensMuted,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                              ),
                            ],
                          ),
                          if (valueOrDefault<bool>(
                            _model.loadingCart,
                            false,
                          ))
                            Text(
                              'Loading your WooCommerce cart…',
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
                                    color:
                                        FlutterFlowTheme.of(context).lensMuted,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          if (valueOrDefault<bool>(
                            _model.totalsFailed,
                            false,
                          ))
                            Text(
                              _model.totalsErrorMessage != ''
                                  ? _model.totalsErrorMessage!
                                  : 'Cart totals could not be loaded. Retry the request.',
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
                                    color: FlutterFlowTheme.of(context).error,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          if (valueOrDefault<bool>(
                            _model.totalsFailed,
                            false,
                          ))
                            FFButtonWidget(
                              onPressed: () async {
                                logFirebaseEvent('CHEKOUT_PAGE_Button_ON_TAP');
                                if (_model.onlinePaymentRequired!) {
                                  return;
                                }
                                logFirebaseEvent('Button_navigate_to');
                                if (Navigator.of(context).canPop()) {
                                  context.pop();
                                }
                                context.pushNamed(ChekoutWidget.routeName);
                              },
                              text: 'Retry totals',
                              options: FFButtonOptions(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: FlutterFlowTheme.of(context).lensBlue,
                                textStyle: TextStyle(
                                  color: Colors.white,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                          if (valueOrDefault<bool>(
                            !_model.loadingCart! &&
                                (_model.cartItems.length == 0),
                            false,
                          ))
                            Text(
                              'Your cart is empty.',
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
                                    color:
                                        FlutterFlowTheme.of(context).lensMuted,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          if (valueOrDefault<bool>(
                            !_model.loadingCart! &&
                                !_model.cartFailed! &&
                                (_model.cartItems.length > 0),
                            false,
                          ))
                            Builder(
                              builder: (context) {
                                final cartItem = _model.cartItems.toList();

                                return ListView.separated(
                                  padding: EdgeInsets.zero,
                                  primary: false,
                                  shrinkWrap: true,
                                  scrollDirection: Axis.vertical,
                                  itemCount: cartItem.length,
                                  separatorBuilder: (_, __) =>
                                      SizedBox(height: 10.0),
                                  itemBuilder: (context, cartItemIndex) {
                                    final cartItemItem =
                                        cartItem[cartItemIndex];
                                    return Container(
                                      decoration: BoxDecoration(
                                        color: Color(0xFFF5F6F8),
                                        borderRadius:
                                            BorderRadius.circular(14.0),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(12.0),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              (FFMainAxisAlignment.start)
                                                  .flutterValue,
                                          crossAxisAlignment:
                                              (FFCrossAxisAlignment.center)
                                                  .flutterValue,
                                          textBaseline: TextBaseline.alphabetic,
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(12.0),
                                              child: Container(
                                                width: 72.0,
                                                height: 72.0,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          12.0),
                                                ),
                                                child: CachedNetworkImage(
                                                  fadeInDuration: Duration(
                                                      milliseconds: 500),
                                                  fadeOutDuration: Duration(
                                                      milliseconds: 500),
                                                  imageUrl: functions
                                                      .wooCartItemImage(
                                                          cartItemItem),
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    (FFMainAxisAlignment.start)
                                                        .flutterValue,
                                                crossAxisAlignment:
                                                    (FFCrossAxisAlignment.start)
                                                        .flutterValue,
                                                textBaseline:
                                                    TextBaseline.alphabetic,
                                                children: [
                                                  Text(
                                                    functions.decodeHtml(
                                                        functions
                                                            .wooCartItemValue(
                                                                cartItemItem,
                                                                'name')),
                                                    maxLines: 2,
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyLarge
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .checkoutBlack,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                  if (functions
                                                      .wooCartItemShowsPrescription(
                                                          cartItemItem,
                                                          FFAppState()
                                                              .selectedPrescriptionMethod,
                                                          FFAppState()
                                                              .selectedLensProductId))
                                                    Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          (FFMainAxisAlignment
                                                                  .start)
                                                              .flutterValue,
                                                      crossAxisAlignment:
                                                          (FFCrossAxisAlignment
                                                                  .start)
                                                              .flutterValue,
                                                      textBaseline: TextBaseline
                                                          .alphabetic,
                                                      children: [
                                                        Text(
                                                          'Lens: ${FFAppState().selectedLensType} - ${FFAppState().selectedLensPackage}',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelSmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .checkoutMuted,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                        if (FFAppState()
                                                                .selectedPrescriptionMethod ==
                                                            'Enter Power')
                                                          Text(
                                                            'Prescription: Power entered',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .checkoutMuted,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        if ((FFAppState()
                                                                    .selectedPrescriptionMethod ==
                                                                'Enter Power') &&
                                                            (FFAppState()
                                                                    .selectedPrescriptionRightSphere !=
                                                                ''))
                                                          Text(
                                                            'Right SPH: ${FFAppState().selectedPrescriptionRightSphere}',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .checkoutMuted,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        if ((FFAppState()
                                                                    .selectedPrescriptionMethod ==
                                                                'Enter Power') &&
                                                            (FFAppState()
                                                                    .selectedPrescriptionRightCylinder !=
                                                                ''))
                                                          Text(
                                                            'Right CYL: ${FFAppState().selectedPrescriptionRightCylinder}',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .checkoutMuted,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        if ((FFAppState()
                                                                    .selectedPrescriptionMethod ==
                                                                'Enter Power') &&
                                                            (FFAppState()
                                                                    .selectedPrescriptionRightAxis !=
                                                                ''))
                                                          Text(
                                                            'Right Axis: ${FFAppState().selectedPrescriptionRightAxis}',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .checkoutMuted,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        if ((FFAppState()
                                                                    .selectedPrescriptionMethod ==
                                                                'Enter Power') &&
                                                            (FFAppState()
                                                                    .selectedPrescriptionRightAdd !=
                                                                ''))
                                                          Text(
                                                            'Right ADD: ${FFAppState().selectedPrescriptionRightAdd}',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .checkoutMuted,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        if ((FFAppState()
                                                                    .selectedPrescriptionMethod ==
                                                                'Enter Power') &&
                                                            (FFAppState()
                                                                    .selectedPrescriptionLeftSphere !=
                                                                ''))
                                                          Text(
                                                            'Left SPH: ${FFAppState().selectedPrescriptionLeftSphere}',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .checkoutMuted,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        if ((FFAppState()
                                                                    .selectedPrescriptionMethod ==
                                                                'Enter Power') &&
                                                            (FFAppState()
                                                                    .selectedPrescriptionLeftCylinder !=
                                                                ''))
                                                          Text(
                                                            'Left CYL: ${FFAppState().selectedPrescriptionLeftCylinder}',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .checkoutMuted,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        if ((FFAppState()
                                                                    .selectedPrescriptionMethod ==
                                                                'Enter Power') &&
                                                            (FFAppState()
                                                                    .selectedPrescriptionLeftAxis !=
                                                                ''))
                                                          Text(
                                                            'Left Axis: ${FFAppState().selectedPrescriptionLeftAxis}',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .checkoutMuted,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        if ((FFAppState()
                                                                    .selectedPrescriptionMethod ==
                                                                'Enter Power') &&
                                                            (FFAppState()
                                                                    .selectedPrescriptionLeftAdd !=
                                                                ''))
                                                          Text(
                                                            'Left ADD: ${FFAppState().selectedPrescriptionLeftAdd}',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .checkoutMuted,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        if ((FFAppState()
                                                                    .selectedPrescriptionMethod ==
                                                                'Enter Power') &&
                                                            (FFAppState()
                                                                    .selectedPrescriptionPd !=
                                                                ''))
                                                          Text(
                                                            'PD: ${FFAppState().selectedPrescriptionPd}',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .checkoutMuted,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                        if ((FFAppState()
                                                                    .selectedPrescriptionMethod ==
                                                                'Upload Prescription') &&
                                                            (FFAppState()
                                                                    .selectedPrescriptionUrl !=
                                                                ''))
                                                          Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                (FFMainAxisAlignment
                                                                        .start)
                                                                    .flutterValue,
                                                            crossAxisAlignment:
                                                                (FFCrossAxisAlignment
                                                                        .center)
                                                                    .flutterValue,
                                                            textBaseline:
                                                                TextBaseline
                                                                    .alphabetic,
                                                            children: [
                                                              Icon(
                                                                Icons
                                                                    .check_circle,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensBlue,
                                                                size: 16.0,
                                                              ),
                                                              Text(
                                                                'Prescription: Uploaded',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .labelSmall
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .labelSmall
                                                                            .fontStyle,
                                                                      ),
                                                                      color: FlutterFlowTheme.of(
                                                                              context)
                                                                          .checkoutMuted,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                            ].divide(SizedBox(
                                                                width: 4.0)),
                                                          ),
                                                        if (FFAppState()
                                                                .selectedPrescriptionMethod ==
                                                            'later')
                                                          Text(
                                                            'Prescription: Will send later',
                                                            style: FlutterFlowTheme
                                                                    .of(context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .checkoutMuted,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                          ),
                                                      ].divide(SizedBox(
                                                          height: 3.0)),
                                                    ),
                                                  Text(
                                                    'Quantity: ${functions.wooCartItemValue(cartItemItem, 'quantity')}',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .labelMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .checkoutMuted,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                  ),
                                                ].divide(SizedBox(height: 6.0)),
                                              ),
                                            ),
                                            Text(
                                              functions.formatWooPrice(
                                                  functions.cartLineUnitPrice(
                                                      cartItemItem),
                                                  _model.currencySymbol)!,
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .checkoutNavy,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .fontStyle,
                                                      ),
                                            ),
                                          ].divide(SizedBox(width: 12.0)),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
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
                            'Coupon code',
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
                                  color: FlutterFlowTheme.of(context).lensInk,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                ),
                          ),
                          if (valueOrDefault<bool>(
                            _model.loadingTotals,
                            false,
                          ))
                            Text(
                              'Loading price details...',
                              style: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                                    color:
                                        FlutterFlowTheme.of(context).lensMuted,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodySmall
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
                                child: TextFormField(
                                  controller: _model.textFieldTextController,
                                  focusNode: _model.textFieldFocusNode,
                                  enabled: false,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    labelText: 'Coupon code',
                                    hintText: 'Enter a coupon code',
                                    hintStyle: TextStyle(
                                      color: FlutterFlowTheme.of(context)
                                          .checkoutPlaceholder,
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0x00000000),
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(12.0),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0x00000000),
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
                                    fillColor: Color(0xFFF5F6F8),
                                  ),
                                  style: TextStyle(
                                    color: FlutterFlowTheme.of(context)
                                        .checkoutBlack,
                                  ),
                                  maxLines: null,
                                  validator: _model
                                      .textFieldTextControllerValidator
                                      .asValidator(context),
                                ),
                              ),
                              FFButtonWidget(
                                onPressed: true
                                    ? null
                                    : () {
                                        print('Button pressed ...');
                                      },
                                text: 'Apply',
                                options: FFButtonOptions(
                                  height: 48.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: FlutterFlowTheme.of(context).lensBlue,
                                  textStyle: TextStyle(
                                    color: Colors.white,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                              ),
                            ].divide(SizedBox(width: 10.0)),
                          ),
                          Text(
                            'Coupon validation is not connected to the current WooCommerce API.',
                            style: FlutterFlowTheme.of(context)
                                .labelSmall
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).lensMuted,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .fontStyle,
                                ),
                          ),
                        ].divide(SizedBox(height: 10.0)),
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
                            'Price details',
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
                                  color:
                                      FlutterFlowTheme.of(context).checkoutNavy,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                ),
                          ),
                          if (_model.totalsLoaded! &&
                              !_model.loadingTotals! &&
                              (_model.cartItems.toList().isNotEmpty)!)
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  'Items (incl. GST)',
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
                                        color: FlutterFlowTheme.of(context)
                                            .checkoutMuted,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                                Spacer(),
                                Text(
                                  functions.formatCheckoutMajorPrice(
                                      _model.cartSubtotal,
                                      _model.currencySymbol),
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
                                        color: FlutterFlowTheme.of(context)
                                            .checkoutNavy,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ],
                            ),
                          if (_model.totalsLoaded! &&
                              !_model.loadingTotals! &&
                              functions.hasPositiveAmount(_model.cartDiscount!))
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  'Discount',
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
                                        color: FlutterFlowTheme.of(context)
                                            .checkoutMuted,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                                Spacer(),
                                Text(
                                  functions.formatCheckoutMajorPrice(
                                      _model.cartDiscount,
                                      _model.currencySymbol),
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
                                        color: FlutterFlowTheme.of(context)
                                            .checkoutNavy,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ],
                            ),
                          if (_model.totalsLoaded! &&
                              !_model.loadingTotals! &&
                              (_model.cartItems.toList().isNotEmpty)!)
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  'Delivery',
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
                                        color: FlutterFlowTheme.of(context)
                                            .checkoutMuted,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                                Spacer(),
                                Text(
                                  functions.formatCheckoutMajorPrice(
                                      _model.cartShipping,
                                      _model.currencySymbol),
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
                                        color: FlutterFlowTheme.of(context)
                                            .checkoutNavy,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ],
                            ),
                          if (_model.totalsLoaded! &&
                              !_model.loadingTotals! &&
                              (_model.selectedPaymentMethod == 'cod') &&
                              functions
                                  .hasPositiveAmount(_model.cartCodCharge!))
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  'COD charge',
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
                                        color: FlutterFlowTheme.of(context)
                                            .checkoutMuted,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                                Spacer(),
                                Text(
                                  functions.formatCheckoutMajorPrice(
                                      _model.cartCodCharge,
                                      _model.currencySymbol),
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
                                        color: FlutterFlowTheme.of(context)
                                            .checkoutNavy,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ],
                            ),
                          Divider(
                            height: 1.0,
                            thickness: 1.0,
                            color: FlutterFlowTheme.of(context).lensBorder,
                          ),
                          if (_model.totalsLoaded! &&
                              !_model.loadingTotals! &&
                              (_model.cartItems.toList().isNotEmpty)!)
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  'Total payable',
                                  style: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .checkoutNavy,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                ),
                                Spacer(),
                                Text(
                                  functions.formatCheckoutMajorPrice(
                                      _model.cartTotal, _model.currencySymbol),
                                  style: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .checkoutNavy,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontStyle,
                                      ),
                                ),
                              ],
                            ),
                          if (_model.totalsLoaded! &&
                              !_model.loadingTotals! &&
                              _model.hasTax!)
                            Text(
                              'Includes GST ${functions.formatCheckoutMajorPrice(_model.cartTax, _model.currencySymbol)}',
                              style: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontStyle,
                                    ),
                                    color:
                                        FlutterFlowTheme.of(context).lensMuted,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                  ),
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
                            'Payment method',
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
                                  color: FlutterFlowTheme.of(context)
                                      .checkoutBlack,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                ),
                          ),
                          if (!_model.onlinePaymentRequired!)
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'CHEKOUT_PAGE_Container_ON_TAP');
                                if (_model.onlinePaymentRequired!) {
                                  return;
                                }
                                logFirebaseEvent('Container_update_page_state');
                                _model.selectedPaymentMethod = 'cod';
                                safeSetState(() {});
                                logFirebaseEvent('Container_update_page_state');
                                _model.loadingTotals = false;
                                safeSetState(() {});
                                logFirebaseEvent('Container_update_page_state');
                                _model.totalsLoaded = true;
                                safeSetState(() {});
                                logFirebaseEvent('Container_update_page_state');
                                _model.cartTotal =
                                    functions.checkoutPayableMinorUnits(
                                        _model.cartSubtotal,
                                        _model.cartShipping,
                                        _model.cartDiscount,
                                        _model.cartCodCharge,
                                        true);
                                safeSetState(() {});
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: _model.selectedPaymentMethod == 'cod'
                                      ? Color(0xFFF1F5FF)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(14.0),
                                  border: Border.all(
                                    color:
                                        FlutterFlowTheme.of(context).lensBlue,
                                    width: 1.0,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        (FFMainAxisAlignment.start)
                                            .flutterValue,
                                    crossAxisAlignment:
                                        (FFCrossAxisAlignment.center)
                                            .flutterValue,
                                    textBaseline: TextBaseline.alphabetic,
                                    children: [
                                      Container(
                                        width: 44.0,
                                        height: 44.0,
                                        decoration: BoxDecoration(
                                          color: Color(0xFFEAF0FF),
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                        ),
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: Icon(
                                          Icons.payments_outlined,
                                          color: FlutterFlowTheme.of(context)
                                              .lensBlue,
                                          size: 24.0,
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              (FFMainAxisAlignment.start)
                                                  .flutterValue,
                                          crossAxisAlignment:
                                              (FFCrossAxisAlignment.start)
                                                  .flutterValue,
                                          textBaseline: TextBaseline.alphabetic,
                                          children: [
                                            Text(
                                              'Cash on Delivery (COD)',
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
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensInk,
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
                                            Text(
                                              'Pay when your order is delivered.',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelSmall
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .checkoutMuted,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontStyle,
                                                      ),
                                            ),
                                          ].divide(SizedBox(height: 4.0)),
                                        ),
                                      ),
                                      Container(
                                        width: 24.0,
                                        height: 24.0,
                                        child: Stack(
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          children: [
                                            if (_model.selectedPaymentMethod ==
                                                'cod')
                                              Icon(
                                                Icons.radio_button_checked,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lensBlue,
                                                size: 24.0,
                                              ),
                                            if (_model.selectedPaymentMethod !=
                                                'cod')
                                              Icon(
                                                Icons.radio_button_unchecked,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .checkoutMuted,
                                                size: 24.0,
                                              ),
                                          ],
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 12.0)),
                                  ),
                                ),
                              ),
                            ),
                          InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              logFirebaseEvent('CHEKOUT_PAGE_Container_ON_TAP');
                              logFirebaseEvent('Container_update_page_state');
                              _model.selectedPaymentMethod = 'razorpay';
                              safeSetState(() {});
                              logFirebaseEvent('Container_update_page_state');
                              _model.loadingTotals = false;
                              safeSetState(() {});
                              logFirebaseEvent('Container_update_page_state');
                              _model.totalsLoaded = true;
                              safeSetState(() {});
                              logFirebaseEvent('Container_update_page_state');
                              _model.cartTotal =
                                  functions.checkoutPayableMinorUnits(
                                      _model.cartSubtotal,
                                      _model.cartShipping,
                                      _model.cartDiscount,
                                      _model.cartCodCharge,
                                      false);
                              safeSetState(() {});
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color:
                                    _model.selectedPaymentMethod == 'razorpay'
                                        ? Color(0xFFF1F5FF)
                                        : Colors.white,
                                borderRadius: BorderRadius.circular(14.0),
                                border: Border.all(
                                  color: FlutterFlowTheme.of(context).lensBlue,
                                  width: 1.0,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.start).flutterValue,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.center)
                                          .flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Container(
                                      width: 44.0,
                                      height: 44.0,
                                      decoration: BoxDecoration(
                                        color: Color(0xFFEAF0FF),
                                        borderRadius:
                                            BorderRadius.circular(10.0),
                                      ),
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Text(
                                        'R',
                                        style: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .fontStyle,
                                              ),
                                              color: Color(0xFF072654),
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontStyle,
                                            ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            (FFMainAxisAlignment.start)
                                                .flutterValue,
                                        crossAxisAlignment:
                                            (FFCrossAxisAlignment.start)
                                                .flutterValue,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Text(
                                            'Razorpay',
                                            style: FlutterFlowTheme.of(context)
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensInk,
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
                                          Text(
                                            'Pay securely using UPI, Credit/Debit Cards and Net Banking.',
                                            maxLines: 2,
                                            style: FlutterFlowTheme.of(context)
                                                .labelSmall
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelSmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelSmall
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .checkoutMuted,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelSmall
                                                          .fontStyle,
                                                ),
                                          ),
                                        ].divide(SizedBox(height: 4.0)),
                                      ),
                                    ),
                                    Container(
                                      width: 24.0,
                                      height: 24.0,
                                      child: Stack(
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        children: [
                                          if (_model.selectedPaymentMethod ==
                                              'razorpay')
                                            Icon(
                                              Icons.radio_button_checked,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .lensBlue,
                                              size: 24.0,
                                            ),
                                          if (_model.selectedPaymentMethod !=
                                              'razorpay')
                                            Icon(
                                              Icons.radio_button_unchecked,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .checkoutMuted,
                                              size: 24.0,
                                            ),
                                        ],
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 12.0)),
                                ),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(height: 12.0)),
                      ),
                      if (_model.onlinePaymentRequired ?? true)
                        Text(
                          'Frame + Lens and contact lens orders must be paid online.',
                          style: FlutterFlowTheme.of(context)
                              .bodySmall
                              .override(
                                font: GoogleFonts.inter(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodySmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodySmall
                                      .fontStyle,
                                ),
                                color:
                                    FlutterFlowTheme.of(context).checkoutMuted,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .fontStyle,
                              ),
                        ),
                    ].divide(SizedBox(height: 24.0)),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.stretch).flutterValue,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        'Frames and sunglasses without prescription lenses may be returned or exchanged within 7 days. Prescription lenses, frames fitted with prescription lenses and contact lenses cannot be returned.',
                        style: FlutterFlowTheme.of(context).bodySmall.override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).lensMuted,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontStyle,
                            ),
                      ),
                      if ((_model.selectedPaymentMethod == 'cod') &&
                          !_model.placingOrder!)
                        FFButtonWidget(
                          onPressed: (_model.loadingCart! ||
                                  _model.cartFailed! ||
                                  !_model.hasShippingAddress! ||
                                  _model.loadingCustomerProfile! ||
                                  (_model.customerEmail == '') ||
                                  (_model.cartItems.length == 0) ||
                                  _model.orderPlaced!)
                              ? null
                              : () async {
                                  logFirebaseEvent(
                                      'CHEKOUT_PAGE_Button_ON_TAP');
                                  var _shouldSetState = false;
                                  if (_model.placingOrder! ||
                                      _model.orderPlaced!) {
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  }
                                  if (!_model.hasShippingAddress! ||
                                      (((_model.deliveryName!).trim()) == '') ||
                                      (((_model.deliveryPhone!).trim()) ==
                                          '') ||
                                      (((_model.deliveryStreet!).trim()) ==
                                          '') ||
                                      (((_model.deliveryCity!).trim()) == '') ||
                                      (((_model.deliveryState!).trim()) ==
                                          '') ||
                                      (((_model.deliveryPostcode!).trim()) ==
                                          '') ||
                                      (((_model.deliveryCountryCode!).trim()) ==
                                          '')) {
                                    logFirebaseEvent('Button_show_snack_bar');
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Add a complete delivery address before placing your order.',
                                          style: TextStyle(),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                      ),
                                    );
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  }
                                  if (_model.loadingCart! ||
                                      _model.cartFailed! ||
                                      (_model.cartItems.length == 0)) {
                                    logFirebaseEvent('Button_show_snack_bar');
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Your WooCommerce cart is not ready. Refresh your cart and try again.',
                                          style: TextStyle(),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                      ),
                                    );
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  }
                                  if (_model.loadingCustomerProfile! ||
                                      (((_model.customerEmail!).trim()) ==
                                          '')) {
                                    logFirebaseEvent('Button_show_snack_bar');
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'A valid WooCommerce account email is required for checkout.',
                                          style: TextStyle(),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                      ),
                                    );
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  }
                                  logFirebaseEvent('Button_update_page_state');
                                  _model.placingOrder = true;
                                  safeSetState(() {});
                                  logFirebaseEvent('Button_update_page_state');
                                  _model.checkoutTotalSnapshot =
                                      _model.cartTotal;
                                  safeSetState(() {});
                                  logFirebaseEvent('Button_custom_action');
                                  _model.codCheckoutResult =
                                      await actions.wooPlaceCodOrder(
                                    context,
                                    _model.deliveryName!,
                                    _model.customerEmail!,
                                    _model.deliveryPhone!,
                                    _model.deliveryStreet!,
                                    _model.deliveryAddress2!,
                                    _model.deliveryCity!,
                                    _model.deliveryState!,
                                    _model.deliveryPostcode!,
                                    _model.deliveryCountryCode!,
                                  );
                                  _shouldSetState = true;
                                  logFirebaseEvent('Button_update_page_state');
                                  _model.codOrderResponse =
                                      _model.codCheckoutResult;
                                  safeSetState(() {});
                                  logFirebaseEvent('Button_update_page_state');
                                  _model.placingOrder = false;
                                  safeSetState(() {});
                                  if (functions.wooCodOrderSucceeded(
                                      _model.codOrderResponse!)) {
                                    logFirebaseEvent(
                                        'Button_update_page_state');
                                    _model.orderPlaced = true;
                                    safeSetState(() {});
                                    logFirebaseEvent(
                                        'Button_update_page_state');
                                    _model.placedOrderNumber =
                                        functions.wooCodOrderValue(
                                            _model.codOrderResponse!,
                                            'order_number');
                                    safeSetState(() {});
                                    if (_model.placedOrderNumber == '') {
                                      logFirebaseEvent(
                                          'Button_update_page_state');
                                      _model.placedOrderNumber =
                                          functions.wooCodOrderValue(
                                              _model.codOrderResponse!,
                                              'order_id');
                                      safeSetState(() {});
                                    }
                                    logFirebaseEvent(
                                        'Button_update_page_state');
                                    _model.checkoutPaymentMethod =
                                        functions.wooCodOrderValue(
                                            _model.codOrderResponse!,
                                            'payment_method');
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_update_app_state');
                                    FFAppState().cartBadgeCount = 0;
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_custom_action');
                                    await actions.initializeCartToken(
                                      context,
                                    );
                                    logFirebaseEvent('Button_navigate_to');

                                    context.pushNamed(
                                      OrderSuccessWidget.routeName,
                                      queryParameters: {
                                        'orderId': serializeParam(
                                          functions.wooCodOrderValue(
                                              _model.codOrderResponse!,
                                              'order_id'),
                                          ParamType.String,
                                        ),
                                        'orderTotal': serializeParam(
                                          _model.checkoutTotalSnapshot,
                                          ParamType.String,
                                        ),
                                        'paymentMethod': serializeParam(
                                          'Cash on Delivery',
                                          ParamType.String,
                                        ),
                                        'orderDate': serializeParam(
                                          dateTimeFormat(
                                            "yMMMd",
                                            getCurrentTimestamp,
                                            locale: FFLocalizations.of(context)
                                                .languageCode,
                                          ),
                                          ParamType.String,
                                        ),
                                        'itemSubtotal': serializeParam(
                                          functions.formatCheckoutMajorPrice(
                                              _model.cartSubtotal,
                                              _model.currencySymbol),
                                          ParamType.String,
                                        ),
                                      }.withoutNulls,
                                    );
                                  } else {
                                    logFirebaseEvent(
                                        'Button_update_page_state');
                                    _model.checkoutFailureMessage = functions
                                                .wooCodOrderValue(
                                                    _model.codOrderResponse!,
                                                    'message') !=
                                            ''
                                        ? functions.wooCodOrderValue(
                                            _model.codOrderResponse!, 'message')
                                        : 'Order was not confirmed. Your cart is unchanged.';
                                    safeSetState(() {});
                                  }

                                  if (_shouldSetState) safeSetState(() {});
                                },
                          text: 'Place COD Order',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 54.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).lensBlue,
                            textStyle: TextStyle(
                              color: Colors.white,
                            ),
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ),
                      if ((_model.selectedPaymentMethod == 'cod') &&
                          _model.placingOrder!)
                        FFButtonWidget(
                          onPressed: true
                              ? null
                              : () {
                                  print('Button pressed ...');
                                },
                          text: 'Placing order...',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 54.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).lensBlue,
                            textStyle: TextStyle(
                              color: Colors.white,
                            ),
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ),
                      if (_model.checkoutFailureMessage != '')
                        Text(
                          _model.checkoutFailureMessage!,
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
                                color:
                                    FlutterFlowTheme.of(context).checkoutError,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                        ),
                      if ((_model.selectedPaymentMethod == 'razorpay') &&
                          !_model.waitingForPayment! &&
                          !_model.paymentNotCompleted!)
                        FFButtonWidget(
                          onPressed: (_model.loadingCart! ||
                                  _model.cartFailed! ||
                                  !_model.hasShippingAddress! ||
                                  _model.loadingCustomerProfile! ||
                                  (_model.customerEmail == '') ||
                                  (_model.cartItems.length == 0))
                              ? null
                              : () async {
                                  logFirebaseEvent(
                                      'CHEKOUT_PAGE_Button_ON_TAP');
                                  var _shouldSetState = false;
                                  if (_model.placingOrder! ||
                                      !_model.hasShippingAddress! ||
                                      (_model.customerEmail == '')) {
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  }
                                  logFirebaseEvent('Button_update_page_state');
                                  _model.placingOrder = true;
                                  safeSetState(() {});
                                  logFirebaseEvent('Button_update_page_state');
                                  _model.checkoutTotalSnapshot =
                                      _model.cartTotal;
                                  safeSetState(() {});
                                  logFirebaseEvent('Button_custom_action');
                                  _model.onlineCheckoutResult =
                                      await actions.wooPlaceOnlineOrder(
                                    context,
                                    _model.deliveryName!,
                                    _model.customerEmail!,
                                    _model.deliveryPhone!,
                                    _model.deliveryStreet!,
                                    _model.deliveryAddress2!,
                                    _model.deliveryCity!,
                                    _model.deliveryState!,
                                    _model.deliveryPostcode!,
                                    _model.deliveryCountryCode!,
                                  );
                                  _shouldSetState = true;
                                  logFirebaseEvent('Button_update_page_state');
                                  _model.placingOrder = false;
                                  safeSetState(() {});
                                  logFirebaseEvent('Button_update_page_state');
                                  _model.onlineOrderResponse =
                                      _model.onlineCheckoutResult;
                                  safeSetState(() {});
                                  if (functions.wooCodOrderSucceeded(
                                      _model.onlineOrderResponse!)) {
                                    logFirebaseEvent(
                                        'Button_update_page_state');
                                    _model.onlineOrderId =
                                        functions.wooOnlineOrderValue(
                                            _model.onlineOrderResponse!,
                                            'order_id');
                                    safeSetState(() {});
                                    logFirebaseEvent(
                                        'Button_update_page_state');
                                    _model.onlineRedirectUrl =
                                        functions.wooOnlineOrderValue(
                                            _model.onlineOrderResponse!,
                                            'redirect_url');
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_action_block');
                                    await _model.openOnlinePayment(context);
                                  } else {
                                    logFirebaseEvent(
                                        'Button_update_page_state');
                                    _model.checkoutFailureMessage =
                                        functions.wooOnlineOrderValue(
                                            _model.onlineOrderResponse!,
                                            'message');
                                    safeSetState(() {});
                                  }

                                  if (_shouldSetState) safeSetState(() {});
                                },
                          text: 'Pay Now',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 54.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).lensBlue,
                            textStyle: TextStyle(
                              color: Colors.white,
                            ),
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ),
                      if ((_model.selectedPaymentMethod == 'razorpay') &&
                          _model.placingOrder!)
                        FFButtonWidget(
                          onPressed: true
                              ? null
                              : () {
                                  print('Button pressed ...');
                                },
                          text: 'Opening payment...',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 54.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).lensBlue,
                            textStyle: TextStyle(
                              color: Colors.white,
                            ),
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ),
                      if (_model.paymentNotCompleted ?? true)
                        Text(
                          'Payment not completed. You can try again.',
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
                                color:
                                    FlutterFlowTheme.of(context).checkoutError,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                        ),
                      if (_model.waitingForPayment ?? true)
                        Text(
                          'Waiting for payment…',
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
                                color:
                                    FlutterFlowTheme.of(context).checkoutNavy,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                        ),
                      if (_model.waitingForPayment ?? true)
                        FFButtonWidget(
                          onPressed: _model.verifyingPayment!
                              ? null
                              : () async {
                                  logFirebaseEvent(
                                      'CHEKOUT_PAGE_Button_ON_TAP');
                                  logFirebaseEvent('Button_action_block');
                                  await _model.verifyOnlinePayment(context);
                                },
                          text: 'I have completed the payment',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 54.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).lensBlue,
                            textStyle: TextStyle(
                              color: Colors.white,
                            ),
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ),
                      if (_model.waitingForPayment ?? true)
                        FFButtonWidget(
                          onPressed: () async {
                            logFirebaseEvent('CHEKOUT_PAGE_Button_ON_TAP');
                            logFirebaseEvent('Button_update_page_state');
                            _model.waitingForPayment = false;
                            safeSetState(() {});
                          },
                          text: 'Cancel',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 48.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Colors.white,
                            textStyle: TextStyle(
                              color: FlutterFlowTheme.of(context).lensBlue,
                            ),
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ),
                      if (_model.paymentNotCompleted ?? true)
                        FFButtonWidget(
                          onPressed: () async {
                            logFirebaseEvent('CHEKOUT_PAGE_Button_ON_TAP');
                            logFirebaseEvent('Button_action_block');
                            await _model.openOnlinePayment(context);
                          },
                          text: 'Pay again',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 54.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).lensBlue,
                            textStyle: TextStyle(
                              color: Colors.white,
                            ),
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ),
                      if (_model.orderPlaced ?? true)
                        Text(
                          'WooCommerce order #${_model.placedOrderNumber}',
                          style:
                              FlutterFlowTheme.of(context).labelSmall.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .checkoutSuccess,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                  ),
                        ),
                    ].divide(SizedBox(height: 8.0)),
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
