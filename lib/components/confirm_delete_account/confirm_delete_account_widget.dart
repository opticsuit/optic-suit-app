import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'confirm_delete_account_model.dart';
export 'confirm_delete_account_model.dart';

/// DSL component ConfirmDeleteAccount
class ConfirmDeleteAccountWidget extends StatefulWidget {
  const ConfirmDeleteAccountWidget({super.key});

  @override
  State<ConfirmDeleteAccountWidget> createState() =>
      _ConfirmDeleteAccountWidgetState();
}

class _ConfirmDeleteAccountWidgetState
    extends State<ConfirmDeleteAccountWidget> {
  late ConfirmDeleteAccountModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ConfirmDeleteAccountModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
          crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              'Delete account?',
              style: FlutterFlowTheme.of(context).titleMedium.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).titleMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleMedium.fontStyle,
                    ),
                    color: Color(0xFF1F2937),
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).titleMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleMedium.fontStyle,
                  ),
            ),
            Text(
              'Your account, saved addresses and order history will be permanently deleted. This cannot be undone.',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    color: Color(0xFF4B5563),
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
            ),
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
              crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Expanded(
                  child: FFButtonWidget(
                    onPressed: () async {
                      logFirebaseEvent('CONFIRM_DELETE_ACCOUNT_Button_ON_TAP');
                      logFirebaseEvent('Button_dismiss_dialog');
                      Navigator.pop(context);
                    },
                    text: 'Cancel',
                    options: FFButtonOptions(
                      height: 48.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: Color(0xFFF3F4F6),
                      textStyle: TextStyle(
                        color: Color(0xFF1F2937),
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
                Expanded(
                  child: FFButtonWidget(
                    onPressed: () async {
                      logFirebaseEvent('CONFIRM_DELETE_ACCOUNT_Button_ON_TAP');
                      logFirebaseEvent('Button_dismiss_dialog');
                      Navigator.pop(context);
                      logFirebaseEvent('Button_custom_action');
                      await actions.openSupportLink(
                        context,
                        'mailto:support@opticsuit.com?subject=Account%20deletion%20request&body=Please%20delete%20my%20Optic%20Suit%20account.%20Email%3A%20${FFAppState().wooCustomerEmail}',
                      );
                      logFirebaseEvent('Button_custom_action');
                      _model.deleteAccountJwtCleared =
                          await actions.clearWooJwt(
                        context,
                      );
                      if (_model.deleteAccountJwtCleared!) {
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().cartToken = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().profileFullName = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().wooCustomerEmail = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().profilePhoneInternational = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().addresses = [];
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedAddressId = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().addressPhoneInternational = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().addressPhoneCountryCode = '+91';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().addressPhoneValid = false;
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().saveAddressError = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().userDiet = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().userAllergens = [];
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().userIngredientDislikes = [];
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().wishlistProductIds = [];
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().profileAvatar = 'male';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedLensProductId = 0;
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedLensBrand = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedLensType = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedLensPackage = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedLensRegularPrice = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedLensOfferPrice = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedPrescriptionMethod = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedPrescriptionRightSphere = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedPrescriptionLeftSphere = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedPrescriptionRightCylinder = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedPrescriptionLeftCylinder = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedPrescriptionAcknowledged = false;
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedPrescriptionUrl = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedPrescriptionRightAxis = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedPrescriptionLeftAxis = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedPrescriptionRightAdd = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedPrescriptionLeftAdd = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_update_app_state');
                        FFAppState().selectedPrescriptionPd = '';
                        safeSetState(() {});
                        logFirebaseEvent('Button_show_snack_bar');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Your deletion request has been sent. We will delete your account within 7 days.',
                              style: TextStyle(),
                            ),
                            duration: Duration(milliseconds: 4000),
                          ),
                        );
                        logFirebaseEvent('Button_navigate_to');
                        if (Navigator.of(context).canPop()) {
                          context.pop();
                        }
                        context.pushNamed(SignInWidget.routeName);
                      } else {
                        logFirebaseEvent('Button_show_snack_bar');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Unable to securely clear your session. Please try again.',
                              style: TextStyle(),
                            ),
                            duration: Duration(milliseconds: 4000),
                          ),
                        );
                      }

                      safeSetState(() {});
                    },
                    text: 'Delete',
                    options: FFButtonOptions(
                      height: 48.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: Color(0xFFDC2626),
                      textStyle: TextStyle(
                        color: Colors.white,
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
              ].divide(SizedBox(width: 12.0)),
            ),
          ].divide(SizedBox(height: 16.0)),
        ),
      ),
    );
  }
}
