import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'support_claim_sheet_widget.dart' show SupportClaimSheetWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SupportClaimSheetModel extends FlutterFlowModel<SupportClaimSheetWidget> {
  ///  Local state fields for this component.

  bool? submitting = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for claimTypeInput widget.
  String? claimTypeInputValue;
  FormFieldController<String>? claimTypeInputValueController;
  // State field(s) for claimDetailsInput widget.
  FocusNode? claimDetailsInputFocusNode;
  TextEditingController? claimDetailsInputTextController;
  String? Function(BuildContext, String?)?
      claimDetailsInputTextControllerValidator;
  // Stores action output result for [Custom Action - getWooJwt] action in Button widget.
  String? claimJwt;
  // Stores action output result for [Backend Call - API (SupportClaim)] action in Button widget.
  ApiCallResponse? claimResponse;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    claimDetailsInputFocusNode?.dispose();
    claimDetailsInputTextController?.dispose();
  }
}
