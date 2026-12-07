import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'change_password_model.dart';
export 'change_password_model.dart';

/// DSL page ChangePassword
class ChangePasswordWidget extends StatefulWidget {
  const ChangePasswordWidget({super.key});

  static String routeName = 'ChangePassword';
  static String routePath = 'change-password';

  @override
  State<ChangePasswordWidget> createState() => _ChangePasswordWidgetState();
}

class _ChangePasswordWidgetState extends State<ChangePasswordWidget> {
  late ChangePasswordModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChangePasswordModel());
    _model.setOnUpdate(onUpdate: () => safeSetState(() {}));

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'ChangePassword'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('CHANGE_PASSWORD_ChangePassword_ON_INIT_S');
      logFirebaseEvent('ChangePassword_custom_action');
      _model.passwordChangeJwt = await actions.getWooJwt(
        context,
      );
      logFirebaseEvent('ChangePassword_update_page_state');
      _model.savedJwt = _model.passwordChangeJwt;
      safeSetState(() {});
      if ((FFAppState().wooCustomerEmail == '') && (_model.savedJwt != '')) {
        logFirebaseEvent('ChangePassword_backend_call');
        _model.changePasswordProfile = await WooGetProfileCall.call(
          token: _model.savedJwt,
        );

        if ((_model.changePasswordProfile?.succeeded ?? true)) {
          if (((_model.changePasswordProfile?.statusCode ?? 200) == 200 &&
              (WooGetProfileCall.success(
                    (_model.changePasswordProfile?.jsonBody ?? ''),
                  )!) ==
                  true)!) {
            logFirebaseEvent('ChangePassword_update_app_state');
            FFAppState().wooCustomerEmail = ((dynamic a0) {
              return (a0 ?? '').trim();
            }(WooGetProfileCall.email(
              (_model.changePasswordProfile?.jsonBody ?? ''),
            )))!;
            safeSetState(() {});
          }
        }
      }
    });

    _model.currentPasswordTextController ??= TextEditingController();
    _model.currentPasswordFocusNode ??= FocusNode();

    _model.newPasswordTextController ??= TextEditingController();
    _model.newPasswordFocusNode ??= FocusNode();

    _model.confirmNewPasswordTextController ??= TextEditingController();
    _model.confirmNewPasswordFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            buttonSize: 44.0,
            fillColor: Colors.transparent,
            icon: Icon(
              Icons.arrow_back,
              color: Color(0xFF0F172A),
              size: 24.0,
            ),
            onPressed: () async {
              logFirebaseEvent('CHANGE_PASSWORD_PAGE_IconButton_ON_TAP');
              logFirebaseEvent('IconButton_navigate_back');
              context.safePop();
            },
          ),
          title: Text(
            'Change Password',
            style: TextStyle(
              color: Color(0xFF0F172A),
              fontWeight: FontWeight.w600,
              fontSize: 17.0,
            ),
          ),
          actions: [],
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(0),
            child: Container(
              height: 1.0,
              decoration: BoxDecoration(
                color: Color(0xFFE3E7EE),
              ),
            ),
          ),
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              primary: false,
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xFFE8EEFB),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(14.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment:
                            (FFMainAxisAlignment.start).flutterValue,
                        crossAxisAlignment:
                            (FFCrossAxisAlignment.center).flutterValue,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Container(
                            width: 40.0,
                            height: 40.0,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Icon(
                              Icons.lock_outline,
                              color: Color(0xFF1E3A8A),
                              size: 20.0,
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(
                              'Your new password will also work on the Optic Suit website.',
                              style: TextStyle(
                                color: Color(0xFF1E3A8A),
                                fontSize: 13.0,
                                height: 1.3,
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 12.0)),
                      ),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.stretch).flutterValue,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        'Current Password',
                        style: TextStyle(
                          color: Color(0xFF0F172A),
                          fontWeight: FontWeight.w600,
                          fontSize: 13.0,
                        ),
                      ),
                      TextFormField(
                        controller: _model.currentPasswordTextController,
                        focusNode: _model.currentPasswordFocusNode,
                        onChanged: (_) => EasyDebounce.debounce(
                          '_model.currentPasswordTextController',
                          Duration(milliseconds: 2000),
                          () async {
                            logFirebaseEvent(
                                'CHANGE_PASSWORD_currentPassword_ON_TEXTF');
                            logFirebaseEvent(
                                'currentPassword_update_page_state');
                            _model.currentPasswordError = '';
                            safeSetState(() {});
                          },
                        ),
                        obscureText: !_model.currentPasswordVisibility,
                        decoration: InputDecoration(
                          hintText: 'Enter current password',
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: _model.currentPasswordError != ''
                                  ? Color(0xFFB91C1C)
                                  : Colors.transparent,
                              width: (_model.currentPasswordError != '' ? 1 : 0)
                                  .toDouble(),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: (_model.currentPasswordError != '' ? 1 : 0)
                                  .toDouble(),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: (_model.currentPasswordError != '' ? 1 : 0)
                                  .toDouble(),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: (_model.currentPasswordError != '' ? 1 : 0)
                                  .toDouble(),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          filled: true,
                          fillColor: Color(0xFFF2F4F8),
                          contentPadding: EdgeInsetsDirectional.fromSTEB(
                              14.0, 14.0, 14.0, 14.0),
                          suffixIcon: InkWell(
                            onTap: () async {
                              await ffTogglePasswordVisibility(
                                _model.currentPasswordFocusNode,
                                _model.currentPasswordTextController,
                                () => safeSetState(() =>
                                    _model.currentPasswordVisibility =
                                        !_model.currentPasswordVisibility),
                              );
                            },
                            focusNode: _model
                                .currentPasswordPasswordVisibilityFocusNode
                              ..skipTraversal = !(false),
                            child: Icon(
                              _model.currentPasswordVisibility
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              size: 22,
                            ),
                          ),
                        ),
                        style: FlutterFlowTheme.of(context).labelLarge.override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontStyle,
                              ),
                              color: Color(0xFF0F172A),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                        cursorColor: Color(0xFF1E3A8A),
                        validator: _model.currentPasswordTextControllerValidator
                            .asValidator(context),
                      ),
                      if (_model.currentPasswordError != '')
                        Text(
                          _model.currentPasswordError!,
                          style:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFFB91C1C),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                        ),
                    ].divide(SizedBox(height: 6.0)),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.stretch).flutterValue,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        'New Password',
                        style: TextStyle(
                          color: Color(0xFF0F172A),
                          fontWeight: FontWeight.w600,
                          fontSize: 13.0,
                        ),
                      ),
                      TextFormField(
                        controller: _model.newPasswordTextController,
                        focusNode: _model.newPasswordFocusNode,
                        onChanged: (_) => EasyDebounce.debounce(
                          '_model.newPasswordTextController',
                          Duration(milliseconds: 2000),
                          () async {
                            logFirebaseEvent(
                                'CHANGE_PASSWORD_newPassword_ON_TEXTFIELD');
                            logFirebaseEvent('newPassword_update_page_state');
                            _model.newPasswordError = '';
                            safeSetState(() {});
                            logFirebaseEvent('newPassword_update_page_state');
                            _model.confirmPasswordError = '';
                            safeSetState(() {});
                          },
                        ),
                        obscureText: !_model.newPasswordVisibility,
                        decoration: InputDecoration(
                          hintText: 'Enter new password',
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: _model.newPasswordError != ''
                                  ? Color(0xFFB91C1C)
                                  : Colors.transparent,
                              width: (_model.newPasswordError != '' ? 1 : 0)
                                  .toDouble(),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: (_model.newPasswordError != '' ? 1 : 0)
                                  .toDouble(),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: (_model.newPasswordError != '' ? 1 : 0)
                                  .toDouble(),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: (_model.newPasswordError != '' ? 1 : 0)
                                  .toDouble(),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          filled: true,
                          fillColor: Color(0xFFF2F4F8),
                          contentPadding: EdgeInsetsDirectional.fromSTEB(
                              14.0, 14.0, 14.0, 14.0),
                          suffixIcon: InkWell(
                            onTap: () async {
                              await ffTogglePasswordVisibility(
                                _model.newPasswordFocusNode,
                                _model.newPasswordTextController,
                                () => safeSetState(() =>
                                    _model.newPasswordVisibility =
                                        !_model.newPasswordVisibility),
                              );
                            },
                            focusNode:
                                _model.newPasswordPasswordVisibilityFocusNode
                                  ..skipTraversal = !(false),
                            child: Icon(
                              _model.newPasswordVisibility
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              size: 22,
                            ),
                          ),
                        ),
                        style: FlutterFlowTheme.of(context).labelLarge.override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontStyle,
                              ),
                              color: Color(0xFF0F172A),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                        cursorColor: Color(0xFF1E3A8A),
                        validator: _model.newPasswordTextControllerValidator
                            .asValidator(context),
                      ),
                      if (_model.newPasswordError != '')
                        Text(
                          _model.newPasswordError!,
                          style:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFFB91C1C),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                        ),
                      Text(
                        'Minimum 10 characters',
                        style:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF5B6475),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                      ),
                    ].divide(SizedBox(height: 6.0)),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.stretch).flutterValue,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        'Confirm New Password',
                        style: TextStyle(
                          color: Color(0xFF0F172A),
                          fontWeight: FontWeight.w600,
                          fontSize: 13.0,
                        ),
                      ),
                      TextFormField(
                        controller: _model.confirmNewPasswordTextController,
                        focusNode: _model.confirmNewPasswordFocusNode,
                        onChanged: (_) => EasyDebounce.debounce(
                          '_model.confirmNewPasswordTextController',
                          Duration(milliseconds: 2000),
                          () async {
                            logFirebaseEvent(
                                'CHANGE_PASSWORD_confirmNewPassword_ON_TE');
                            logFirebaseEvent(
                                'confirmNewPassword_update_page_state');
                            _model.confirmPasswordError = '';
                            safeSetState(() {});
                          },
                        ),
                        obscureText: !_model.confirmNewPasswordVisibility,
                        decoration: InputDecoration(
                          hintText: 'Re-enter new password',
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: _model.confirmPasswordError != ''
                                  ? Color(0xFFB91C1C)
                                  : Colors.transparent,
                              width: (_model.confirmPasswordError != '' ? 1 : 0)
                                  .toDouble(),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: (_model.confirmPasswordError != '' ? 1 : 0)
                                  .toDouble(),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: (_model.confirmPasswordError != '' ? 1 : 0)
                                  .toDouble(),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color(0x00000000),
                              width: (_model.confirmPasswordError != '' ? 1 : 0)
                                  .toDouble(),
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          filled: true,
                          fillColor: Color(0xFFF2F4F8),
                          contentPadding: EdgeInsetsDirectional.fromSTEB(
                              14.0, 14.0, 14.0, 14.0),
                          suffixIcon: InkWell(
                            onTap: () async {
                              await ffTogglePasswordVisibility(
                                _model.confirmNewPasswordFocusNode,
                                _model.confirmNewPasswordTextController,
                                () => safeSetState(() =>
                                    _model.confirmNewPasswordVisibility =
                                        !_model.confirmNewPasswordVisibility),
                              );
                            },
                            focusNode: _model
                                .confirmNewPasswordPasswordVisibilityFocusNode
                              ..skipTraversal = !(false),
                            child: Icon(
                              _model.confirmNewPasswordVisibility
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              size: 22,
                            ),
                          ),
                        ),
                        style: FlutterFlowTheme.of(context).labelLarge.override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontStyle,
                              ),
                              color: Color(0xFF0F172A),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                        cursorColor: Color(0xFF1E3A8A),
                        validator: _model
                            .confirmNewPasswordTextControllerValidator
                            .asValidator(context),
                      ),
                      if (_model.confirmPasswordError != '')
                        Text(
                          _model.confirmPasswordError!,
                          style:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFFB91C1C),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                        ),
                    ].divide(SizedBox(height: 6.0)),
                  ),
                  FFButtonWidget(
                    onPressed: _model.updatingPassword!
                        ? null
                        : () async {
                            logFirebaseEvent(
                                'CHANGE_PASSWORD_PAGE_Button_ON_TAP');
                            if (!_model.updatingPassword!) {
                              logFirebaseEvent('Button_action_block');
                              await _model.submitPasswordChange(context);
                            }
                          },
                    text: 'Update Password',
                    options: FFButtonOptions(
                      width: double.infinity,
                      height: 48.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: Color(0xFF1E3A8A),
                      textStyle: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15.0,
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    showLoadingIndicator: _model.updatingPassword!,
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      logFirebaseEvent('CHANGE_PASSWORD_PAGE_Text_ON_TAP');
                      logFirebaseEvent('Text_navigate_to');

                      context.pushNamed(ForgotPasswordWidget.routeName);
                    },
                    child: Text(
                      'Forgot your password?',
                      textAlign: TextAlign.center,
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                            color: Color(0xFF1E3A8A),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                    ),
                  ),
                ].divide(SizedBox(height: 20.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
