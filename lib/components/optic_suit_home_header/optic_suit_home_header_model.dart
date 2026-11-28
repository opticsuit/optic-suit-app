import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'optic_suit_home_header_widget.dart' show OpticSuitHomeHeaderWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OpticSuitHomeHeaderModel
    extends FlutterFlowModel<OpticSuitHomeHeaderWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for opticSuitHeaderSearch widget.
  FocusNode? opticSuitHeaderSearchFocusNode;
  TextEditingController? opticSuitHeaderSearchTextController;
  String? Function(BuildContext, String?)?
      opticSuitHeaderSearchTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    opticSuitHeaderSearchFocusNode?.dispose();
    opticSuitHeaderSearchTextController?.dispose();
  }
}
