import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/components/return_request_sheet/return_request_sheet_widget.dart';
import '/components/status_badge_widget.dart';
import '/components/support_claim_sheet/support_claim_sheet_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'order_details_page_widget.dart' show OrderDetailsPageWidget;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OrderDetailsPageModel extends FlutterFlowModel<OrderDetailsPageWidget> {
  ///  Local state fields for this page.

  String? currentStatus = '';

  bool? cancelDialogOpen = false;

  bool? cancelSubmitting = false;

  String? cancelReason = '';

  String? cancelMessage = '';

  ///  State fields for stateful widgets in this page.

  // Model for StatusBadge.
  late StatusBadgeModel statusBadgeModel;
  // State field(s) for cancelReasonInput widget.
  String? cancelReasonInputValue;
  FormFieldController<String>? cancelReasonInputValueController;
  // State field(s) for cancelOtherDetailsInput widget.
  FocusNode? cancelOtherDetailsInputFocusNode;
  TextEditingController? cancelOtherDetailsInputTextController;
  String? Function(BuildContext, String?)?
      cancelOtherDetailsInputTextControllerValidator;
  // Stores action output result for [Custom Action - getWooJwt] action in Button widget.
  String? cancelJwt;
  // Stores action output result for [Backend Call - API (CancelOrder)] action in Button widget.
  ApiCallResponse? cancelResponse;

  @override
  void initState(BuildContext context) {
    statusBadgeModel = createModel(context, () => StatusBadgeModel());
  }

  @override
  void dispose() {
    statusBadgeModel.dispose();
    cancelOtherDetailsInputFocusNode?.dispose();
    cancelOtherDetailsInputTextController?.dispose();
  }
}
