import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/components/address_actions/address_actions_widget.dart';
import '/components/empty_state/empty_state_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'saved_address_widget.dart' show SavedAddressWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SavedAddressModel extends FlutterFlowModel<SavedAddressWidget> {
  ///  Local state fields for this page.

  bool? loadingShippingAddress = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getWooJwt] action in SavedAddress widget.
  String? addressFetchJwtResult;
  // Stores action output result for [Backend Call - API (GetShippingAddress)] action in SavedAddress widget.
  ApiCallResponse? shippingAddressResponse;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
