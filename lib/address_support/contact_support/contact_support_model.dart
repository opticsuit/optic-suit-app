import '/components/contact_row_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'contact_support_widget.dart' show ContactSupportWidget;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ContactSupportModel extends FlutterFlowModel<ContactSupportWidget> {
  ///  Local state fields for this page.

  String? emailLink = '';

  String? whatsAppLink = '';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for subjectInput widget.
  FocusNode? subjectInputFocusNode;
  TextEditingController? subjectInputTextController;
  String? Function(BuildContext, String?)? subjectInputTextControllerValidator;
  String? _subjectInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter a subject';
    }

    return null;
  }

  // State field(s) for messageInput widget.
  FocusNode? messageInputFocusNode;
  TextEditingController? messageInputTextController;
  String? Function(BuildContext, String?)? messageInputTextControllerValidator;
  String? _messageInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Enter a message';
    }

    return null;
  }

  // Model for ContactRow.
  late ContactRowModel contactRowModel1;
  // Model for ContactRow.
  late ContactRowModel contactRowModel2;
  // Model for ContactRow.
  late ContactRowModel contactRowModel3;

  @override
  void initState(BuildContext context) {
    subjectInputTextControllerValidator = _subjectInputTextControllerValidator;
    messageInputTextControllerValidator = _messageInputTextControllerValidator;
    contactRowModel1 = createModel(context, () => ContactRowModel());
    contactRowModel2 = createModel(context, () => ContactRowModel());
    contactRowModel3 = createModel(context, () => ContactRowModel());
  }

  @override
  void dispose() {
    subjectInputFocusNode?.dispose();
    subjectInputTextController?.dispose();

    messageInputFocusNode?.dispose();
    messageInputTextController?.dispose();

    contactRowModel1.dispose();
    contactRowModel2.dispose();
    contactRowModel3.dispose();
  }
}
