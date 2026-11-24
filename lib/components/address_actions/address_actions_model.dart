import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'address_actions_widget.dart' show AddressActionsWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AddressActionsModel extends FlutterFlowModel<AddressActionsWidget> {
  ///  Local state fields for this component.

  bool? deleting = false;

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - getWooJwt] action in Container widget.
  String? deleteAddressJwtResult;
  // Stores action output result for [Backend Call - API (DeleteShippingAddress)] action in Container widget.
  ApiCallResponse? deleteShippingAddressDslRes0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
