import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_checkbox_group.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'return_request_sheet_widget.dart' show ReturnRequestSheetWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ReturnRequestSheetModel
    extends FlutterFlowModel<ReturnRequestSheetWidget> {
  ///  Local state fields for this component.

  bool? submitting = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for returnTypeInput widget.
  String? returnTypeInputValue;
  FormFieldController<String>? returnTypeInputValueController;
  // State field(s) for returnReasonInput widget.
  String? returnReasonInputValue;
  FormFieldController<String>? returnReasonInputValueController;
  // State field(s) for eligibleItems widget.
  FormFieldController<List<String>>? eligibleItemsValueController;
  List<String>? get eligibleItemsValues => eligibleItemsValueController?.value;
  set eligibleItemsValues(List<String>? v) =>
      eligibleItemsValueController?.value = v;

  // State field(s) for returnDetailsInput widget.
  FocusNode? returnDetailsInputFocusNode;
  TextEditingController? returnDetailsInputTextController;
  String? Function(BuildContext, String?)?
      returnDetailsInputTextControllerValidator;
  // Stores action output result for [Custom Action - getWooJwt] action in Button widget.
  String? returnJwt;
  // Stores action output result for [Backend Call - API (ReturnRequest)] action in Button widget.
  ApiCallResponse? returnResponse;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    returnDetailsInputFocusNode?.dispose();
    returnDetailsInputTextController?.dispose();
  }
}
