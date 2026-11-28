import '/backend/api_requests/api_calls.dart';
import '/components/order_empty_state/order_empty_state_widget.dart';
import '/components/status_badge_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/backend/schema/structs/index.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'my_orders_new_model.dart';
export 'my_orders_new_model.dart';

/// DSL page MyOrdersNew
class MyOrdersNewWidget extends StatefulWidget {
  const MyOrdersNewWidget({super.key});

  static String routeName = 'MyOrdersNew';
  static String routePath = 'my-orders-new';

  @override
  State<MyOrdersNewWidget> createState() => _MyOrdersNewWidgetState();
}

class _MyOrdersNewWidgetState extends State<MyOrdersNewWidget> {
  late MyOrdersNewModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MyOrdersNewModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'MyOrdersNew'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('MY_ORDERS_NEW_MyOrdersNew_ON_INIT_STATE');
      logFirebaseEvent('MyOrdersNew_custom_action');
      _model.ordersJwt = await actions.getWooJwt(
        context,
      );
      if ((_model.ordersJwt == null || _model.ordersJwt == '') ||
          (_model.ordersJwt == '')) {
        logFirebaseEvent('MyOrdersNew_update_page_state');
        _model.isLoading = false;
        safeSetState(() {});
        logFirebaseEvent('MyOrdersNew_navigate_to');
        if (Navigator.of(context).canPop()) {
          context.pop();
        }
        context.pushNamed(SignInWidget.routeName);

        return;
      }
      logFirebaseEvent('MyOrdersNew_backend_call');
      _model.ordersResponse = await GetOrdersCall.call(
        token: _model.ordersJwt,
      );

