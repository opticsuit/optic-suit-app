import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'change_password_widget.dart' show ChangePasswordWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ChangePasswordModel extends FlutterFlowModel<ChangePasswordWidget> {
  ///  Local state fields for this page.

  bool? updatingPassword = false;

  String? currentPasswordError = '';

  String? newPasswordError = '';

  String? confirmPasswordError = '';

  String? savedJwt = '';

  String? updatedJwt = '';

  String? verifiedLoginToken = '';

  String? newLoginToken = '';

  int? updatedUserId = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - getWooJwt] action in ChangePassword widget.
  String? passwordChangeJwt;
  // Stores action output result for [Backend Call - API (WooGetProfile)] action in ChangePassword widget.
  ApiCallResponse? changePasswordProfile;
  // State field(s) for currentPassword widget.
  late FocusNode currentPasswordPasswordVisibilityFocusNode;
  FocusNode? currentPasswordFocusNode;
  TextEditingController? currentPasswordTextController;
  late bool currentPasswordVisibility;
  String? Function(BuildContext, String?)?
      currentPasswordTextControllerValidator;
  // State field(s) for newPassword widget.
  late FocusNode newPasswordPasswordVisibilityFocusNode;
  FocusNode? newPasswordFocusNode;
  TextEditingController? newPasswordTextController;
  late bool newPasswordVisibility;
  String? Function(BuildContext, String?)? newPasswordTextControllerValidator;
  // State field(s) for confirmNewPassword widget.
  late FocusNode confirmNewPasswordPasswordVisibilityFocusNode;
  FocusNode? confirmNewPasswordFocusNode;
  TextEditingController? confirmNewPasswordTextController;
  late bool confirmNewPasswordVisibility;
  String? Function(BuildContext, String?)?
      confirmNewPasswordTextControllerValidator;

  @override
  void initState(BuildContext context) {
    currentPasswordPasswordVisibilityFocusNode = FocusNode();
    currentPasswordVisibility = false;
    newPasswordPasswordVisibilityFocusNode = FocusNode();
    newPasswordVisibility = false;
    confirmNewPasswordPasswordVisibilityFocusNode = FocusNode();
    confirmNewPasswordVisibility = false;
  }

  @override
  void dispose() {
    currentPasswordFocusNode?.dispose();
    currentPasswordTextController?.dispose();
    currentPasswordPasswordVisibilityFocusNode.dispose();
    newPasswordFocusNode?.dispose();
    newPasswordTextController?.dispose();
    newPasswordPasswordVisibilityFocusNode.dispose();
    confirmNewPasswordFocusNode?.dispose();
    confirmNewPasswordTextController?.dispose();
    confirmNewPasswordPasswordVisibilityFocusNode.dispose();
  }

  /// Action blocks.
  Future storeUpdatedPasswordToken(BuildContext context) async {
    bool? updatedPasswordJwtStored;

    logFirebaseEvent('storeUpdatedPasswordToken_custom_action');
    updatedPasswordJwtStored = await actions.storeWooJwt(
      context,
      updatedJwt,
    );
    if (!updatedPasswordJwtStored!) {
      logFirebaseEvent('storeUpdatedPasswordToken_update_page_st');
      updatingPassword = false;
      updatePage(() {});
      logFirebaseEvent('storeUpdatedPasswordToken_show_snack_bar');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not update password. Please try again.',
            style: TextStyle(),
          ),
          duration: Duration(milliseconds: 4000),
        ),
      );
    } else {
      logFirebaseEvent('storeUpdatedPasswordToken_update_page_st');
      updatingPassword = false;
      updatePage(() {});
      logFirebaseEvent('storeUpdatedPasswordToken_show_snack_bar');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Password updated successfully',
            style: TextStyle(),
          ),
          duration: Duration(milliseconds: 4000),
        ),
      );
      logFirebaseEvent('storeUpdatedPasswordToken_navigate_back');
      context.pop();
    }
  }

  Future submitPasswordChange(BuildContext context) async {
    ApiCallResponse? verifyCurrentPassword;
    ApiCallResponse? passwordUpdateResponse2;
    ApiCallResponse? loginWithNewPassword2;

    logFirebaseEvent('submitPasswordChange_update_page_state');
    currentPasswordError = '';
    updatePage(() {});
    logFirebaseEvent('submitPasswordChange_update_page_state');
    newPasswordError = '';
    updatePage(() {});
    logFirebaseEvent('submitPasswordChange_update_page_state');
    confirmPasswordError = '';
    updatePage(() {});
    if (currentPasswordTextController.text == null ||
        currentPasswordTextController.text == '') {
      logFirebaseEvent('submitPasswordChange_update_page_state');
      currentPasswordError = 'This field is required';
      updatePage(() {});
    }
    if (newPasswordTextController.text == null ||
        newPasswordTextController.text == '') {
      logFirebaseEvent('submitPasswordChange_update_page_state');
      newPasswordError = 'This field is required';
      updatePage(() {});
    } else if ((newPasswordTextController.text.length)! < 10) {
      logFirebaseEvent('submitPasswordChange_update_page_state');
      newPasswordError = 'Minimum 10 characters';
      updatePage(() {});
    }

    if (confirmNewPasswordTextController.text == null ||
        confirmNewPasswordTextController.text == '') {
      logFirebaseEvent('submitPasswordChange_update_page_state');
      confirmPasswordError = 'This field is required';
      updatePage(() {});
    } else if (confirmNewPasswordTextController.text !=
        newPasswordTextController.text) {
      logFirebaseEvent('submitPasswordChange_update_page_state');
      confirmPasswordError = 'Passwords do not match';
      updatePage(() {});
    }

    if ((newPasswordTextController.text != null &&
            newPasswordTextController.text != '') &&
        (currentPasswordTextController.text != null &&
            currentPasswordTextController.text != '') &&
        (newPasswordTextController.text ==
            currentPasswordTextController.text)) {
      logFirebaseEvent('submitPasswordChange_update_page_state');
      newPasswordError = 'New password must be different';
      updatePage(() {});
    }
    if ((currentPasswordError != '') ||
        (newPasswordError != '') ||
        (confirmPasswordError != '')) {
      return;
    }
    logFirebaseEvent('submitPasswordChange_update_page_state');
    updatingPassword = true;
    updatePage(() {});
    logFirebaseEvent('submitPasswordChange_backend_call');
    verifyCurrentPassword = await WooLoginCall.call(
      username: FFAppState().wooCustomerEmail,
      password: currentPasswordTextController.text,
    );

    if ((verifyCurrentPassword?.succeeded ?? true)) {
      logFirebaseEvent('submitPasswordChange_update_page_state');
      verifiedLoginToken = WooLoginCall.token(
        (verifyCurrentPassword?.jsonBody ?? ''),
      );
      updatePage(() {});
      if (verifiedLoginToken != '') {
        logFirebaseEvent('submitPasswordChange_backend_call');
        passwordUpdateResponse2 = await WooUpdatePasswordCall.call(
          token: savedJwt,
          password: newPasswordTextController.text,
        );

        if ((passwordUpdateResponse2?.succeeded ?? true)) {
          logFirebaseEvent('submitPasswordChange_update_page_state');
          updatedUserId = WooUpdatePasswordCall.id(
            (passwordUpdateResponse2?.jsonBody ?? ''),
          );
          updatePage(() {});
          if ((((updatedUserId!) ?? 0) > 0)!) {
            logFirebaseEvent('submitPasswordChange_backend_call');
            loginWithNewPassword2 = await WooLoginCall.call(
              username: FFAppState().wooCustomerEmail,
              password: newPasswordTextController.text,
            );

            if ((loginWithNewPassword2?.succeeded ?? true)) {
              logFirebaseEvent('submitPasswordChange_update_page_state');
              newLoginToken = WooLoginCall.token(
                (loginWithNewPassword2?.jsonBody ?? ''),
              );
              updatePage(() {});
              if (!(newLoginToken == '')) {
                logFirebaseEvent('submitPasswordChange_update_page_state');
                updatedJwt = newLoginToken;
                updatePage(() {});
                logFirebaseEvent('submitPasswordChange_action_block');
                await storeUpdatedPasswordToken(context);
              } else {
                logFirebaseEvent('submitPasswordChange_update_page_state');
                updatingPassword = false;
                updatePage(() {});
                logFirebaseEvent('submitPasswordChange_show_snack_bar');
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Could not update password. Please try again.',
                      style: TextStyle(),
                    ),
                    duration: Duration(milliseconds: 4000),
                  ),
                );
              }
            } else {
              logFirebaseEvent('submitPasswordChange_update_page_state');
              updatingPassword = false;
              updatePage(() {});
              logFirebaseEvent('submitPasswordChange_show_snack_bar');
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Could not update password. Please try again.',
                    style: TextStyle(),
                  ),
                  duration: Duration(milliseconds: 4000),
                ),
              );
            }
          } else {
            logFirebaseEvent('submitPasswordChange_update_page_state');
            updatingPassword = false;
            updatePage(() {});
            logFirebaseEvent('submitPasswordChange_show_snack_bar');
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Could not update password. Please try again.',
                  style: TextStyle(),
                ),
                duration: Duration(milliseconds: 4000),
              ),
            );
          }
        } else {
          logFirebaseEvent('submitPasswordChange_update_page_state');
          updatingPassword = false;
          updatePage(() {});
          logFirebaseEvent('submitPasswordChange_show_snack_bar');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Could not update password. Please try again.',
                style: TextStyle(),
              ),
              duration: Duration(milliseconds: 4000),
            ),
          );
        }
      } else {
        logFirebaseEvent('submitPasswordChange_update_page_state');
        currentPasswordError = 'Current password is incorrect';
        updatePage(() {});
        logFirebaseEvent('submitPasswordChange_update_page_state');
        updatingPassword = false;
        updatePage(() {});
      }
    } else {
      logFirebaseEvent('submitPasswordChange_update_page_state');
      currentPasswordError = 'Current password is incorrect';
      updatePage(() {});
      logFirebaseEvent('submitPasswordChange_update_page_state');
      updatingPassword = false;
      updatePage(() {});
    }
  }
}
