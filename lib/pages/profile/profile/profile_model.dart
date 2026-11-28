import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/components/profile_header_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'profile_widget.dart' show ProfileWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfileModel extends FlutterFlowModel<ProfileWidget> {
  ///  Local state fields for this page.

  String? profileEmail = '';

  String? profilePhone = '';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getWooJwt] action in Profile widget.
  String? profileToken;
  // Stores action output result for [Backend Call - API (WooGetProfile)] action in Profile widget.
  ApiCallResponse? wooGetProfileDslRes0;
  // Model for ProfileHeader component.
  late ProfileHeaderModel profileHeaderModel;
  // Stores action output result for [Custom Action - clearWooJwt] action in Container widget.
  bool? jwtCleared;

  @override
  void initState(BuildContext context) {
    profileHeaderModel = createModel(context, () => ProfileHeaderModel());
  }

  @override
  void dispose() {
    profileHeaderModel.dispose();
  }
}