      if ((_model.ordersResponse?.succeeded ?? true)) {
        if ((_model.ordersResponse?.succeeded ?? true)) {
          logFirebaseEvent('MyOrdersNew_update_page_state');
          _model.orders = GetOrdersCall.orders(
            (_model.ordersResponse?.jsonBody ?? ''),
          )!
              .toList()
              .cast<dynamic>();
          safeSetState(() {});
          logFirebaseEvent('MyOrdersNew_update_page_state');
          _model.isLoading = false;
          safeSetState(() {});
          logFirebaseEvent('MyOrdersNew_update_page_state');
          _model.errorMessage = '';
          safeSetState(() {});
        } else {
          logFirebaseEvent('MyOrdersNew_update_page_state');
          _model.isLoading = false;
          safeSetState(() {});
          logFirebaseEvent('MyOrdersNew_update_page_state');
          _model.errorMessage =
              'Could not load orders (HTTP ${(_model.ordersResponse?.statusCode ?? 200).toString()}): ${(_model.ordersResponse?.bodyText ?? '')}';
          safeSetState(() {});
        }
      } else {
        logFirebaseEvent('MyOrdersNew_update_page_state');
        _model.isLoading = false;
        safeSetState(() {});
        logFirebaseEvent('MyOrdersNew_update_page_state');
        _model.errorMessage =
            'Could not load orders (HTTP ${(_model.ordersResponse?.statusCode ?? 200).toString()}): ${(_model.ordersResponse?.exceptionMessage ?? '')}';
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
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
            crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Container(
                height: 64.0,
                decoration: BoxDecoration(
                  color: Colors.white,
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.center).flutterValue,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      FlutterFlowIconButton(
                        buttonSize: 40.0,
                        icon: Icon(
                          Icons.chevron_left,
                          color: FlutterFlowTheme.of(context).lensBlue,
                          size: 24.0,
                        ),
                        onPressed: () async {
                          logFirebaseEvent(
                              'MY_ORDERS_NEW_PAGE_IconButton_ON_TAP');
                          logFirebaseEvent('IconButton_navigate_back');
                          context.safePop();
                        },
                      ),
                      Text(
                        'My Orders',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                    ].divide(SizedBox(width: 16.0)),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 12.0, 16.0, 12.0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  controller: _model.ordersStatusFiltersScrollController,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.center).flutterValue,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          logFirebaseEvent(
                              'MY_ORDERS_NEW_PAGE_Container_ON_TAP');
                          logFirebaseEvent('Container_update_page_state');
                          _model.statusFilter = 'all';
                          safeSetState(() {});
                          logFirebaseEvent('Container_scroll_to');
                          await _model.ordersStatusFiltersScrollController
                              ?.animateTo(
                            0,
                            duration: Duration(milliseconds: 300),
                            curve: Curves.ease,
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: _model.statusFilter == 'all'
                                ? FlutterFlowTheme.of(context).lensBlue
                                : Color(0xFFEEF0F3),
                            borderRadius: BorderRadius.circular(18.0),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 8.0, 16.0, 8.0),
                            child: Text(
                              'All',
                              style: TextStyle(
                                color: _model.statusFilter == 'all'
                                    ? Colors.white
                                    : Color(0xFF757575),
                              ),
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
                          logFirebaseEvent(
                              'MY_ORDERS_NEW_PAGE_Container_ON_TAP');
                          logFirebaseEvent('Container_update_page_state');
                          _model.statusFilter = 'processing';
                          safeSetState(() {});
                          logFirebaseEvent('Container_scroll_to');
                          await _model.ordersStatusFiltersScrollController
                              ?.animateTo(
                            _model.ordersStatusFiltersScrollController!.position
                                    .maxScrollExtent *
                                (0.25),
                            duration: Duration(milliseconds: 300),
                            curve: Curves.ease,
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: _model.statusFilter == 'processing'
                                ? FlutterFlowTheme.of(context).lensBlue
                                : Color(0xFFEEF0F3),
                            borderRadius: BorderRadius.circular(18.0),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 8.0, 16.0, 8.0),
                            child: Text(
                              'Processing',
                              style: TextStyle(
                                color: _model.statusFilter == 'processing'
                                    ? Colors.white
                                    : Color(0xFF757575),
                              ),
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
                          logFirebaseEvent(
                              'MY_ORDERS_NEW_PAGE_Container_ON_TAP');
                          logFirebaseEvent('Container_update_page_state');
                          _model.statusFilter = 'completed';
                          safeSetState(() {});
                          logFirebaseEvent('Container_scroll_to');
                          await _model.ordersStatusFiltersScrollController
                              ?.animateTo(
                            _model.ordersStatusFiltersScrollController!.position
                                    .maxScrollExtent *
                                (0.5),
                            duration: Duration(milliseconds: 300),
                            curve: Curves.ease,
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: _model.statusFilter == 'completed'
                                ? FlutterFlowTheme.of(context).lensBlue
                                : Color(0xFFEEF0F3),
                            borderRadius: BorderRadius.circular(18.0),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 8.0, 16.0, 8.0),
                            child: Text(
                              'Delivered',
                              style: TextStyle(
                                color: _model.statusFilter == 'completed'
                                    ? Colors.white
                                    : Color(0xFF757575),
                              ),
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
                          logFirebaseEvent(
                              'MY_ORDERS_NEW_PAGE_Container_ON_TAP');
                          logFirebaseEvent('Container_update_page_state');
                          _model.statusFilter = 'on-hold';
                          safeSetState(() {});
                          logFirebaseEvent('Container_scroll_to');
                          await _model.ordersStatusFiltersScrollController
                              ?.animateTo(
                            _model.ordersStatusFiltersScrollController!.position
                                    .maxScrollExtent *
                                (0.75),
                            duration: Duration(milliseconds: 300),
                            curve: Curves.ease,
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: _model.statusFilter == 'on-hold'
                                ? FlutterFlowTheme.of(context).lensBlue
                                : Color(0xFFEEF0F3),
                            borderRadius: BorderRadius.circular(18.0),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 8.0, 16.0, 8.0),
                            child: Text(
                              'On Hold',
                              style: TextStyle(
                                color: _model.statusFilter == 'on-hold'
                                    ? Colors.white
                                    : Color(0xFF757575),
                              ),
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
                          logFirebaseEvent(
                              'MY_ORDERS_NEW_PAGE_Container_ON_TAP');
                          logFirebaseEvent('Container_update_page_state');
                          _model.statusFilter = 'cancelled';
                          safeSetState(() {});
                          logFirebaseEvent('Container_scroll_to');
                          await _model.ordersStatusFiltersScrollController
                              ?.animateTo(
                            _model.ordersStatusFiltersScrollController!.position
                                .maxScrollExtent,
                            duration: Duration(milliseconds: 300),
                            curve: Curves.ease,
                          );
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: _model.statusFilter == 'cancelled'
                                ? FlutterFlowTheme.of(context).lensBlue
                                : Color(0xFFEEF0F3),
                            borderRadius: BorderRadius.circular(18.0),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 8.0, 16.0, 8.0),
                            child: Text(
                              'Cancelled',
                              style: TextStyle(
                                color: _model.statusFilter == 'cancelled'
                                    ? Colors.white
                                    : Color(0xFF757575),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ].divide(SizedBox(width: 8.0)),
                  ),
                ),
              ),
              Expanded(
                child: Builder(
                  builder: (context) {
                    final order = _model.orders.toList();
                    if (order.isEmpty) {
                      return OrderEmptyStateWidget(
                        message: () {
                          if (_model.isLoading!) {
                            return 'Loading your orders...';
                          } else if (_model.errorMessage != '') {
                            return _model.errorMessage;
                          } else if (_model.statusFilter == 'cancelled') {
                            return 'No cancelled orders';
                          } else if (_model.statusFilter == 'processing') {
                            return 'No processing orders';
                          } else if (_model.statusFilter == 'completed') {
                            return 'No completed orders';
                          } else if (_model.statusFilter == 'on-hold') {
                            return 'No on-hold orders';
                          } else {
                            return 'No orders yet';
                          }
                        }(),
                      );
                    }

                    return ListView.separated(
                      padding: EdgeInsets.zero,
                      primary: false,
                      scrollDirection: Axis.vertical,
                      itemCount: order.length,
                      separatorBuilder: (_, __) => SizedBox(height: 8.0),
                      itemBuilder: (context, orderIndex) {
                        final orderItem = order[orderIndex];
                        return Visibility(
                          visible: (_model.statusFilter == 'all') ||
                              (WooOrderStruct.maybeFromMap(functions
                                          .normalizeWooOrderJson(orderItem))
                                      ?.status ==
                                  _model.statusFilter),
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                borderRadius: BorderRadius.circular(16.0),
                                border: Border.all(
                                  color: Color(0xFFE5E7EB),
                                  width: 1.0,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.start).flutterValue,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.start).flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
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
                                          'Order #${WooOrderStruct.maybeFromMap(functions.normalizeWooOrderJson(orderItem))?.number}',
                                          style: FlutterFlowTheme.of(context)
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
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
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
                                        StatusBadgeWidget(
                                          key: Key(
                                              'Key35z_${orderIndex}_of_${order.length}'),
                                          status: () {
                                            if (WooOrderStruct.maybeFromMap(
                                                        functions
                                                            .normalizeWooOrderJson(
                                                                orderItem))
                                                    ?.status ==
                                                'cancelled') {
                                              return 'Cancelled';
                                            } else if (WooOrderStruct
                                                        .maybeFromMap(functions
                                                            .normalizeWooOrderJson(
                                                                orderItem))
                                                    ?.status ==
                                                'processing') {
                                              return 'Processing';
                                            } else if (WooOrderStruct
                                                        .maybeFromMap(functions
                                                            .normalizeWooOrderJson(
                                                                orderItem))
                                                    ?.status ==
                                                'completed') {
                                              return 'Delivered';
                                            } else {
                                              return WooOrderStruct
                                                      .maybeFromMap(functions
                                                          .normalizeWooOrderJson(
                                                              orderItem))
                                                  ?.status;
                                            }
                                          }(),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      functions.formatOrderDate(
                                          WooOrderStruct.maybeFromMap(functions
                                                  .normalizeWooOrderJson(
                                                      orderItem))
                                              ?.date),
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
                                                .primaryText,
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
                                    CachedNetworkImage(
                                      fadeInDuration:
                                          Duration(milliseconds: 500),
                                      fadeOutDuration:
                                          Duration(milliseconds: 500),
                                      imageUrl: WooOrderStruct.maybeFromMap(
                                              functions.normalizeWooOrderJson(
                                                  orderItem)!)!
                                          .items
                                          .elementAtOrNull(0)!
                                          .image,
                                      width: 72.0,
                                      height: 72.0,
                                      fit: BoxFit.cover,
                                    ),
                                    Text(
                                      WooOrderStruct.maybeFromMap(
                                              functions.normalizeWooOrderJson(
                                                  orderItem)!)!
                                          .items
                                          .elementAtOrNull(0)!
                                          .name,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyLarge
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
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
                                    Text(
                                      'Qty: ${(WooOrderStruct.maybeFromMap(functions.normalizeWooOrderJson(orderItem))?.items?.elementAtOrNull(0))?.qty?.toString()} × ${functions.formatOrderPrice((WooOrderStruct.maybeFromMap(functions.normalizeWooOrderJson(orderItem))?.items?.elementAtOrNull(0))?.unitPriceInclTax)}',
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
                                                .primaryText,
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
                                      'Total: ${functions.formatOrderPrice(WooOrderStruct.maybeFromMap(functions.normalizeWooOrderJson(orderItem))?.total)}',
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
                                                .primaryText,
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
                                    FFButtonWidget(
                                      onPressed: () async {
                                        logFirebaseEvent(
                                            'MY_ORDERS_NEW_PAGE_Button_ON_TAP');
                                        logFirebaseEvent('Button_navigate_to');

                                        context.pushNamed(
                                          OrderDetailsPageWidget.routeName,
                                          queryParameters: {
                                            'order': serializeParam(
                                              WooOrderStruct.maybeFromMap(
                                                  functions
                                                      .normalizeWooOrderJson(
                                                          orderItem)),
                                              ParamType.DataStruct,
                                            ),
                                          }.withoutNulls,
                                        );
                                      },
                                      text: 'View Details',
                                      options: FFButtonOptions(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: TextStyle(
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                    ),
                                  ].divide(SizedBox(height: 8.0)),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      controller: _model.listViewScrollController,
                    );
                  },
                ),
              ),
            ].divide(SizedBox(height: 8.0)),
          ),
        ),
      ),
    );
  }
}
