import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/components/address_actions/address_actions_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'saved_address_model.dart';
export 'saved_address_model.dart';

/// DSL page SavedAddress
class SavedAddressWidget extends StatefulWidget {
  const SavedAddressWidget({
    super.key,
    this.returnToCheckout,
  });

  final bool? returnToCheckout;

  static String routeName = 'SavedAddress';
  static String routePath = 'saved-address';

  @override
  State<SavedAddressWidget> createState() => _SavedAddressWidgetState();
}

class _SavedAddressWidgetState extends State<SavedAddressWidget> {
  late SavedAddressModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SavedAddressModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'SavedAddress'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('SAVED_ADDRESS_SavedAddress_ON_INIT_STATE');
      logFirebaseEvent('SavedAddress_custom_action');
      _model.addressFetchJwtResult = await actions.getWooJwt(
        context,
      );
      if ((_model.addressFetchJwtResult == null ||
              _model.addressFetchJwtResult == '') ||
          (_model.addressFetchJwtResult == '')) {
        logFirebaseEvent('SavedAddress_update_page_state');
        _model.loadingShippingAddress = false;
        safeSetState(() {});
        logFirebaseEvent('SavedAddress_update_app_state');
        FFAppState().saveAddressError =
            'Your session has expired. Sign in again to load your address.';
        safeSetState(() {});
        return;
      }
      logFirebaseEvent('SavedAddress_backend_call');
      _model.shippingAddressResponse = await GetShippingAddressCall.call(
        token: _model.addressFetchJwtResult,
      );

