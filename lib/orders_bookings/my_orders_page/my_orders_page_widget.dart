import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/components/filter_chip_widget.dart';
import '/components/order_empty_state/order_empty_state_widget.dart';
import '/components/status_badge_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'my_orders_page_model.dart';
export 'my_orders_page_model.dart';

/// 1.
///
/// Page Structure
/// MyOrdersPage
/// │
/// ├── SafeArea
/// │
/// ├── 1. AppBar
/// │   ├── Back Icon
/// │   └── Text: My Orders
/// │
/// ├── 2. Order Status Filter
/// │   └── Horizontal Scroll Row
/// │       ├── All
/// │       ├── Processing
/// │       ├── Shipped
/// │       ├── Delivered
/// │       └── Cancelled
/// │
/// └── 3. Orders List
///     │
///     ├── Order Card 1
///     ├── Order Card 2
///     ├── Order Card 3
///     └── ...
///
/// 2. Page Background
/// Container / Page
/// - Width: 100%
/// - Height: 100%
/// - Background: #F7F8FA
/// 3. AppBar
/// Container
/// - Width: 100%
/// - Height: 64 px
/// - Background: #FFFFFF
/// - Padding Left/Right: 16 px
/// Row
/// Row
/// ├── IconButton
/// │   └── Back Icon
/// │
/// └── Text
///     └── My Orders
///
/// Back Icon
/// - Icon: arrow_back
/// - Size: 24 px
/// - Color: #1F2937
/// My Orders Text
/// - Font Size: 20 px
/// - Font Weight: 600 / SemiBold
/// - Color: #1F2937
/// 4. Order Status Filter
/// AppBar-ന്റെ താഴെ horizontal scrolling tabs.
/// All   Processing   Shipped   Delivered   Cancelled
///
/// Container
/// - Width: 100%
/// - Height: 52 px
/// - Background: #F7F8FA
/// - Padding: 8–16 px
/// Use:
/// SingleChildScrollView → Row
/// Gap
/// - 8 px
/// Selected Tab – All
/// - Height: 36 px
/// - Padding Horizontal: 16 px
/// - Background: #1F3A87
/// - Text: #FFFFFF
/// - Font Size: 13–14 px
/// - Font Weight: 500
/// - Border Radius: 18 px
/// Unselected Tab
/// - Height: 36 px
/// - Padding Horizontal: 16 px
/// - Background: #FFFFFF
/// - Text: #6B7280
/// - Border: 1 px #E5E7EB
/// - Border Radius: 18 px
/// 5. Orders List
/// Use:
/// Expanded
/// └── ListView
///
/// ListView
/// - Padding Left: 16 px
/// - Padding Right: 16 px
/// - Padding Bottom: 20 px
/// - Gap between cards: 12 px
/// 6. Order Card
/// Main Container
/// - Width: 100%
/// - Height: 190–210 px
/// - Background: #FFFFFF
/// - Border Radius: 14 px
/// - Padding: 14–16 px
/// Optional:
/// - Border: 1 px #E5E7EB
/// - Shadow: subtle
/// 7. Order Header
/// Row
/// ├── Column
/// │   ├── Order ID
/// │   └── Order Date
/// │
/// └── Status Badge
///
/// Order ID
/// Example:
/// Order #ORD-10245
/// - Font Size: 14 px
/// - Font Weight: 600
/// - Color: #1F2937
/// Date
/// Example:
/// 05 Oct 2026
/// - Font Size: 12 px
/// - Color: #6B7280
/// 8. Product Section
/// Row
/// ├── Product Image
/// │
/// └── Column
///     ├── Product Name
///     ├── Quantity
///     └── Product Price
///
/// Product Image
/// - Width: 75 px
/// - Height: 75 px
/// - Border Radius: 10 px
/// - Background: #F0F0F0
/// - Fit: BoxFit.cover
/// Product Name
/// Example:
/// Jet Premium Eyeglasses
/// - Font Size: 15 px
/// - Font Weight: 600
/// - Color: #1F2937
/// - Max Lines: 1–2
/// Quantity
/// Example:
/// Qty: 1
/// - Font Size: 12 px
/// - Color: #6B7280
/// Price
/// Example:
/// ₹1,499
/// - Font Size: 14 px
/// - Font Weight: 600
/// - Color: #1F3A87
/// 9. Divider
/// Product section-ന്റെ താഴെ:
/// Divider
///
/// - Color: #E5E7EB
/// - Height: 1 px
/// 10. Bottom Section
/// Row
/// ├── Column
/// │   ├── Total
/// │   └── ₹1,499
/// │
/// └── Button
///     └── View Details
///
/// Total
/// Total
/// - 12 px
/// - #6B7280
/// Amount
/// ₹1,499
/// - 15 px
/// - SemiBold
/// - #1F2937
/// 11. View Details Button
/// - Width: 110–120 px
/// - Height: 38 px
/// - Background: #1F3A87
/// - Text: #FFFFFF
/// - Font Size: 13 px
/// - Font Weight: 500
/// - Border Radius: 8 px
/// Text:
/// View Details
/// Action
/// Button click:
/// My Orders
///      ↓
/// Order Details
///      ↓
/// Track Order
///
/// 12. Status Badge
/// Processing
/// ● Processing
///
/// - Background: #FFF7ED
/// - Text: #EA580C
/// Shipped
/// ● Shipped
///
/// - Background: #EFF6FF
/// - Text: #2563EB
/// Delivered
/// ● Delivered
///
/// - Background: #ECFDF5
/// - Text: #16A34A
/// Cancelled
/// ● Cancelled
///
/// - Background: #FEF2F2
/// - Text: #DC2626
/// Badge
/// - Height: 28 px
/// - Padding Horizontal: 10 px
/// - Border Radius: 14 px
/// - Font Size: 11–12 px
/// 13. Multiple Orders
/// Example:
/// My Orders
///
/// [ All ] [ Processing ] [ Shipped ] [ Delivered ]
///
/// ┌──────────────────────────────┐
/// │ #ORD-10245      ● Delivered  │
/// │ 05 Oct 2026                  │
/// │                              │
/// │ [Image] Jet Eyeglasses       │
/// │         Qty: 1               │
/// │         ₹1,499               │
/// │                              │
/// │ Total ₹1,499  [View Details] │
/// └──────────────────────────────┘
///
/// ┌──────────────────────────────┐
/// │ #ORD-10244      ● Shipped    │
/// │ 03 Oct 2026                  │
/// │                              │
/// │ [Image] O3 Eyeglasses        │
/// │         Qty: 1               │
/// │         ₹1,299               │
/// │                              │
/// │ Total ₹1,299  [View Details] │
/// └──────────────────────────────┘
///
/// 14. Empty Orders State
/// Customer-ന് orders ഒന്നും ഇല്ലെങ്കിൽ:
///               🛍️
///
///           No Orders Yet
///
/// You haven't placed any orders yet.
///
///        [ Start Shopping ]
///
/// Empty Icon
/// - Size: 64 × 64 px
/// - Color: #1F3A87
/// No Orders Yet
/// - Font Size: 20 px
/// - Font Weight: 600
/// - Color: #1F2937
/// Description
/// - Font Size: 13–14 px
/// - Color: #6B7280
/// - Center aligned
/// Start Shopping
/// - Width: 150 px
/// - Height: 44 px
/// - Background: #1F3A87
/// - Text: #FFFFFF
/// - Radius: 10 px
/// Action:
/// Start Shopping
///       ↓
/// Shop Page
///
/// 15. FlutterFlow Widget Tree
/// Scaffold
/// │
/// └── SafeArea
///     │
///     └── Column
///         │
///         ├── AppBar Container
///         │   └── Row
///         │       ├── IconButton
///         │       │   └── arrow_back
///         │       │
///         │       └── Text
///         │           └── My Orders
///         │
///         ├── Filter Container
///         │   └── SingleChildScrollView
///         │       └── Row
///         │           ├── All
///         │           ├── Processing
///         │           ├── Shipped
///         │           ├── Delivered
///         │           └── Cancelled
///         │
///         └── Expanded
///             │
///             └── ListView
///                 │
///                 ├── Order Card
///                 │   ├── Order Header
///                 │   ├── Product Row
///                 │   ├── Divider
///                 │   └── Bottom Row
///                 │
///                 ├── Order Card
///                 │
///                 └── Order Card
///
/// 🎨 Complete Color Palette
/// Element	Color
/// Primary	#1F3A87
/// Page Background	#F7F8FA
/// Card Background	#FFFFFF
/// Main Text	#1F2937
/// Secondary Text	#6B7280
/// Border	#E5E7EB
/// Processing	#EA580C
/// Shipped	#2563EB
/// Delivered	#16A34A
/// Cancelled	#DC2626
/// Product Image BG	#F0F0F0
/// 🔗 Final Customer Flow
/// Home
///   ↓
/// Profile
///   ↓
/// My Orders
///   ↓
/// Select Order
///   ↓
/// Order Details
///   ↓
/// Track Order
///   ↓
/// Processing
///   ↓
/// Shipped
///   ↓
/// Out for Delivery
///   ↓
/// Delivered
class MyOrdersPageWidget extends StatefulWidget {
  const MyOrdersPageWidget({super.key});

