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
import 'help_topic_page_widget.dart' show HelpTopicPageWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class HelpTopicPageModel extends FlutterFlowModel<HelpTopicPageWidget> {
  ///  Local state fields for this page.

  String? expandedQuestion = '';

  ///  State fields for stateful widgets in this page.

  // State field(s) for topicFaqList widget.
  final ItemScrollController topicFaqListItemScrollController =
      ItemScrollController();
  final ItemPositionsListener topicFaqListItemPositionsListener =
      ItemPositionsListener.create();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
