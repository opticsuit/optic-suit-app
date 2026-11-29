import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'forgot_password_widget.dart' show ForgotPasswordWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ForgotPasswordModel extends FlutterFlowModel<ForgotPasswordWidget> {
  ///  Local state fields for this page.

  bool? showSuccess = false;

  bool? sendingReset = false;

  bool? emailRequiredError = false;

  bool? emailFormatError = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for emailAddress widget.
  FocusNode? emailAddressFocusNode;
  TextEditingController? emailAddressTextController;
  String? Function(BuildContext, String?)? emailAddressTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    emailAddressFocusNode?.dispose();
    emailAddressTextController?.dispose();
  }

  /// Action blocks.
  Future sendResetLink(BuildContext context) async {
    if (sendingReset!) {
      return;
    }
    if ((emailAddressTextController.text.trim()) == '') {
      logFirebaseEvent('sendResetLink_update_page_state');
      emailRequiredError = true;
      updatePage(() {});
      logFirebaseEvent('sendResetLink_update_page_state');
      emailFormatError = false;
      updatePage(() {});
      return;
    }
    if (!((String a0) {
          return a0.trim().contains('@');
        }(emailAddressTextController.text))! ||
        !((String a0) {
          return a0.trim().contains('.');
        }(emailAddressTextController.text))!) {
      logFirebaseEvent('sendResetLink_update_page_state');
      emailRequiredError = false;
      updatePage(() {});
      logFirebaseEvent('sendResetLink_update_page_state');
      emailFormatError = true;
      updatePage(() {});
      return;
    }
    logFirebaseEvent('sendResetLink_update_page_state');
    emailRequiredError = false;
    updatePage(() {});
    logFirebaseEvent('sendResetLink_update_page_state');
    emailFormatError = false;
    updatePage(() {});
    logFirebaseEvent('sendResetLink_update_page_state');
    sendingReset = true;
    updatePage(() {});
    logFirebaseEvent('sendResetLink_custom_action');
    await actions.openSupportLink(
      context,
      'https://opticsuit.com/my-account/lost-password/',
    );
    logFirebaseEvent('sendResetLink_update_page_state');
    sendingReset = false;
    updatePage(() {});
    logFirebaseEvent('sendResetLink_update_page_state');
    showSuccess = true;
    updatePage(() {});
  }

  Future resendResetLink(BuildContext context) async {
    if (sendingReset!) {
      return;
    }
    logFirebaseEvent('resendResetLink_update_page_state');
    sendingReset = true;
    updatePage(() {});
    logFirebaseEvent('resendResetLink_update_page_state');
    sendingReset = false;
    updatePage(() {});
    logFirebaseEvent('resendResetLink_show_snack_bar');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Reset link sent again',
          style: TextStyle(),
        ),
        duration: Duration(milliseconds: 4000),
      ),
    );
  }
}