  static String routeName = 'MyOrdersPage';
  static String routePath = 'my-orders';

  @override
  State<MyOrdersPageWidget> createState() => _MyOrdersPageWidgetState();
}

class _MyOrdersPageWidgetState extends State<MyOrdersPageWidget> {
  late MyOrdersPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MyOrdersPageModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'MyOrdersPage'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('MY_ORDERS_MyOrdersPage_ON_INIT_STATE');
      logFirebaseEvent('MyOrdersPage_custom_action');
      _model.ordersJwt = await actions.getWooJwt(
        context,
      );
      if ((_model.ordersJwt == null || _model.ordersJwt == '') ||
          (_model.ordersJwt == '')) {
        logFirebaseEvent('MyOrdersPage_update_page_state');
        _model.loadingOrders = false;
        safeSetState(() {});
        logFirebaseEvent('MyOrdersPage_navigate_to');
        if (Navigator.of(context).canPop()) {
          context.pop();
        }
        context.pushNamed(SignInWidget.routeName);

        return;
      }
      logFirebaseEvent('MyOrdersPage_backend_call');
      _model.ordersProfile = await WooGetProfileCall.call(
        token: _model.ordersJwt,
      );

      if ((_model.ordersProfile?.succeeded ?? true)) {
        if (((_model.ordersProfile?.statusCode ?? 200) == 401 ||
            (_model.ordersProfile?.statusCode ?? 200) == 403)!) {
          logFirebaseEvent('MyOrdersPage_update_page_state');
          _model.loadingOrders = false;
          safeSetState(() {});
          logFirebaseEvent('MyOrdersPage_action_block');
          await _model.handleExpiredOrdersToken(context);
        }
        if (((_model.ordersProfile?.statusCode ?? 200) != 401) &&
            ((_model.ordersProfile?.statusCode ?? 200) != 403) &&
            ((_model.ordersProfile?.statusCode ?? 200) == 200) &&
            (WooGetProfileCall.success(
                  (_model.ordersProfile?.jsonBody ?? ''),
                ) ==
                true) &&
            (WooGetProfileCall.customerId(
                  (_model.ordersProfile?.jsonBody ?? ''),
                ) !=
                null)) {
          logFirebaseEvent('MyOrdersPage_backend_call');
          _model.customerOrders = await GetOrdersCall.call(
            token: _model.ordersJwt,
            customerId: WooGetProfileCall.customerId(
              (_model.ordersProfile?.jsonBody ?? ''),
            ),
          );

          if ((_model.customerOrders?.succeeded ?? true)) {
            if ((GetOrdersCall.code(
                      (_model.customerOrders?.jsonBody ?? ''),
                    ) ==
                    'jwt_auth_invalid_token') ||
                (GetOrdersCall.code(
                      (_model.customerOrders?.jsonBody ?? ''),
                    ) ==
                    'jwt_auth_expired_token')) {
              logFirebaseEvent('MyOrdersPage_update_page_state');
              _model.loadingOrders = false;
              safeSetState(() {});
              logFirebaseEvent('MyOrdersPage_action_block');
              await _model.handleExpiredOrdersToken(context);
            } else if ((_model.customerOrders?.statusCode ?? 200) == 200) {
              logFirebaseEvent('MyOrdersPage_update_page_state');
              _model.orders = ((_model.customerOrders?.jsonBody ?? '')
                      .toList()
                      .map<WooOrderStruct?>(WooOrderStruct.maybeFromMap)
                      .toList() as Iterable<WooOrderStruct?>)
                  .withoutNulls
                  .toList()
                  .cast<WooOrderStruct>();
              safeSetState(() {});
              logFirebaseEvent('MyOrdersPage_update_page_state');
              _model.ordersError = '';
              safeSetState(() {});
              logFirebaseEvent('MyOrdersPage_update_page_state');
              _model.loadingOrders = false;
              safeSetState(() {});
            } else {
              logFirebaseEvent('MyOrdersPage_update_page_state');
              _model.ordersError =
                  'Orders request failed (HTTP ${(_model.customerOrders?.statusCode ?? 200).toString()}, ${GetOrdersCall.code(
                (_model.customerOrders?.jsonBody ?? ''),
              )}): ${GetOrdersCall.message(
                (_model.customerOrders?.jsonBody ?? ''),
              )}';
              safeSetState(() {});
              logFirebaseEvent('MyOrdersPage_update_page_state');
              _model.loadingOrders = false;
              safeSetState(() {});
            }
          } else {
            logFirebaseEvent('MyOrdersPage_update_page_state');
            _model.loadingOrders = false;
            safeSetState(() {});
            if ((GetOrdersCall.code(
                      (_model.customerOrders?.jsonBody ?? ''),
                    ) ==
                    'jwt_auth_invalid_token') ||
                (GetOrdersCall.code(
                      (_model.customerOrders?.jsonBody ?? ''),
                    ) ==
                    'jwt_auth_expired_token')) {
              logFirebaseEvent('MyOrdersPage_action_block');
              await _model.handleExpiredOrdersToken(context);
            } else {
              logFirebaseEvent('MyOrdersPage_update_page_state');
              _model.ordersError =
                  'Orders request failed (HTTP ${(_model.customerOrders?.statusCode ?? 200).toString()}, ${GetOrdersCall.code(
                (_model.customerOrders?.jsonBody ?? ''),
              )}): ${GetOrdersCall.message(
                (_model.customerOrders?.jsonBody ?? ''),
              )} ${(_model.customerOrders?.exceptionMessage ?? '')}';
              safeSetState(() {});
            }
          }
        } else {
          logFirebaseEvent('MyOrdersPage_update_page_state');
          _model.loadingOrders = false;
          safeSetState(() {});
          if ((_model.ordersProfile?.statusCode ?? 200) == 404) {
            logFirebaseEvent('MyOrdersPage_update_page_state');
            _model.ordersError =
                'Orders endpoint not found (HTTP 404): ${(_model.ordersProfile?.bodyText ?? '')}';
            safeSetState(() {});
          } else {
            logFirebaseEvent('MyOrdersPage_update_page_state');
            _model.ordersError =
                'Account lookup failed (HTTP ${(_model.ordersProfile?.statusCode ?? 200).toString()}): ${(_model.ordersProfile?.bodyText ?? '')}';
            safeSetState(() {});
          }
        }
      } else {
        logFirebaseEvent('MyOrdersPage_update_page_state');
        _model.loadingOrders = false;
        safeSetState(() {});
        logFirebaseEvent('MyOrdersPage_update_page_state');
        _model.ordersError = 'Unable to verify your account. Please try again.';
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
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 64.0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.rectangle,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      child: Container(
                        child: Container(
                          height: 63.0,
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              FlutterFlowIconButton(
                                borderRadius: 8.0,
                                buttonSize: 40.0,
                                fillColor: Colors.transparent,
                                icon: Icon(
                                  Icons.chevron_left,
                                  color: Color(0xFF1F3A87),
                                  size: 24.0,
                                ),
                                onPressed: () async {
                                  logFirebaseEvent(
                                      'MY_ORDERS_PAGE_PAGE_IconButton_ON_TAP');
                                  logFirebaseEvent('IconButton_navigate_back');
                                  context.safePop();
                                },
                              ),
                              Text(
                                'My Orders',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF1F3A87),
                                      fontSize: 20.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                      lineHeight: 1.4,
                                    ),
                              ),
                            ].divide(SizedBox(width: 16.0)),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      height: 1.0,
                      decoration: BoxDecoration(
                        color: Color(0xFFE5E7EB),
                        shape: BoxShape.rectangle,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                height: 56.0,
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 8.0),
                  child: Container(
                    child: Container(
                      height: 36.0,
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              child: Container(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        logFirebaseEvent(
                                            'MY_ORDERS_PAGE_PAGE_FilterChip_ON_TAP');
                                        logFirebaseEvent(
                                            'FilterChip_update_page_state');
                                        _model.selectedStatus = 'All';
                                        safeSetState(() {});
                                      },
                                      child: wrapWithModel(
                                        model: _model.filterChipModel1,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: FilterChipWidget(
                                          selected:
                                              _model.selectedStatus == 'All',
                                          label: 'All',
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
                                            'MY_ORDERS_PAGE_PAGE_FilterChip_ON_TAP');
                                        logFirebaseEvent(
                                            'FilterChip_update_page_state');
                                        _model.selectedStatus = 'Processing';
                                        safeSetState(() {});
                                      },
                                      child: wrapWithModel(
                                        model: _model.filterChipModel2,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: FilterChipWidget(
                                          selected: _model.selectedStatus ==
                                              'Processing',
                                          label: 'Processing',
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
                                            'MY_ORDERS_PAGE_PAGE_FilterChip_ON_TAP');
                                        logFirebaseEvent(
                                            'FilterChip_update_page_state');
                                        _model.selectedStatus = 'Shipped';
                                        safeSetState(() {});
                                      },
                                      child: wrapWithModel(
                                        model: _model.filterChipModel3,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: FilterChipWidget(
                                          selected: _model.selectedStatus ==
                                              'Shipped',
                                          label: 'Shipped',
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
                                            'MY_ORDERS_PAGE_PAGE_FilterChip_ON_TAP');
                                        logFirebaseEvent(
                                            'FilterChip_update_page_state');
                                        _model.selectedStatus = 'Delivered';
                                        safeSetState(() {});
                                      },
                                      child: wrapWithModel(
                                        model: _model.filterChipModel4,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: FilterChipWidget(
                                          selected: _model.selectedStatus ==
                                              'Delivered',
                                          label: 'Delivered',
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
                                            'MY_ORDERS_PAGE_PAGE_FilterChip_ON_TAP');
                                        logFirebaseEvent(
                                            'FilterChip_update_page_state');
                                        _model.selectedStatus = 'Cancelled';
                                        safeSetState(() {});
                                      },
                                      child: wrapWithModel(
                                        model: _model.filterChipModel5,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: FilterChipWidget(
                                          selected: _model.selectedStatus ==
                                              'Cancelled',
                                          label: 'Cancelled',
                                        ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 8.0)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Builder(
                  builder: (context) {
                    final order = _model.orders.toList();
                    if (order.isEmpty) {
                      return OrderEmptyStateWidget(
                        message: _model.loadingOrders!
                            ? 'Loading your orders...'
                            : (_model.ordersError != ''
                                ? _model.ordersError
                                : 'No orders found.'),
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
                          visible: (_model.selectedStatus == 'All') ||
                              ((_model.selectedStatus == 'Processing') &&
                                  (orderItem.status == 'processing')) ||
                              ((_model.selectedStatus == 'Shipped') &&
                                  ((orderItem.status == 'shipped') ||
                                      (orderItem.status == 'wc-shipped'))) ||
                              ((_model.selectedStatus == 'Delivered') &&
                                  (orderItem.status == 'completed')) ||
                              ((_model.selectedStatus == 'Cancelled') &&
                                  (orderItem.status == 'cancelled')),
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
                                          'Order #${orderItem.number}',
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
                                        wrapWithModel(
                                          model:
                                              _model.statusBadgeModels.getModel(
                                            orderIndex.toString(),
                                            orderIndex,
                                          ),
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: StatusBadgeWidget(
                                            key: Key(
                                              'Keyu0i_${orderIndex.toString()}',
                                            ),
                                            status: orderItem.status,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      orderItem.dateCreated,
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
                                      orderItem.status,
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
                                      imageUrl: orderItem
                                          .lineItems.firstOrNull!.image.src,
                                      width: 72.0,
                                      height: 72.0,
                                      fit: BoxFit.cover,
                                    ),
                                    Text(
                                      orderItem.lineItems.firstOrNull!.name,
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
                                      'Qty: ${orderItem.lineItems.firstOrNull?.quantity?.toString()}',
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
                                      '${orderItem.currencySymbol}${orderItem.lineItems.firstOrNull?.price}',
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
                                        Text(
                                          'Total: ${orderItem.currencySymbol}${orderItem.total}',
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
                                      ],
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 12.0, 0.0, 0.0),
                                      child: FFButtonWidget(
                                        onPressed: () async {
                                          logFirebaseEvent(
                                              'MY_ORDERS_PAGE_PAGE_Button_ON_TAP');
                                          logFirebaseEvent(
                                              'Button_navigate_to');

                                          context.pushNamed(
                                            OrderDetailsPageWidget.routeName,
                                            queryParameters: {
                                              'order': serializeParam(
                                                orderItem,
                                                ParamType.DataStruct,
                                              ),
                                            }.withoutNulls,
                                          );
                                        },
                                        text: 'View Details',
                                        icon: Icon(
                                          Icons.arrow_forward,
                                          size: 16.0,
                                        ),
                                        options: FFButtonOptions(
                                          width: double.infinity,
                                          height: 38.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          iconAlignment: IconAlignment.end,
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          iconColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          color: Color(0xFF80C342),
                                          textStyle: TextStyle(
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 13.0,
                                          ),
                                          elevation: 0.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                      ),
                                    ),
                                  ].divide(SizedBox(height: 8.0)),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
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
