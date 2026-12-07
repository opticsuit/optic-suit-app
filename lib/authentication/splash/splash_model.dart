import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'splash_widget.dart' show SplashWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class SplashModel extends FlutterFlowModel<SplashWidget> {
  ///  Local state fields for this page.

  bool? checkingLogin = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - initializeCartToken] action in Splash widget.
  String? startupCartToken;
  // Stores action output result for [Custom Action - getWooJwt] action in Splash widget.
  String? startupWooJwt;
  // Stores action output result for [Backend Call - API (WooGetProfile)] action in Splash widget.
  ApiCallResponse? startupWooProfile;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Action blocks.
  Future clearInvalidStartupJwt(BuildContext context) async {
    logFirebaseEvent('clearInvalidStartupJwt_custom_action');
    await actions.clearWooJwt(
      context,
    );
    logFirebaseEvent('clearInvalidStartupJwt_update_page_state');
    checkingLogin = false;
    updatePage(() {});
  }
}
