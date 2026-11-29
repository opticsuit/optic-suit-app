import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/components/help_topic_card_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'help_suppor_widget.dart' show HelpSupporWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HelpSupporModel extends FlutterFlowModel<HelpSupporWidget> {
  ///  Local state fields for this page.

  bool showFAQ1 = false;

  String? searchQuery = '';

  List<WooOrderStruct> recentOrders = [];
  void addToRecentOrders(WooOrderStruct item) => recentOrders.add(item);
  void removeFromRecentOrders(WooOrderStruct item) => recentOrders.remove(item);
  void removeAtIndexFromRecentOrders(int index) => recentOrders.removeAt(index);
  void insertAtIndexInRecentOrders(int index, WooOrderStruct item) =>
      recentOrders.insert(index, item);
  void updateRecentOrdersAtIndex(
          int index, Function(WooOrderStruct) updateFn) =>
      recentOrders[index] = updateFn(recentOrders[index]);

  int? totalRecentOrders = 0;

  String? recentOrdersState = 'hidden';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getWooJwt] action in HelpSuppor widget.
  String? recentOrdersJwt;
  // Stores action output result for [Backend Call - API (WooGetProfile)] action in HelpSuppor widget.
  ApiCallResponse? recentOrdersProfile;
  // Stores action output result for [Backend Call - API (GetOrders)] action in HelpSuppor widget.
  ApiCallResponse? recentOrdersResponse22;
  // Model for HelpTopicCard.
  late HelpTopicCardModel helpTopicCardModel1;
  // Model for HelpTopicCard.
  late HelpTopicCardModel helpTopicCardModel2;
  // Model for HelpTopicCard.
  late HelpTopicCardModel helpTopicCardModel3;
  // Model for HelpTopicCard.
  late HelpTopicCardModel helpTopicCardModel4;
  // Model for HelpTopicCard.
  late HelpTopicCardModel helpTopicCardModel5;

  @override
  void initState(BuildContext context) {
    helpTopicCardModel1 = createModel(context, () => HelpTopicCardModel());
    helpTopicCardModel2 = createModel(context, () => HelpTopicCardModel());
    helpTopicCardModel3 = createModel(context, () => HelpTopicCardModel());
    helpTopicCardModel4 = createModel(context, () => HelpTopicCardModel());
    helpTopicCardModel5 = createModel(context, () => HelpTopicCardModel());
  }

  @override
  void dispose() {
    helpTopicCardModel1.dispose();
    helpTopicCardModel2.dispose();
    helpTopicCardModel3.dispose();
    helpTopicCardModel4.dispose();
    helpTopicCardModel5.dispose();
  }
}
