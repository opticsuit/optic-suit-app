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
import 'my_orders_new_widget.dart' show MyOrdersNewWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MyOrdersNewModel extends FlutterFlowModel<MyOrdersNewWidget> {
  ///  Local state fields for this page.

  String? statusFilter = 'all';

  List<dynamic> orders = [];
  void addToOrders(dynamic item) => orders.add(item);
  void removeFromOrders(dynamic item) => orders.remove(item);
  void removeAtIndexFromOrders(int index) => orders.removeAt(index);
  void insertAtIndexInOrders(int index, dynamic item) =>
      orders.insert(index, item);
  void updateOrdersAtIndex(int index, Function(dynamic) updateFn) =>
      orders[index] = updateFn(orders[index]);

  bool? isLoading = true;

  String? errorMessage = '';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getWooJwt] action in MyOrdersNew widget.
  String? ordersJwt;
  // Stores action output result for [Backend Call - API (GetOrders)] action in MyOrdersNew widget.
  ApiCallResponse? ordersResponse;
  // State field(s) for ordersStatusFilters widget.
  ScrollController? ordersStatusFiltersScrollController;
  // State field(s) for ListView widget.
  ScrollController? listViewScrollController;

  @override
  void initState(BuildContext context) {
    ordersStatusFiltersScrollController = ScrollController();
    listViewScrollController = ScrollController();
  }

  @override
  void dispose() {
    ordersStatusFiltersScrollController?.dispose();
    listViewScrollController?.dispose();
  }
}