      if ((_model.shippingAddressResponse?.succeeded ?? true)) {
        if (((int a0, int a1, bool a2) {
          return (a0 ?? 0) >= 200 && (a1 ?? 0) < 300 && a2 == true;
        }(
            (_model.shippingAddressResponse?.statusCode ?? 200),
            (_model.shippingAddressResponse?.statusCode ?? 200),
            GetShippingAddressCall.success(
              (_model.shippingAddressResponse?.jsonBody ?? ''),
            )!))!) {
          logFirebaseEvent('SavedAddress_update_app_state');
          FFAppState().addresses = [];
          safeSetState(() {});
          logFirebaseEvent('SavedAddress_update_app_state');
          FFAppState().addToAddresses(AddressDataStruct(
            id: 'woocommerce-shipping-address',
            type: 'Shipping Address',
            fullName: GetShippingAddressCall.fullName(
                      (_model.shippingAddressResponse?.jsonBody ?? ''),
                    ) !=
                    ''
                ? GetShippingAddressCall.fullName(
                    (_model.shippingAddressResponse?.jsonBody ?? ''),
                  )
                : '${GetShippingAddressCall.firstName(
                    (_model.shippingAddressResponse?.jsonBody ?? ''),
                  )} ${GetShippingAddressCall.lastName(
                    (_model.shippingAddressResponse?.jsonBody ?? ''),
                  )}',
            mobile: GetShippingAddressCall.phone(
              (_model.shippingAddressResponse?.jsonBody ?? ''),
            ),
            phoneCountryCode: '',
            country: (String a0) {
              return (a0 ?? '').trim();
            }(GetShippingAddressCall.country(
              (_model.shippingAddressResponse?.jsonBody ?? ''),
            )!),
            house: GetShippingAddressCall.address1(
              (_model.shippingAddressResponse?.jsonBody ?? ''),
            ),
            street: '',
            landmark: GetShippingAddressCall.address2(
              (_model.shippingAddressResponse?.jsonBody ?? ''),
            ),
            city: (String a0) {
              return (a0 ?? '').trim();
            }(GetShippingAddressCall.city(
              (_model.shippingAddressResponse?.jsonBody ?? ''),
            )!),
            state: (String a0) {
              return (a0 ?? '').trim();
            }(GetShippingAddressCall.state(
              (_model.shippingAddressResponse?.jsonBody ?? ''),
            )!),
            pinCode: (String a0) {
              return (a0 ?? '').trim();
            }(GetShippingAddressCall.postcode(
              (_model.shippingAddressResponse?.jsonBody ?? ''),
            )!),
            isDefault: true,
          ));
          safeSetState(() {});
          logFirebaseEvent('SavedAddress_update_app_state');
          FFAppState().selectedAddressId = 'woocommerce-shipping-address';
          safeSetState(() {});
          logFirebaseEvent('SavedAddress_update_app_state');
          FFAppState().saveAddressError = '';
          safeSetState(() {});
        } else {
          logFirebaseEvent('SavedAddress_update_app_state');
          FFAppState().saveAddressError = !(((String a0) {
                    return (a0 ?? '').trim();
                  }(GetShippingAddressCall.message(
                    (_model.shippingAddressResponse?.jsonBody ?? ''),
                  )!)) ==
                  '')
              ? GetShippingAddressCall.message(
                  (_model.shippingAddressResponse?.jsonBody ?? ''),
                )!
              : 'Unable to load your WooCommerce shipping address.';
          safeSetState(() {});
        }

        logFirebaseEvent('SavedAddress_update_page_state');
        _model.loadingShippingAddress = false;
        safeSetState(() {});
      } else {
        logFirebaseEvent('SavedAddress_update_page_state');
        _model.loadingShippingAddress = false;
        safeSetState(() {});
        logFirebaseEvent('SavedAddress_update_app_state');
        FFAppState().saveAddressError =
            'Unable to load your shipping address. Check your connection and try again.';
        safeSetState(() {});
      }
    });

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
        backgroundColor: Color(0xFFF6F7FA),
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: true,
          leading: FlutterFlowIconButton(
            buttonSize: 40.0,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: FlutterFlowTheme.of(context).lensBlue,
              size: 22.0,
            ),
            onPressed: () async {
              logFirebaseEvent('SAVED_ADDRESS_PAGE_IconButton_ON_TAP');
              logFirebaseEvent('IconButton_navigate_back');
              context.safePop();
            },
          ),
          title: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
            crossAxisAlignment: (FFCrossAxisAlignment.start).flutterValue,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                'My Addresses',
                style: FlutterFlowTheme.of(context).titleLarge.override(
                      font: GoogleFonts.inter(
                        fontWeight:
                            FlutterFlowTheme.of(context).titleLarge.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleLarge.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).lensInk,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).titleLarge.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleLarge.fontStyle,
                    ),
              ),
              Text(
                'Manage your delivery addresses',
                style: FlutterFlowTheme.of(context).labelMedium.override(
                      font: GoogleFonts.inter(
                        fontWeight:
                            FlutterFlowTheme.of(context).labelMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelMedium.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).lensMuted,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).labelMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).labelMedium.fontStyle,
                    ),
              ),
            ].divide(SizedBox(height: 2.0)),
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
                child: Stack(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          18.0, 18.0, 18.0, 20.0),
                      child: Builder(
                        builder: (context) {
                          final address = FFAppState().addresses.toList();

                          return ListView.separated(
                            padding: EdgeInsets.zero,
                            primary: false,
                            scrollDirection: Axis.vertical,
                            itemCount: address.length,
                            separatorBuilder: (_, __) => SizedBox(height: 10.0),
                            itemBuilder: (context, addressIndex) {
                              final addressItem = address[addressIndex];
                              return InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  logFirebaseEvent(
                                      'SAVED_ADDRESS_PAGE_Container_ON_TAP');
                                  if (valueOrDefault<bool>(
                                    widget!.returnToCheckout,
                                    false,
                                  )) {
                                    logFirebaseEvent(
                                        'Container_update_app_state');
                                    FFAppState().selectedAddressId =
                                        addressItem.id;
                                    safeSetState(() {});
                                    logFirebaseEvent('Container_navigate_back');
                                    context.safePop();
                                  }
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 12.0,
                                        color: Color(0x120D1B36),
                                        offset: Offset(
                                          0.0,
                                          3.0,
                                        ),
                                      )
                                    ],
                                    borderRadius: BorderRadius.circular(16.0),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(16.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.stretch)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Row(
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
                                              width: 42.0,
                                              height: 42.0,
                                              decoration: BoxDecoration(
                                                color: Color(0xFFEAF0FF),
                                                borderRadius:
                                                    BorderRadius.circular(12.0),
                                              ),
                                              child: Stack(
                                                alignment: AlignmentDirectional(
                                                    0.0, 0.0),
                                                children: [
                                                  if (addressItem.type ==
                                                      'Home')
                                                    Icon(
                                                      Icons.home_rounded,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .lensBlue,
                                                      size: 22.0,
                                                    ),
                                                  if (addressItem.type ==
                                                      'Work')
                                                    Icon(
                                                      Icons
                                                          .work_outline_rounded,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .lensBlue,
                                                      size: 22.0,
                                                    ),
                                                  if (addressItem.type ==
                                                      'Other')
                                                    Icon(
                                                      Icons
                                                          .location_on_outlined,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .lensBlue,
                                                      size: 22.0,
                                                    ),
                                                ],
                                              ),
                                            ),
                                            Column(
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
                                                  addressItem.type,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .titleMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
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
                                                                .titleMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                                Text(
                                                  'Shipping Address',
                                                  style: FlutterFlowTheme.of(
                                                          context)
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
                                                                .lensMuted,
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
                                              ].divide(SizedBox(height: 2.0)),
                                            ),
                                            Spacer(),
                                            if (addressItem.isDefault)
                                              Container(
                                                decoration: BoxDecoration(
                                                  color: Color(0xFFEAF0FF),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          999.0),
                                                ),
                                                child: Padding(
                                                  padding: EdgeInsetsDirectional
                                                      .fromSTEB(
                                                          10.0, 6.0, 10.0, 6.0),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        (FFMainAxisAlignment
                                                                .start)
                                                            .flutterValue,
                                                    crossAxisAlignment:
                                                        (FFCrossAxisAlignment
                                                                .center)
                                                            .flutterValue,
                                                    textBaseline:
                                                        TextBaseline.alphabetic,
                                                    children: [
                                                      Icon(
                                                        Icons
                                                            .check_circle_rounded,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensBlue,
                                                        size: 14.0,
                                                      ),
                                                      Text(
                                                        'Default',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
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
                                                                      .lensBlue,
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
                                                    ].divide(
                                                        SizedBox(width: 4.0)),
                                                  ),
                                                ),
                                              ),
                                            FlutterFlowIconButton(
                                              buttonSize: 40.0,
                                              icon: Icon(
                                                Icons.more_vert,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lensInk,
                                                size: 20.0,
                                              ),
                                              onPressed: () async {
                                                logFirebaseEvent(
                                                    'SAVED_ADDRESS_PAGE_IconButton_ON_TAP');
                                                logFirebaseEvent(
                                                    'IconButton_bottom_sheet');
                                                await showModalBottomSheet(
                                                  isScrollControlled: true,
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .lensSurface,
                                                  useSafeArea: true,
                                                  context: context,
                                                  builder: (context) {
                                                    return GestureDetector(
                                                      onTap: () {
                                                        FocusScope.of(context)
                                                            .unfocus();
                                                        FocusManager.instance
                                                            .primaryFocus
                                                            ?.unfocus();
                                                      },
                                                      child: Padding(
                                                        padding: MediaQuery
                                                            .viewInsetsOf(
                                                                context),
                                                        child: Container(
                                                          height: 150.0,
                                                          child:
                                                              AddressActionsWidget(
                                                            addressId:
                                                                addressItem.id,
                                                            address:
                                                                addressItem,
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ).then((value) =>
                                                    safeSetState(() {}));
                                              },
                                            ),
                                          ].divide(SizedBox(width: 10.0)),
                                        ),
                                        Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              (FFMainAxisAlignment.start)
                                                  .flutterValue,
                                          crossAxisAlignment:
                                              (FFCrossAxisAlignment.start)
                                                  .flutterValue,
                                          textBaseline: TextBaseline.alphabetic,
                                          children: [
                                            if (addressItem.fullName != '')
                                              Text(
                                                addressItem.fullName,
                                                style: FlutterFlowTheme.of(
                                                        context)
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
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .lensInk,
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
                                            if (addressItem.mobile != '')
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    (FFMainAxisAlignment.start)
                                                        .flutterValue,
                                                crossAxisAlignment:
                                                    (FFCrossAxisAlignment
                                                            .center)
                                                        .flutterValue,
                                                textBaseline:
                                                    TextBaseline.alphabetic,
                                                children: [
                                                  Icon(
                                                    Icons.phone_outlined,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .lensMuted,
                                                    size: 16.0,
                                                  ),
                                                  Text(
                                                    '${addressItem.phoneCountryCode} ${addressItem.mobile}',
                                                    style: FlutterFlowTheme.of(
                                                            context)
                                                        .bodyMedium
                                                        .override(
                                                          font:
                                                              GoogleFonts.inter(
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
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .lensMuted,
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
                                                ].divide(SizedBox(width: 8.0)),
                                              ),
                                            Row(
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
                                                Icon(
                                                  Icons.location_on_outlined,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensBlue,
                                                  size: 17.0,
                                                ),
                                                Expanded(
                                                  child: Column(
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
                                                    textBaseline:
                                                        TextBaseline.alphabetic,
                                                    children: [
                                                      if (addressItem.house !=
                                                          '')
                                                        Text(
                                                          addressItem.house,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensInk,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      if (addressItem.street !=
                                                          '')
                                                        Text(
                                                          addressItem.street,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensInk,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      if (addressItem
                                                              .landmark !=
                                                          '')
                                                        Text(
                                                          addressItem.landmark,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodySmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensMuted,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      if ((addressItem.city !=
                                                              '') ||
                                                          (addressItem.state !=
                                                              '') ||
                                                          (addressItem
                                                                  .pinCode !=
                                                              ''))
                                                        Text(
                                                          '${addressItem.city}${addressItem.state != '' ? ', ${addressItem.state}' : ''}${addressItem.pinCode != '' ? ' ${addressItem.pinCode}' : ''}',
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensInk,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      if (addressItem.country !=
                                                          '')
                                                        Text(
                                                          addressItem.country,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .bodySmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensMuted,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodySmall
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                    ].divide(
                                                        SizedBox(height: 4.0)),
                                                  ),
                                                ),
                                              ].divide(SizedBox(width: 8.0)),
                                            ),
                                          ].divide(SizedBox(height: 10.0)),
                                        ),
                                      ].divide(SizedBox(height: 14.0)),
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                    if ((FFAppState().addresses.length == 0) &&
                        !_model.loadingShippingAddress!)
                      Padding(
                        padding: EdgeInsets.all(28.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.center).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Color(0xFFEAF0FF),
                                borderRadius: BorderRadius.circular(999.0),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(20.0),
                                child: Icon(
                                  Icons.location_on_outlined,
                                  color: FlutterFlowTheme.of(context).lensBlue,
                                  size: 42.0,
                                ),
                              ),
                            ),
                            Text(
                              'No Saved Addresses Yet',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .headlineSmall
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .headlineSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineSmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).lensInk,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .fontStyle,
                                  ),
                            ),
                            Text(
                              'Add your delivery address for faster checkout.',
                              textAlign: TextAlign.center,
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
                          ].divide(SizedBox(height: 14.0)),
                        ),
                      ),
                  ],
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
                    onPressed: _model.loadingShippingAddress!
                        ? null
                        : () async {
                            logFirebaseEvent(
                                'SAVED_ADDRESS_PAGE_Button_ON_TAP');
                            if (FFAppState().addresses.length > 0) {
                              logFirebaseEvent('Button_navigate_to');

                              context.pushNamed(
                                AddNewAddressNewWidget.routeName,
                                queryParameters: {
                                  'address': serializeParam(
                                    FFAppState().addresses.firstOrNull,
                                    ParamType.DataStruct,
                                  ),
                                  'addressId': serializeParam(
                                    FFAppState().addresses.firstOrNull?.id,
                                    ParamType.String,
                                  ),
                                  'returnToCheckout': serializeParam(
                                    valueOrDefault<bool>(
                                      widget!.returnToCheckout,
                                      false,
                                    ),
                                    ParamType.bool,
                                  ),
                                }.withoutNulls,
                              );
                            } else {
                              logFirebaseEvent('Button_navigate_to');

                              context.pushNamed(
                                AddNewAddressNewWidget.routeName,
                                queryParameters: {
                                  'returnToCheckout': serializeParam(
                                    valueOrDefault<bool>(
                                      widget!.returnToCheckout,
                                      false,
                                    ),
                                    ParamType.bool,
                                  ),
                                }.withoutNulls,
                              );
                            }
                          },
                    text: _model.loadingShippingAddress!
                        ? 'Loading address...'
                        : '+ Add New Address',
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
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                                color: Colors.white,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontStyle,
                              ),
                      borderRadius: BorderRadius.circular(16.0),
                    ),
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
