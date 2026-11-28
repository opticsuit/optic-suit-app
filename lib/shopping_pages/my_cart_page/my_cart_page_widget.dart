import '/backend/api_requests/api_calls.dart';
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
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'my_cart_page_model.dart';
export 'my_cart_page_model.dart';

/// DSL page MyCartPage
class MyCartPageWidget extends StatefulWidget {
  const MyCartPageWidget({super.key});

  static String routeName = 'MyCartPage';
  static String routePath = 'my-cart';

  @override
  State<MyCartPageWidget> createState() => _MyCartPageWidgetState();
}

class _MyCartPageWidgetState extends State<MyCartPageWidget> {
  late MyCartPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MyCartPageModel());
    _model.setOnUpdate(onUpdate: () => safeSetState(() {}));

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'MyCartPage'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('MY_CART_MyCartPage_ON_INIT_STATE');
      logFirebaseEvent('MyCartPage_update_page_state');
      _model.loadingCart = true;
      safeSetState(() {});
      logFirebaseEvent('MyCartPage_update_page_state');
      _model.cartFailed = false;
      safeSetState(() {});
      logFirebaseEvent('MyCartPage_custom_action');
      await actions.initializeCartToken(
        context,
      );
      logFirebaseEvent('MyCartPage_backend_call');
      _model.getCartDslRes0 = await GetCartCall.call(
        cartToken: FFAppState().cartToken,
      );

      if ((_model.getCartDslRes0?.succeeded ?? true)) {
        if ((_model.getCartDslRes0?.getHeader('Cart-Token') ?? '') != '') {
          logFirebaseEvent('MyCartPage_update_page_state');
          _model.latestCartToken =
              (_model.getCartDslRes0?.getHeader('Cart-Token') ?? '');
          safeSetState(() {});
          logFirebaseEvent('MyCartPage_update_app_state');
          FFAppState().cartToken = _model.latestCartToken!;
          safeSetState(() {});
          logFirebaseEvent('MyCartPage_custom_action');
          await actions.saveWooCartToken(
            context,
            _model.latestCartToken,
          );
        }
        logFirebaseEvent('MyCartPage_update_page_state');
        _model.cartItems = GetCartCall.items(
          (_model.getCartDslRes0?.jsonBody ?? ''),
        )!
            .toList()
            .cast<dynamic>();
        safeSetState(() {});
        logFirebaseEvent('MyCartPage_update_page_state');
        _model.cartItemCount = functions.cartItemQuantitySum(GetCartCall.items(
          (_model.getCartDslRes0?.jsonBody ?? ''),
        )?.toList());
        safeSetState(() {});
        logFirebaseEvent('MyCartPage_update_app_state');
        FFAppState().cartBadgeCount = _model.cartItemCount!;
        safeSetState(() {});
        logFirebaseEvent('MyCartPage_update_page_state');
        _model.cartSubtotal = functions.wooCartMajorItemsIncludingTax(
            (_model.getCartDslRes0?.jsonBody ?? ''));
        safeSetState(() {});
        logFirebaseEvent('MyCartPage_update_page_state');
        _model.cartDelivery = functions.wooCartMajorAmount(
            (_model.getCartDslRes0?.jsonBody ?? ''), 'total_shipping');
        safeSetState(() {});
        logFirebaseEvent('MyCartPage_update_page_state');
        _model.cartDiscount = functions.wooCartMajorAmount(
            (_model.getCartDslRes0?.jsonBody ?? ''), 'total_discount');
        safeSetState(() {});
        logFirebaseEvent('MyCartPage_update_page_state');
        _model.cartTotal = functions
            .wooCartSummaryTotal((_model.getCartDslRes0?.jsonBody ?? ''));
        safeSetState(() {});
        logFirebaseEvent('MyCartPage_update_page_state');
        _model.cartTax = functions
            .wooCartSummaryTax((_model.getCartDslRes0?.jsonBody ?? ''));
        safeSetState(() {});
        logFirebaseEvent('MyCartPage_update_page_state');
        _model.cartCurrencySymbol = '₹';
        safeSetState(() {});
        logFirebaseEvent('MyCartPage_update_page_state');
        _model.loadingCart = false;
        safeSetState(() {});
      } else {
        logFirebaseEvent('MyCartPage_update_page_state');
        _model.loadingCart = false;
        safeSetState(() {});
        logFirebaseEvent('MyCartPage_update_page_state');
        _model.cartFailed = true;
        safeSetState(() {});
      }
    });

    _model.couponCodeInputTextController ??= TextEditingController();
    _model.couponCodeInputFocusNode ??= FocusNode();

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
        backgroundColor: FlutterFlowTheme.of(context).lensCanvas,
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            buttonSize: 48.0,
            icon: Icon(
              Icons.chevron_left,
              color: FlutterFlowTheme.of(context).lensInk,
              size: 22.0,
            ),
            onPressed: () async {
              logFirebaseEvent('MY_CART_PAGE_PAGE_IconButton_ON_TAP');
              logFirebaseEvent('IconButton_navigate_back');
              context.pop();
            },
          ),
          title: Text(
            'My Cart',
            style: FlutterFlowTheme.of(context).headlineSmall.override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).headlineSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).lensInk,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).headlineSmall.fontWeight,
                  fontStyle:
                      FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: true,
          toolbarHeight: 60.0,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
            crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                flex: 1,
                child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment:
                          (FFMainAxisAlignment.start).flutterValue,
                      crossAxisAlignment:
                          (FFCrossAxisAlignment.stretch).flutterValue,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 12.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment:
                                (FFMainAxisAlignment.spaceBetween).flutterValue,
                            crossAxisAlignment:
                                (FFCrossAxisAlignment.center).flutterValue,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                'YOUR SELECTION',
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
                                      color: FlutterFlowTheme.of(context)
                                          .lensMuted,
                                      letterSpacing: 1.2,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontStyle,
                                    ),
                              ),
                              Text(
                                '${_model.cartItemCount?.toString()} items',
                                style: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .lensMuted,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        if (valueOrDefault<bool>(
                          _model.loadingCart,
                          false,
                        ))
                          CircularPercentIndicator(
                            percent: 0.4,
                            radius: 16.0,
                            lineWidth: 3.0,
                            animation: false,
                            animateFromLastPercent: true,
                            progressColor:
                                FlutterFlowTheme.of(context).lensBlue,
                          ),
                        if (valueOrDefault<bool>(
                          _model.updatingCart,
                          false,
                        ))
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 8.0, 0.0, 8.0),
                            child: Text(
                              'Updating cart...',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
                                    color:
                                        FlutterFlowTheme.of(context).lensMuted,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        if (valueOrDefault<bool>(
                          _model.cartUpdateError != '',
                          false,
                        ))
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 8.0, 0.0, 8.0),
                            child: Text(
                              _model.cartUpdateError!,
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
                                    color: FlutterFlowTheme.of(context).lensInk,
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
                        if (valueOrDefault<bool>(
                          _model.cartFailed,
                          false,
                        ))
                          Padding(
                            padding: EdgeInsets.all(20.0),
                            child: Text(
                              'We could not load your cart. Please try again.',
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
                          ),
                        if (valueOrDefault<bool>(
                          (_model.cartItemCount == 0) &&
                              (_model.cartFailed == false) &&
                              (_model.loadingCart == false),
                          false,
                        ))
                          Padding(
                            padding: EdgeInsets.all(24.0),
                            child: Text(
                              'Your cart is empty',
                              textAlign: TextAlign.center,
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
                          ),
                        if ((_model.loadingCart == false) &&
                            (_model.cartFailed == false) &&
                            (_model.cartItemCount! > 0))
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
                                  final cartItemItem = cartItem[cartItemIndex];
                                  return Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(18.0),
                                      border: Border.all(
                                        color: FlutterFlowTheme.of(context)
                                            .lensBorder,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(14.0),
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
                                                BorderRadius.circular(14.0),
                                            child: Container(
                                              width: 104.0,
                                              height: 116.0,
                                              decoration: BoxDecoration(
                                                color: Color(0xFFF1F4F8),
                                                borderRadius:
                                                    BorderRadius.circular(14.0),
                                              ),
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(14.0),
                                                child: CachedNetworkImage(
                                                  fadeInDuration: Duration(
                                                      milliseconds: 500),
                                                  fadeOutDuration: Duration(
                                                      milliseconds: 500),
                                                  imageUrl: getJsonField(
                                                    cartItemItem,
                                                    r'''$.images[0].src''',
                                                  ).toString(),
                                                  width: 104.0,
                                                  height: 116.0,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 1,
                                            child: Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      14.0, 0.0, 0.0, 0.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    (FFMainAxisAlignment
                                                            .spaceBetween)
                                                        .flutterValue,
                                                crossAxisAlignment:
                                                    (FFCrossAxisAlignment
                                                            .stretch)
                                                        .flutterValue,
                                                textBaseline:
                                                    TextBaseline.alphabetic,
                                                children: [
                                                  Row(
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
                                                              TextBaseline
                                                                  .alphabetic,
                                                          children: [
                                                            Text(
                                                              'OPTIC SUIT',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .labelSmall
                                                                  .override(
                                                                    font: GoogleFonts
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
                                                                        .lensMuted,
                                                                    letterSpacing:
                                                                        1.1,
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
                                                            Text(
                                                              functions.decodeHtml(
                                                                  getJsonField(
                                                                cartItemItem,
                                                                r'''$.name''',
                                                              ).toString()),
                                                              maxLines: 2,
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .titleMedium
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleMedium
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .titleMedium
                                                                          .fontStyle,
                                                                    ),
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .lensInk,
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                            if ((FFAppState()
                                                                        .selectedPrescriptionMethod !=
                                                                    '') &&
                                                                (functions.toInt(
                                                                        getJsonField(
                                                                      cartItemItem,
                                                                      r'''$.id''',
                                                                    )) ==
                                                                    FFAppState()
                                                                        .selectedLensProductId))
                                                              Column(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    (FFMainAxisAlignment
                                                                            .start)
                                                                        .flutterValue,
                                                                crossAxisAlignment:
                                                                    (FFCrossAxisAlignment
                                                                            .start)
                                                                        .flutterValue,
                                                                textBaseline:
                                                                    TextBaseline
                                                                        .alphabetic,
                                                                children: [
                                                                  Text(
                                                                    'Lens: ${FFAppState().selectedLensType} - ${FFAppState().selectedLensPackage}',
                                                                    style: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .override(
                                                                          font:
                                                                              GoogleFonts.inter(
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                          ),
                                                                          color:
                                                                              FlutterFlowTheme.of(context).lensMuted,
                                                                          letterSpacing:
                                                                              0.0,
                                                                          fontWeight: FlutterFlowTheme.of(context)
                                                                              .labelSmall
                                                                              .fontWeight,
                                                                          fontStyle: FlutterFlowTheme.of(context)
                                                                              .labelSmall
                                                                              .fontStyle,
                                                                        ),
                                                                  ),
                                                                  if (FFAppState()
                                                                          .selectedPrescriptionMethod ==
                                                                      'Enter Power')
                                                                    Text(
                                                                      'Prescription: Power entered',
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).lensMuted,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontStyle,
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
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).lensMuted,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontStyle,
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
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).lensMuted,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontStyle,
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
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).lensMuted,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontStyle,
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
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).lensMuted,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontStyle,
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
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).lensMuted,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontStyle,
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
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).lensMuted,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontStyle,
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
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).lensMuted,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontStyle,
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
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).lensMuted,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontStyle,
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
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).lensMuted,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontStyle,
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
                                                                          (FFMainAxisAlignment.start)
                                                                              .flutterValue,
                                                                      crossAxisAlignment:
                                                                          (FFCrossAxisAlignment.center)
                                                                              .flutterValue,
                                                                      textBaseline:
                                                                          TextBaseline
                                                                              .alphabetic,
                                                                      children:
                                                                          [
                                                                        Icon(
                                                                          Icons
                                                                              .check_circle,
                                                                          color:
                                                                              FlutterFlowTheme.of(context).lensBlue,
                                                                          size:
                                                                              16.0,
                                                                        ),
                                                                        Text(
                                                                          'Prescription: Uploaded',
                                                                          style: FlutterFlowTheme.of(context)
                                                                              .labelSmall
                                                                              .override(
                                                                                font: GoogleFonts.inter(
                                                                                  fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                                  fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                                ),
                                                                                color: FlutterFlowTheme.of(context).lensMuted,
                                                                                letterSpacing: 0.0,
                                                                                fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                                fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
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
                                                                      style: FlutterFlowTheme.of(
                                                                              context)
                                                                          .labelSmall
                                                                          .override(
                                                                            font:
                                                                                GoogleFonts.inter(
                                                                              fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                              fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                            ),
                                                                            color:
                                                                                FlutterFlowTheme.of(context).lensMuted,
                                                                            letterSpacing:
                                                                                0.0,
                                                                            fontWeight:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontWeight,
                                                                            fontStyle:
                                                                                FlutterFlowTheme.of(context).labelSmall.fontStyle,
                                                                          ),
                                                                    ),
                                                                ].divide(SizedBox(
                                                                    height:
                                                                        3.0)),
                                                              ),
                                                          ].divide(SizedBox(
                                                              height: 5.0)),
                                                        ),
                                                      ),
                                                      FlutterFlowIconButton(
                                                        buttonSize: 40.0,
                                                        icon: Icon(
                                                          Icons
                                                              .delete_outline_rounded,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .lensMuted,
                                                          size: 20.0,
                                                        ),
                                                        onPressed: () async {
                                                          logFirebaseEvent(
                                                              'MY_CART_PAGE_PAGE_IconButton_ON_TAP');
                                                          logFirebaseEvent(
                                                              'IconButton_update_page_state');
                                                          _model.updatingCart =
                                                              true;
                                                          safeSetState(() {});
                                                          logFirebaseEvent(
                                                              'IconButton_update_page_state');
                                                          _model.cartUpdateError =
                                                              '';
                                                          safeSetState(() {});
                                                          logFirebaseEvent(
                                                              'IconButton_custom_action');
                                                          _model.removedCartItem =
                                                              await actions
                                                                  .wooRemoveCartItem(
                                                            context,
                                                            getJsonField(
                                                              cartItemItem,
                                                              r'''$.key''',
                                                            ).toString(),
                                                            FFAppState()
                                                                .cartToken,
                                                          );
                                                          if (_model
                                                              .removedCartItem!) {
                                                            logFirebaseEvent(
                                                                'IconButton_update_page_state');
                                                            _model.loadingCart =
                                                                true;
                                                            safeSetState(() {});
                                                            logFirebaseEvent(
                                                                'IconButton_backend_call');
                                                            _model.getCartDslRes2 =
                                                                await GetCartCall
                                                                    .call(
                                                              cartToken:
                                                                  FFAppState()
                                                                      .cartToken,
                                                            );

                                                            if ((_model
                                                                    .getCartDslRes2
                                                                    ?.succeeded ??
                                                                true)) {
                                                              logFirebaseEvent(
                                                                  'IconButton_update_page_state');
                                                              _model.cartItems =
                                                                  GetCartCall
                                                                          .items(
                                                                (_model.getCartDslRes2
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              )!
                                                                      .toList()
                                                                      .cast<
                                                                          dynamic>();
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'IconButton_update_page_state');
                                                              _model.cartItemCount =
                                                                  functions.cartItemQuantitySum(
                                                                      GetCartCall
                                                                          .items(
                                                                (_model.getCartDslRes2
                                                                        ?.jsonBody ??
                                                                    ''),
                                                              )?.toList());
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'IconButton_update_app_state');
                                                              FFAppState()
                                                                      .cartBadgeCount =
                                                                  _model
                                                                      .cartItemCount!;
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'IconButton_update_page_state');
                                                              _model.cartSubtotal =
                                                                  functions.wooCartMajorItemsIncludingTax((_model
                                                                          .getCartDslRes2
                                                                          ?.jsonBody ??
                                                                      ''));
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'IconButton_update_page_state');
                                                              _model.cartDelivery =
                                                                  functions.wooCartMajorAmount(
                                                                      (_model.getCartDslRes2
                                                                              ?.jsonBody ??
                                                                          ''),
                                                                      'total_shipping');
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'IconButton_update_page_state');
                                                              _model.cartDiscount =
                                                                  functions.wooCartMajorAmount(
                                                                      (_model.getCartDslRes2
                                                                              ?.jsonBody ??
                                                                          ''),
                                                                      'total_discount');
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'IconButton_update_page_state');
                                                              _model.cartTotal =
                                                                  functions.wooCartSummaryTotal((_model
                                                                          .getCartDslRes2
                                                                          ?.jsonBody ??
                                                                      ''));
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'IconButton_update_page_state');
                                                              _model.cartTax = functions
                                                                  .wooCartSummaryTax((_model
                                                                          .getCartDslRes2
                                                                          ?.jsonBody ??
                                                                      ''));
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'IconButton_update_page_state');
                                                              _model.loadingCart =
                                                                  false;
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'IconButton_update_page_state');
                                                              _model.updatingCart =
                                                                  false;
                                                              safeSetState(
                                                                  () {});
                                                            } else {
                                                              logFirebaseEvent(
                                                                  'IconButton_update_page_state');
                                                              _model.loadingCart =
                                                                  false;
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'IconButton_update_page_state');
                                                              _model.updatingCart =
                                                                  false;
                                                              safeSetState(
                                                                  () {});
                                                              logFirebaseEvent(
                                                                  'IconButton_update_page_state');
                                                              _model.cartFailed =
                                                                  true;
                                                              safeSetState(
                                                                  () {});
                                                            }
                                                          } else {
                                                            logFirebaseEvent(
                                                                'IconButton_update_page_state');
                                                            _model.updatingCart =
                                                                false;
                                                            safeSetState(() {});
                                                            logFirebaseEvent(
                                                                'IconButton_update_page_state');
                                                            _model.cartUpdateError =
                                                                'Could not remove item. Please try again.';
                                                            safeSetState(() {});
                                                          }

                                                          safeSetState(() {});
                                                        },
                                                      ),
                                                    ],
                                                  ),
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
                                                    textBaseline:
                                                        TextBaseline.alphabetic,
                                                    children: [
                                                      Text(
                                                        functions
                                                            .cartLineUnitPrice(
                                                                cartItemItem),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .lensBlue,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                      Text(
                                                        'Item Total: ${functions.wooCartTaxInclusiveLineTotal(getJsonField(
                                                              cartItemItem,
                                                              r'''$.totals.line_total''',
                                                            ).toString(), getJsonField(
                                                              cartItemItem,
                                                              r'''$.totals.line_total_tax''',
                                                            ).toString(), _model.cartCurrencySymbol)}',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelLarge
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelLarge
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelLarge
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .lensMuted,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelLarge
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                      Row(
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
                                                            TextBaseline
                                                                .alphabetic,
                                                        children: [
                                                          Container(
                                                            width: 32.0,
                                                            height: 32.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .lensCanvas,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            child:
                                                                FlutterFlowIconButton(
                                                              buttonSize: 32.0,
                                                              icon: Icon(
                                                                Icons
                                                                    .remove_rounded,
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensInk,
                                                                size: 16.0,
                                                              ),
                                                              onPressed:
                                                                  () async {
                                                                logFirebaseEvent(
                                                                    'MY_CART_PAGE_PAGE_IconButton_ON_TAP');
                                                                logFirebaseEvent(
                                                                    'IconButton_action_block');
                                                                await _model
                                                                    .updateCartQuantity(
                                                                  context,
                                                                  itemKey:
                                                                      getJsonField(
                                                                    cartItemItem,
                                                                    r'''$.key''',
                                                                  ).toString(),
                                                                  currentQuantity:
                                                                      getJsonField(
                                                                    cartItemItem,
                                                                    r'''$.quantity''',
                                                                  ),
                                                                  delta: -1,
                                                                );
                                                              },
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional
                                                                    .fromSTEB(
                                                                        12.0,
                                                                        0.0,
                                                                        12.0,
                                                                        0.0),
                                                            child: Text(
                                                              '${getJsonField(
                                                                cartItemItem,
                                                                r'''$.quantity''',
                                                              ).toString()}',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyMedium
                                                                  .override(
                                                                    font: GoogleFonts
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
                                                          ),
                                                          Container(
                                                            width: 32.0,
                                                            height: 32.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .lensBlue,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8.0),
                                                            ),
                                                            child:
                                                                FlutterFlowIconButton(
                                                              buttonSize: 32.0,
                                                              icon: Icon(
                                                                Icons
                                                                    .add_rounded,
                                                                color: Colors
                                                                    .white,
                                                                size: 16.0,
                                                              ),
                                                              onPressed:
                                                                  () async {
                                                                logFirebaseEvent(
                                                                    'MY_CART_PAGE_PAGE_IconButton_ON_TAP');
                                                                logFirebaseEvent(
                                                                    'IconButton_action_block');
                                                                await _model
                                                                    .updateCartQuantity(
                                                                  context,
                                                                  itemKey:
                                                                      getJsonField(
                                                                    cartItemItem,
                                                                    r'''$.key''',
                                                                  ).toString(),
                                                                  currentQuantity:
                                                                      getJsonField(
                                                                    cartItemItem,
                                                                    r'''$.quantity''',
                                                                  ),
                                                                  delta: 1,
                                                                );
                                                              },
                                                            ),
                                                          ),
                                                        ].divide(SizedBox(
                                                            width: 2.0)),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 8.0)),
                                                  ),
                                                ].divide(
                                                    SizedBox(height: 12.0)),
                                              ),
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
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 16.0, 0.0, 0.0),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).lensBorder,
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
                                    (FFCrossAxisAlignment.center).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      controller:
                                          _model.couponCodeInputTextController,
                                      focusNode:
                                          _model.couponCodeInputFocusNode,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText: 'Enter coupon code',
                                        hintText: 'e.g. VISION10',
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelLarge
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelLarge
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .lensMuted,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLarge
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLarge
                                                      .fontStyle,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .lensBorder,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                        ),
                                        filled: true,
                                        fillColor: Colors.white,
                                        contentPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                12.0, 12.0, 12.0, 12.0),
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
                                      validator: _model
                                          .couponCodeInputTextControllerValidator
                                          .asValidator(context),
                                    ),
                                  ),
                                  FFButtonWidget(
                                    onPressed: () {
                                      print('Button pressed ...');
                                    },
                                    text: 'Apply',
                                    options: FFButtonOptions(
                                      width: 88.0,
                                      height: 48.0,
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 0.0),
                                      iconPadding:
                                          EdgeInsetsDirectional.fromSTEB(
                                              0.0, 0.0, 0.0, 0.0),
                                      color:
                                          FlutterFlowTheme.of(context).lensInk,
                                      textStyle: TextStyle(
                                        color: Colors.white,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                  ),
                                ].divide(SizedBox(width: 10.0)),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 16.0, 0.0, 0.0),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).lensBorder,
                                width: 1.0,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(18.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    (FFMainAxisAlignment.start).flutterValue,
                                crossAxisAlignment:
                                    (FFCrossAxisAlignment.stretch).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 4.0),
                                    child: Text(
                                      'Order Summary',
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
                                                .lensInk,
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
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        (FFMainAxisAlignment.spaceBetween)
                                            .flutterValue,
                                    crossAxisAlignment:
                                        (FFCrossAxisAlignment.center)
                                            .flutterValue,
                                    textBaseline: TextBaseline.alphabetic,
                                    children: [
                                      Text(
                                        'Subtotal (incl. GST)',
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .lensMuted,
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
                                      ),
                                      Text(
                                        functions.formatCheckoutMajorPrice(
                                            _model.cartSubtotal,
                                            _model.cartCurrencySymbol),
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .lensInk,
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
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        (FFMainAxisAlignment.spaceBetween)
                                            .flutterValue,
                                    crossAxisAlignment:
                                        (FFCrossAxisAlignment.center)
                                            .flutterValue,
                                    textBaseline: TextBaseline.alphabetic,
                                    children: [
                                      Text(
                                        'Delivery Charge',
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .lensMuted,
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
                                      ),
                                      Text(
                                        functions.formatCheckoutMajorPrice(
                                            _model.cartDelivery,
                                            _model.cartCurrencySymbol),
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .lensInk,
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
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        (FFMainAxisAlignment.spaceBetween)
                                            .flutterValue,
                                    crossAxisAlignment:
                                        (FFCrossAxisAlignment.center)
                                            .flutterValue,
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .lensMuted,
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
                                      ),
                                      Text(
                                        functions.formatCheckoutMajorPrice(
                                            _model.cartDiscount,
                                            _model.cartCurrencySymbol),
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .lensMuted,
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
                                      ),
                                    ],
                                  ),
                                  Divider(
                                    height: 12.0,
                                    thickness: 1.0,
                                    color:
                                        FlutterFlowTheme.of(context).lensBorder,
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        (FFMainAxisAlignment.spaceBetween)
                                            .flutterValue,
                                    crossAxisAlignment:
                                        (FFCrossAxisAlignment.center)
                                            .flutterValue,
                                    textBaseline: TextBaseline.alphabetic,
                                    children: [
                                      Text(
                                        'Total Amount',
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .lensInk,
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
                                      Text(
                                        functions.formatCheckoutMajorPrice(
                                            _model.cartTotal,
                                            _model.cartCurrencySymbol),
                                        style: FlutterFlowTheme.of(context)
                                            .headlineSmall
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineSmall
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .lensBlue,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineSmall
                                                      .fontStyle,
                                            ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    'Includes GST ${functions.formatRupeeMajor(_model.cartTax, _model.cartCurrencySymbol)}',
                                    style: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .lensMuted,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                  ),
                                ].divide(SizedBox(height: 14.0)),
                              ),
                            ),
                          ),
                        ),
                      ].divide(SizedBox(height: 0.0)),
                    ),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                ),
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 14.0, 20.0, 18.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.stretch).flutterValue,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      FFButtonWidget(
                        onPressed: () async {
                          logFirebaseEvent('MY_CART_PAGE_PAGE_Button_ON_TAP');
                          var _shouldSetState = false;
                          if (_model.checkingCheckoutAddress!) {
                            if (_shouldSetState) safeSetState(() {});
                            return;
                          }
                          logFirebaseEvent('Button_update_page_state');
                          _model.checkingCheckoutAddress = true;
                          safeSetState(() {});
                          logFirebaseEvent('Button_custom_action');
                          _model.cartCheckoutJwt = await actions.getWooJwt(
                            context,
                          );
                          _shouldSetState = true;
                          if ((_model.cartCheckoutJwt == null ||
                                  _model.cartCheckoutJwt == '') ||
                              (_model.cartCheckoutJwt == '')) {
                            logFirebaseEvent('Button_update_page_state');
                            _model.checkingCheckoutAddress = false;
                            safeSetState(() {});
                            logFirebaseEvent('Button_show_snack_bar');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Sign in to check your delivery address.',
                                  style: TextStyle(),
                                ),
                                duration: Duration(milliseconds: 4000),
                              ),
                            );
                            if (_shouldSetState) safeSetState(() {});
                            return;
                          }
                          logFirebaseEvent('Button_backend_call');
                          _model.cartCheckoutAddress =
                              await GetShippingAddressCall.call(
                            token: _model.cartCheckoutJwt,
                          );

                          _shouldSetState = true;
                          if ((_model.cartCheckoutAddress?.succeeded ?? true)) {
                            if (((int a0,
                                    int a1,
                                    bool a2,
                                    String a3,
                                    String a4,
                                    String a5,
                                    String a6,
                                    String a7,
                                    String a8,
                                    String a9) {
                              return (a0 ?? 0) >= 200 &&
                                  (a1 ?? 0) < 300 &&
                                  a2 == true &&
                                  (a3 ?? '').trim() != '' &&
                                  (a4 ?? '').trim() != '' &&
                                  (a5 ?? '').trim() != '' &&
                                  (a6 ?? '').trim() != '' &&
                                  (a7 ?? '').trim() != '' &&
                                  (a8 ?? '').trim() != '' &&
                                  (a9 ?? '').trim() != '';
                            }(
                                (_model.cartCheckoutAddress?.statusCode ?? 200),
                                (_model.cartCheckoutAddress?.statusCode ?? 200),
                                GetShippingAddressCall.success(
                                  (_model.cartCheckoutAddress?.jsonBody ?? ''),
                                )!,
                                GetShippingAddressCall.fullName(
                                  (_model.cartCheckoutAddress?.jsonBody ?? ''),
                                )!,
                                GetShippingAddressCall.phone(
                                  (_model.cartCheckoutAddress?.jsonBody ?? ''),
                                )!,
                                GetShippingAddressCall.address1(
                                  (_model.cartCheckoutAddress?.jsonBody ?? ''),
                                )!,
                                GetShippingAddressCall.city(
                                  (_model.cartCheckoutAddress?.jsonBody ?? ''),
                                )!,
                                GetShippingAddressCall.state(
                                  (_model.cartCheckoutAddress?.jsonBody ?? ''),
                                )!,
                                GetShippingAddressCall.postcode(
                                  (_model.cartCheckoutAddress?.jsonBody ?? ''),
                                )!,
                                GetShippingAddressCall.country(
                                  (_model.cartCheckoutAddress?.jsonBody ?? ''),
                                )!))!) {
                              logFirebaseEvent('Button_update_page_state');
                              _model.checkingCheckoutAddress = false;
                              safeSetState(() {});
                              logFirebaseEvent('Button_navigate_to');

                              context.pushNamed(ChekoutWidget.routeName);
                            } else {
                              logFirebaseEvent('Button_update_page_state');
                              _model.checkingCheckoutAddress = false;
                              safeSetState(() {});
                              logFirebaseEvent('Button_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Please add your delivery address before proceeding to checkout.',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              logFirebaseEvent('Button_navigate_to');

                              context.pushNamed(
                                AddNewAddressNewWidget.routeName,
                                queryParameters: {
                                  'returnToCheckout': serializeParam(
                                    true,
                                    ParamType.bool,
                                  ),
                                }.withoutNulls,
                              );
                            }
                          } else {
                            logFirebaseEvent('Button_update_page_state');
                            _model.checkingCheckoutAddress = false;
                            safeSetState(() {});
                            logFirebaseEvent('Button_show_snack_bar');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Unable to check your saved delivery address. Please try again.',
                                  style: TextStyle(),
                                ),
                                duration: Duration(milliseconds: 4000),
                              ),
                            );
                          }

                          if (_shouldSetState) safeSetState(() {});
                        },
                        text: _model.checkingCheckoutAddress!
                            ? 'Checking delivery address...'
                            : 'Proceed to Checkout',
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
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 14.0, 0.0, 0.0),
                        child: InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent('MY_CART_PAGE_PAGE_Text_ON_TAP');
                            logFirebaseEvent('Text_navigate_to');

                            context.pushNamed(ShopWidget.routeName);
                          },
                          child: Text(
                            'Continue Shopping',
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
                                  color: FlutterFlowTheme.of(context).lensBlue,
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
                      ),
                    ].divide(SizedBox(height: 0.0)),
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
