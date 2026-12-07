import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/components/custom_appbar_widget.dart';
import '/components/title_with_subtitle/title_with_subtitle_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'edit_profile_model.dart';
export 'edit_profile_model.dart';

class EditProfileWidget extends StatefulWidget {
  const EditProfileWidget({super.key});

  static String routeName = 'EditProfile';
  static String routePath = 'edit-profile';

  @override
  State<EditProfileWidget> createState() => _EditProfileWidgetState();
}

class _EditProfileWidgetState extends State<EditProfileWidget> {
  late EditProfileModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditProfileModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'EditProfile'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('EDIT_PROFILE_EditProfile_ON_INIT_STATE');
      logFirebaseEvent('EditProfile_custom_action');
      _model.editProfileSessionToken = await actions.getWooJwt(
        context,
      );
      if ((_model.editProfileSessionToken == null ||
              _model.editProfileSessionToken == '') ||
          (_model.editProfileSessionToken == '')) {
        logFirebaseEvent('EditProfile_navigate_to');
        if (Navigator.of(context).canPop()) {
          context.pop();
        }
        context.pushNamed(SignInWidget.routeName);

        return;
      }
      if ((FFAppState().profileFullName == '') ||
          (FFAppState().wooCustomerEmail == '')) {
        logFirebaseEvent('EditProfile_backend_call');
        _model.wooGetProfileDslRes0 = await WooGetProfileCall.call(
          token: _model.editProfileSessionToken,
        );

        if ((_model.wooGetProfileDslRes0?.succeeded ?? true)) {
          if (((_model.wooGetProfileDslRes0?.statusCode ?? 200) == 200 &&
              (WooGetProfileCall.success(
                    (_model.wooGetProfileDslRes0?.jsonBody ?? ''),
                  )!) ==
                  true)!) {
            logFirebaseEvent('EditProfile_update_app_state');
            FFAppState().profileFullName = ((dynamic a0) {
              return (a0 ?? '').trim();
            }(WooGetProfileCall.fullName(
              (_model.wooGetProfileDslRes0?.jsonBody ?? ''),
            )))!;
            safeSetState(() {});
            if (FFAppState().profileFullName == '') {
              logFirebaseEvent('EditProfile_update_app_state');
              FFAppState().profileFullName = ((dynamic a0, dynamic a1) {
                return '${a0 ?? ''} ${a1 ?? ''}'.trim();
              }(
                  WooGetProfileCall.firstName(
                    (_model.wooGetProfileDslRes0?.jsonBody ?? ''),
                  ),
                  WooGetProfileCall.lastName(
                    (_model.wooGetProfileDslRes0?.jsonBody ?? ''),
                  )))!;
              safeSetState(() {});
            }
            logFirebaseEvent('EditProfile_update_app_state');
            FFAppState().wooCustomerEmail = ((dynamic a0) {
              return (a0 ?? '').trim();
            }(WooGetProfileCall.email(
              (_model.wooGetProfileDslRes0?.jsonBody ?? ''),
            )))!;
            safeSetState(() {});
            logFirebaseEvent('EditProfile_set_form_field');
            safeSetState(() {
              _model.fullNameTextController?.text =
                  FFAppState().profileFullName;
            });
          }
        }
      }
    });

    _model.fullNameTextController ??=
        TextEditingController(text: FFAppState().profileFullName);
    _model.fullNameFocusNode ??= FocusNode();

    _model.emailAddressTextController ??=
        TextEditingController(text: FFAppState().wooCustomerEmail);
    _model.emailAddressFocusNode ??= FocusNode();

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
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Padding(
              padding: EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      logFirebaseEvent(
                          'EDIT_PROFILE_Container_or1jni5i_ON_TAP');
                      logFirebaseEvent('customAppbar_navigate_back');
                      context.safePop();
                    },
                    child: wrapWithModel(
                      model: _model.customAppbarModel,
                      updateCallback: () => safeSetState(() {}),
                      child: CustomAppbarWidget(
                        backButton: true,
                        actionButton: true,
                        actionButtonText: 'Save',
                        actionButtonAction: () async {
                          logFirebaseEvent(
                              'EDIT_PROFILE_Container_or1jni5i_CALLBACK');
                          var _shouldSetState = false;
                          logFirebaseEvent('customAppbar_custom_action');
                          _model.editProfileSaveToken = await actions.getWooJwt(
                            context,
                          );
                          _shouldSetState = true;
                          if ((_model.editProfileSaveToken == null ||
                                  _model.editProfileSaveToken == '') ||
                              (_model.editProfileSaveToken == '')) {
                            logFirebaseEvent('customAppbar_show_snack_bar');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Your session has expired. Sign in again to save your profile.',
                                  style: TextStyle(),
                                ),
                                duration: Duration(milliseconds: 4000),
                              ),
                            );
                            logFirebaseEvent('customAppbar_navigate_to');
                            if (Navigator.of(context).canPop()) {
                              context.pop();
                            }
                            context.pushNamed(SignInWidget.routeName);

                            if (_shouldSetState) safeSetState(() {});
                            return;
                          }
                          logFirebaseEvent('customAppbar_backend_call');
                          _model.wooUpdateProfileDslRes0 =
                              await WooUpdateProfileCall.call(
                            dateOfBirth: '',
                            token: _model.editProfileSaveToken,
                            fullName: _model.fullNameTextController.text.trim(),
                            email: (String a0) {
                              return a0 ?? '';
                            }(FFAppState().wooCustomerEmail),
                            billingPhone:
                                functions.normalizeProfilePhone(((String a0) {
                              return a0 ?? '';
                            }(FFAppState().profilePhoneInternational))!),
                          );

                          _shouldSetState = true;
                          if ((_model.wooUpdateProfileDslRes0?.succeeded ??
                              true)) {
                            if (((_model.wooUpdateProfileDslRes0?.statusCode ??
                                        200) ==
                                    200 &&
                                (WooUpdateProfileCall.success(
                                      (_model.wooUpdateProfileDslRes0
                                              ?.jsonBody ??
                                          ''),
                                    )!) ==
                                    true)!) {
                              logFirebaseEvent('customAppbar_update_app_state');
                              FFAppState().profileFullName =
                                  (_model.fullNameTextController.text.trim())!;
                              safeSetState(() {});
                              logFirebaseEvent('customAppbar_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Profile updated',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              logFirebaseEvent(
                                  'customAppbar_update_page_state');
                              _model.unsavedChanges = false;
                              safeSetState(() {});
                            } else {
                              logFirebaseEvent('customAppbar_show_snack_bar');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Unable to update your profile. Please try again.',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                            }
                          } else {
                            logFirebaseEvent('customAppbar_show_snack_bar');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Unable to update your profile. Please try again.',
                                  style: TextStyle(),
                                ),
                                duration: Duration(milliseconds: 4000),
                              ),
                            );
                          }

                          if (_shouldSetState) safeSetState(() {});
                        },
                        optionsButtonAction: () async {},
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 0.0),
                    child: Text(
                      'Edit Profile',
                      style: FlutterFlowTheme.of(context).displaySmall.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .displaySmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .displaySmall
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .displaySmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .displaySmall
                                .fontStyle,
                          ),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 18.0, 0.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 4.0),
                              child: Text(
                                'Full Name',
                                style: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyLarge
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyLarge
                                          .fontStyle,
                                    ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 4.0, 0.0, 0.0),
                              child: TextFormField(
                                controller: _model.fullNameTextController,
                                focusNode: _model.fullNameFocusNode,
                                onChanged: (_) => EasyDebounce.debounce(
                                  '_model.fullNameTextController',
                                  Duration(milliseconds: 2000),
                                  () async {
                                    logFirebaseEvent(
                                        'EDIT_PROFILE_fullName_ON_TEXTFIELD_CHANG');
                                    logFirebaseEvent(
                                        'fullName_update_page_state');
                                    _model.unsavedChanges = true;
                                    safeSetState(() {});
                                  },
                                ),
                                autofocus: false,
                                autofillHints: [AutofillHints.name],
                                textCapitalization: TextCapitalization.words,
                                textInputAction: TextInputAction.next,
                                obscureText: false,
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context).error,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: FlutterFlowTheme.of(context).error,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  filled: true,
                                  fillColor: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      fontSize: 16.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                      lineHeight: 1.0,
                                    ),
                                minLines: 1,
                                cursorColor:
                                    FlutterFlowTheme.of(context).primary,
                                validator: _model
                                    .fullNameTextControllerValidator
                                    .asValidator(context),
                                inputFormatters: [
                                  if (!isAndroid && !isiOS)
                                    TextInputFormatter.withFunction(
                                        (oldValue, newValue) {
                                      return TextEditingValue(
                                        selection: newValue.selection,
                                        text: newValue.text.toCapitalization(
                                            TextCapitalization.words),
                                      );
                                    }),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  wrapWithModel(
                    model: _model.titleWithSubtitleModel1,
                    updateCallback: () => safeSetState(() {}),
                    child: TitleWithSubtitleWidget(
                      title: 'Reset Password',
                      subtitle:
                          'Recieve a link via email to reset your password.',
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent(
                            'EDIT_PROFILE_RESET_PASSWORD_BTN_ON_TAP');
                        logFirebaseEvent('Button_auth');
                        if (_model.emailAddressTextController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Email required!',
                              ),
                            ),
                          );
                          return;
                        }
                        await authManager.resetPassword(
                          email: _model.emailAddressTextController.text,
                          context: context,
                        );
                      },
                      text: 'Reset Password',
                      options: FFButtonOptions(
                        width: double.infinity,
                        height: 50.0,
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: Color(0xFF173177),
                        textStyle:
                            FlutterFlowTheme.of(context).bodyMedium.override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .primaryBackground,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                        elevation: 0.0,
                        borderSide: BorderSide(
                          color: Colors.transparent,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                    ),
                  ),
                  wrapWithModel(
                    model: _model.titleWithSubtitleModel2,
                    updateCallback: () => safeSetState(() {}),
                    child: TitleWithSubtitleWidget(
                      title: 'Delete Account',
                      subtitle: 'The data from your account will be deleted.',
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 48.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent(
                            'EDIT_PROFILE_DELETE_ACCOUNT_BTN_ON_TAP');
                        logFirebaseEvent('Button_auth');
                        await authManager.deleteUser(context);
                        logFirebaseEvent('Button_navigate_to');

                        context.goNamed(
                          SplashWidget.routeName,
                          extra: <String, dynamic>{
                            '__transition_info__': TransitionInfo(
                              hasTransition: true,
                              transitionType: PageTransitionType.fade,
                              duration: Duration(milliseconds: 0),
                            ),
                          },
                        );
                      },
                      text: 'Delete Account',
                      options: FFButtonOptions(
                        width: double.infinity,
                        height: 50.0,
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: Color(0xFFFFD4D4),
                        textStyle:
                            FlutterFlowTheme.of(context).bodyMedium.override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: Color(0xFFB74D4D),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                        elevation: 0.0,
                        borderSide: BorderSide(
                          color: Colors.transparent,
                          width: 1.0,
                        ),
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                    ),
                  ),
                  TextFormField(
                    controller: _model.emailAddressTextController,
                    focusNode: _model.emailAddressFocusNode,
                    autofocus: false,
                    textCapitalization: TextCapitalization.words,
                    readOnly: true,
                    obscureText: false,
                    decoration: InputDecoration(
                      isDense: true,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primaryBackground,
                          fontSize: 1.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                          lineHeight: 1.0,
                        ),
                    minLines: 1,
                    validator: _model.emailAddressTextControllerValidator
                        .asValidator(context),
                    inputFormatters: [
                      if (!isAndroid && !isiOS)
                        TextInputFormatter.withFunction((oldValue, newValue) {
                          return TextEditingValue(
                            selection: newValue.selection,
                            text: newValue.text
                                .toCapitalization(TextCapitalization.words),
                          );
                        }),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
