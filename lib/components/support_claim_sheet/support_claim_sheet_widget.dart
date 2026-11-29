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
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'support_claim_sheet_model.dart';
export 'support_claim_sheet_model.dart';

/// DSL component SupportClaimSheet
class SupportClaimSheetWidget extends StatefulWidget {
  const SupportClaimSheetWidget({
    super.key,
    this.orderId,
  });

  final int? orderId;

  @override
  State<SupportClaimSheetWidget> createState() =>
      _SupportClaimSheetWidgetState();
}

class _SupportClaimSheetWidgetState extends State<SupportClaimSheetWidget> {
  late SupportClaimSheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SupportClaimSheetModel());

    _model.claimDetailsInputTextController ??= TextEditingController();
    _model.claimDetailsInputFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
          crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
              crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: FlutterFlowIconButton(
                    buttonSize: 44.0,
                    icon: Icon(
                      Icons.arrow_back,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 24.0,
                    ),
                    onPressed: () async {
                      logFirebaseEvent('SUPPORT_CLAIM_SHEET_IconButton_ON_TAP');
                      logFirebaseEvent('IconButton_navigate_back');
                      context.pop();
                    },
                  ),
                ),
                Text(
                  'Need help with this order?',
                  style: FlutterFlowTheme.of(context).titleMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .titleMedium
                              .fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).primaryText,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).titleMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleMedium.fontStyle,
                      ),
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
            FlutterFlowDropDown<String>(
              controller: _model.claimTypeInputValueController ??=
                  FormFieldController<String>(null),
              options: List<String>.from([
                'damaged',
                'defective',
                'wrong_product',
                'incorrect_prescription'
              ]),
              optionLabels: [
                'Damaged',
                'Defective',
                'Wrong product delivered',
                'Incorrect prescription'
              ],
              onChanged: (val) =>
                  safeSetState(() => _model.claimTypeInputValue = val),
              textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
              hintText: 'Select a claim type',
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                color: FlutterFlowTheme.of(context).secondaryText,
                size: 24.0,
              ),
              fillColor: FlutterFlowTheme.of(context).secondaryBackground,
              elevation: 2.0,
              borderColor: FlutterFlowTheme.of(context).alternate,
              borderWidth: 1.0,
              borderRadius: 8.0,
              margin: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
              hidesUnderline: true,
              isOverButton: false,
              isSearchable: false,
              isMultiSelect: false,
              labelText: 'Claim type',
              labelTextStyle: TextStyle(),
            ),
            TextFormField(
              controller: _model.claimDetailsInputTextController,
              focusNode: _model.claimDetailsInputFocusNode,
              obscureText: false,
              decoration: InputDecoration(
                labelText: 'Details',
                hintText: 'Describe the issue',
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0x00000000),
                    width: 1.0,
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(4.0),
                    topRight: Radius.circular(4.0),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0x00000000),
                    width: 1.0,
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(4.0),
                    topRight: Radius.circular(4.0),
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0x00000000),
                    width: 1.0,
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(4.0),
                    topRight: Radius.circular(4.0),
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0x00000000),
                    width: 1.0,
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(4.0),
                    topRight: Radius.circular(4.0),
                  ),
                ),
                filled: true,
              ),
              style: TextStyle(),
              maxLines: 5,
              maxLength: 500,
              keyboardType: (FFKeyboardType.multiline).flutterValue,
              validator: _model.claimDetailsInputTextControllerValidator
                  .asValidator(context),
            ),
            Text(
              'Our team will contact you to verify, and may ask for photos or your prescription.',
              style: FlutterFlowTheme.of(context).bodySmall.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).bodySmall.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodySmall.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).secondaryText,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).bodySmall.fontWeight,
                    fontStyle: FlutterFlowTheme.of(context).bodySmall.fontStyle,
                  ),
            ),
            FFButtonWidget(
              onPressed: _model.submitting!
                  ? null
                  : () async {
                      logFirebaseEvent(
                          'SUPPORT_CLAIM_SHEET_COMP_Button_ON_TAP');
                      var _shouldSetState = false;
                      if (_model.claimTypeInputValue == '') {
                        logFirebaseEvent('Button_show_snack_bar');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Select a claim type.',
                              style: TextStyle(),
                            ),
                            duration: Duration(milliseconds: 4000),
                          ),
                        );
                        if (_shouldSetState) safeSetState(() {});
                        return;
                      }
                      logFirebaseEvent('Button_update_component_state');
                      _model.submitting = true;
                      safeSetState(() {});
                      logFirebaseEvent('Button_custom_action');
                      _model.claimJwt = await actions.getWooJwt(
                        context,
                      );
                      _shouldSetState = true;
                      if ((_model.claimJwt == null || _model.claimJwt == '') ||
                          (_model.claimJwt == '')) {
                        logFirebaseEvent('Button_update_component_state');
                        _model.submitting = false;
                        safeSetState(() {});
                        logFirebaseEvent('Button_show_snack_bar');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Your session has expired. Sign in again to continue.',
                              style: TextStyle(),
                            ),
                            duration: Duration(milliseconds: 4000),
                          ),
                        );
                        if (_shouldSetState) safeSetState(() {});
                        return;
                      }
                      logFirebaseEvent('Button_backend_call');
                      _model.claimResponse = await SupportClaimCall.call(
                        token: _model.claimJwt,
                        orderId: widget!.orderId,
                        claimType: _model.claimTypeInputValue,
                        details:
                            _model.claimDetailsInputTextController.text.trim(),
                      );

                      _shouldSetState = true;
                      if ((_model.claimResponse?.succeeded ?? true)) {
                        logFirebaseEvent('Button_update_component_state');
                        _model.submitting = false;
                        safeSetState(() {});
                        if (((int a0, int a1, bool a2) {
                          return (a0 ?? 0) >= 200 &&
                              (a1 ?? 0) < 300 &&
                              a2 == true;
                        }(
                            (_model.claimResponse?.statusCode ?? 200),
                            (_model.claimResponse?.statusCode ?? 200),
                            SupportClaimCall.success(
                              (_model.claimResponse?.jsonBody ?? ''),
                            )!))!) {
                          logFirebaseEvent('Button_show_snack_bar');
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                SupportClaimCall.message(
                                              (_model.claimResponse?.jsonBody ??
                                                  ''),
                                            ) !=
                                            null &&
                                        SupportClaimCall.message(
                                              (_model.claimResponse?.jsonBody ??
                                                  ''),
                                            ) !=
                                            ''
                                    ? SupportClaimCall.message(
                                        (_model.claimResponse?.jsonBody ?? ''),
                                      )!
                                    : 'Claim submitted.',
                                style: TextStyle(),
                              ),
                              duration: Duration(milliseconds: 4000),
                            ),
                          );
                          logFirebaseEvent('Button_navigate_back');
                          context.pop();
                        } else {
                          logFirebaseEvent('Button_show_snack_bar');
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                SupportClaimCall.message(
                                              (_model.claimResponse?.jsonBody ??
                                                  ''),
                                            ) !=
                                            null &&
                                        SupportClaimCall.message(
                                              (_model.claimResponse?.jsonBody ??
                                                  ''),
                                            ) !=
                                            ''
                                    ? SupportClaimCall.message(
                                        (_model.claimResponse?.jsonBody ?? ''),
                                      )!
                                    : 'Request failed.',
                                style: TextStyle(),
                              ),
                              duration: Duration(milliseconds: 4000),
                            ),
                          );
                        }
                      } else {
                        logFirebaseEvent('Button_update_component_state');
                        _model.submitting = false;
                        safeSetState(() {});
                        logFirebaseEvent('Button_show_snack_bar');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              SupportClaimCall.message(
                                            (_model.claimResponse?.jsonBody ??
                                                ''),
                                          ) !=
                                          null &&
                                      SupportClaimCall.message(
                                            (_model.claimResponse?.jsonBody ??
                                                ''),
                                          ) !=
                                          ''
                                  ? SupportClaimCall.message(
                                      (_model.claimResponse?.jsonBody ?? ''),
                                    )!
                                  : 'Request failed.',
                              style: TextStyle(),
                            ),
                            duration: Duration(milliseconds: 4000),
                          ),
                        );
                      }

                      if (_shouldSetState) safeSetState(() {});
                    },
              text: 'Submit',
              options: FFButtonOptions(
                width: double.infinity,
                height: 52.0,
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                color: FlutterFlowTheme.of(context).primary,
                textStyle: TextStyle(
                  color: FlutterFlowTheme.of(context).primaryText,
                ),
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            FFButtonWidget(
              onPressed: () async {
                logFirebaseEvent('SUPPORT_CLAIM_SHEET_COMP_Button_ON_TAP');
                logFirebaseEvent('Button_navigate_back');
                context.pop();
              },
              text: 'Close',
              options: FFButtonOptions(
                width: double.infinity,
                height: 48.0,
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                iconPadding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                color: FlutterFlowTheme.of(context).primary,
                textStyle: TextStyle(
                  color: FlutterFlowTheme.of(context).primaryText,
                ),
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          ].divide(SizedBox(height: 12.0)),
        ),
      ),
    );
  }
}
