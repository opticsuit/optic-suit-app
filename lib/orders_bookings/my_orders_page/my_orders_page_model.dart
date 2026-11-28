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
import 'my_orders_page_widget.dart' show MyOrdersPageWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MyOrdersPageModel extends FlutterFlowModel<MyOrdersPageWidget> {
  ///  Local state fields for this page.

  String? selectedStatus = 'All';

  List<WooOrderStruct> orders = [];
  void addToOrders(WooOrderStruct item) => orders.add(item);
  void removeFromOrders(WooOrderStruct item) => orders.remove(item);
  void removeAtIndexFromOrders(int index) => orders.removeAt(index);
  void insertAtIndexInOrders(int index, WooOrderStruct item) =>
      orders.insert(index, item);
  void updateOrdersAtIndex(int index, Function(WooOrderStruct) updateFn) =>
      orders[index] = updateFn(orders[index]);

  bool? loadingOrders = true;

  String? ordersError = '';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getWooJwt] action in MyOrdersPage widget.
  String? ordersJwt;
  // Stores action output result for [Backend Call - API (WooGetProfile)] action in MyOrdersPage widget.
  ApiCallResponse? ordersProfile;
  // Stores action output result for [Backend Call - API (GetOrders)] action in MyOrdersPage widget.
  ApiCallResponse? customerOrders;
  // Model for FilterChip.
  late FilterChipModel filterChipModel1;
  // Model for FilterChip.
  late FilterChipModel filterChipModel2;
  // Model for FilterChip.
  late FilterChipModel filterChipModel3;
  // Model for FilterChip.
  late FilterChipModel filterChipModel4;
  // Model for FilterChip.
  late FilterChipModel filterChipModel5;
  // Models for StatusBadge.
  late FlutterFlowDynamicModels<StatusBadgeModel> statusBadgeModels;

  @override
  void initState(BuildContext context) {
    filterChipModel1 = createModel(context, () => FilterChipModel());
    filterChipModel2 = createModel(context, () => FilterChipModel());
    filterChipModel3 = createModel(context, () => FilterChipModel());
    filterChipModel4 = createModel(context, () => FilterChipModel());
    filterChipModel5 = createModel(context, () => FilterChipModel());
    statusBadgeModels = FlutterFlowDynamicModels(() => StatusBadgeModel());
  }

  @override
  void dispose() {
    filterChipModel1.dispose();
    filterChipModel2.dispose();
    filterChipModel3.dispose();
    filterChipModel4.dispose();
    filterChipModel5.dispose();
    statusBadgeModels.dispose();
  }

  /// Action blocks.
  Future handleExpiredOrdersToken(BuildContext context) async {
    logFirebaseEvent('handleExpiredOrdersToken_custom_action');
    await actions.clearWooJwt(
      context,
    );
    logFirebaseEvent('handleExpiredOrdersToken_navigate_to');
    if (Navigator.of(context).canPop()) {
      context.pop();
    }
    context.pushNamed(SignInWidget.routeName);
  }
}
