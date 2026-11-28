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
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'return_request_sheet_model.dart';
export 'return_request_sheet_model.dart';

/// DSL component ReturnRequestSheet
class ReturnRequestSheetWidget extends StatefulWidget {
  const ReturnRequestSheetWidget({
    super.key,
    this.order,
  });

  final WooOrderStruct? order;

  @override
  State<ReturnRequestSheetWidget> createState() =>
      _ReturnRequestSheetWidgetState();
}

class _ReturnRequestSheetWidgetState extends State<ReturnRequestSheetWidget> {
  late ReturnRequestSheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ReturnRequestSheetModel());

    _model.returnDetailsInputTextController ??= TextEditingController();
    _model.returnDetailsInputFocusNode ??= FocusNode();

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
            Text(
              'Return / Exchange',
              style: FlutterFlowTheme.of(context).titleMedium.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).titleMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleMedium.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).primaryText,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).titleMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleMedium.fontStyle,
                  ),
            ),
            FlutterFlowDropDown<String>(
              controller: _model.returnTypeInputValueController ??=
                  FormFieldController<String>(
                _model.returnTypeInputValue ??= 'return',
              ),
              options: List<String>.from(['return', 'exchange']),
              optionLabels: ['Return', 'Exchange'],
              onChanged: (val) =>
                  safeSetState(() => _model.returnTypeInputValue = val),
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
              labelText: 'Request type',
              labelTextStyle: TextStyle(),
            ),
            Builder(
              builder: (context) {
                final item = widget!.order?.items?.toList() ?? [];

                return ListView.separated(
                  padding: EdgeInsets.zero,
                  primary: false,
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: item.length,
                  separatorBuilder: (_, __) => SizedBox(height: 8.0),
                  itemBuilder: (context, itemIndex) {
                    final itemItem = item[itemIndex];
                    return Visibility(
                      visible: itemItem.returnEligible,
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment:
                            (FFMainAxisAlignment.start).flutterValue,
                        crossAxisAlignment:
                            (FFCrossAxisAlignment.center).flutterValue,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          CachedNetworkImage(
                            fadeInDuration: Duration(milliseconds: 500),
                            fadeOutDuration: Duration(milliseconds: 500),
                            imageUrl: itemItem.image,
                            width: 56.0,
                            height: 56.0,
                            fit: BoxFit.cover,
                          ),
                          Expanded(
                            child: Text(
                              itemItem.name,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ].divide(SizedBox(width: 12.0)),
                      ),
                    );
                  },
                );
              },
            ),
            FlutterFlowDropDown<String>(
              controller: _model.returnReasonInputValueController ??=
                  FormFieldController<String>(null),
              options: [
                'Changed my mind',
                'Size or fit issue',
                'Damaged',
                'Wrong item',
                'Other'
              ],
              onChanged: (val) =>
                  safeSetState(() => _model.returnReasonInputValue = val),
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
              hintText: 'Select a reason',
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
              labelText: 'Reason',
              labelTextStyle: TextStyle(),
            ),
            FlutterFlowCheckboxGroup(
              options: functions
                  .wooEligibleReturnItemOptions(widget!.order!)
                  .toList(),
              onChanged: (val) =>
                  safeSetState(() => _model.eligibleItemsValues = val),
              controller: _model.eligibleItemsValueController ??=
                  FormFieldController<List<String>>(
                List.from(functions.wooDefaultEligibleReturnItemSelection(
                        widget!.order!) ??
                    []),
              ),
              activeColor: FlutterFlowTheme.of(context).primary,
              checkColor: FlutterFlowTheme.of(context).primaryBackground,
              checkboxBorderColor: FlutterFlowTheme.of(context).secondaryText,
              textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).primaryText,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
              itemPadding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 8.0),
              checkboxBorderRadius: BorderRadius.circular(4.0),
              initialized: _model.eligibleItemsValues != null,
            ),
            TextFormField(
              controller: _model.returnDetailsInputTextController,
              focusNode: _model.returnDetailsInputFocusNode,
              obscureText: false,
              decoration: InputDecoration(
                labelText: 'Details',
                hintText: 'Add details',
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
              validator: _model.returnDetailsInputTextControllerValidator
                  .asValidator(context),
            ),
            Text(
              'Items must be unused and in original packaging. Refunds and exchanges are processed after we inspect the item.',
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
                          'RETURN_REQUEST_SHEET_COMP_Button_ON_TAP');
                      var _shouldSetState = false;
                      if (widget!.order!.id <= 0) {
                        logFirebaseEvent('Button_show_snack_bar');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'This order could not be identified. Reopen the order and try again.',
                              style: TextStyle(),
                            ),
                            duration: Duration(milliseconds: 4000),
                          ),
                        );
                        if (_shouldSetState) safeSetState(() {});
                        return;
                      }
                      if (!(_model.eligibleItemsValues != null &&
                              (_model.eligibleItemsValues)!.isNotEmpty) ||
                          ((_model.eligibleItemsValues!).toList().isEmpty)!) {
                        logFirebaseEvent('Button_show_snack_bar');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Select at least one eligible item.',
                              style: TextStyle(),
                            ),
                            duration: Duration(milliseconds: 4000),
                          ),
                        );
                        if (_shouldSetState) safeSetState(() {});
                        return;
                      }
                      if (!functions.hasWooReturnItemIds(
                          _model.eligibleItemsValues?.toList())) {
                        logFirebaseEvent('Button_show_snack_bar');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'The selected item could not be identified. Select it again.',
                              style: TextStyle(),
                            ),
                            duration: Duration(milliseconds: 4000),
                          ),
                        );
                        if (_shouldSetState) safeSetState(() {});
                        return;
                      }
                      if ((_model.returnReasonInputValue == null ||
                              _model.returnReasonInputValue == '') ||
                          (_model.returnReasonInputValue == '')) {
                        logFirebaseEvent('Button_show_snack_bar');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Select a reason for your request.',
                              style: TextStyle(),
                            ),
                            duration: Duration(milliseconds: 4000),
                          ),
                        );
                        if (_shouldSetState) safeSetState(() {});
                        return;
                      }
                      if ((_model.returnDetailsInputTextController.text
                              .trim()) ==
                          '') {
                        logFirebaseEvent('Button_show_snack_bar');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Add details about your request.',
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
                      _model.returnJwt = await actions.getWooJwt(
                        context,
                      );
                      _shouldSetState = true;
                      if ((_model.returnJwt == null ||
                              _model.returnJwt == '') ||
                          (_model.returnJwt == '')) {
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
                      logFirebaseEvent('Button_show_snack_bar');
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            functions.wooReturnDebugSummary(
                                widget!.order!.id,
                                functions
                                    .wooReturnItemIds(
                                        _model.eligibleItemsValues?.toList())
                                    .toList()),
                            style: TextStyle(),
                          ),
                          duration: Duration(milliseconds: 4000),
                        ),
                      );
                      logFirebaseEvent('Button_backend_call');
                      _model.returnResponse = await ReturnRequestCall.call(
                        token: _model.returnJwt,
                        orderId: widget!.order?.id,
                        type: _model.returnTypeInputValue == 'exchange'
                            ? 'exchange'
                            : 'return',
                        itemIdsList: functions.wooReturnItemIds(
                            _model.eligibleItemsValues?.toList()),
                        reason: _model.returnReasonInputValue,
                        details:
                            _model.returnDetailsInputTextController.text.trim(),
                      );

                      _shouldSetState = true;
                      if ((_model.returnResponse?.succeeded ?? true)) {
                        logFirebaseEvent('Button_update_component_state');
                        _model.submitting = false;
                        safeSetState(() {});
                        if ((_model.returnResponse?.succeeded ?? true) &&
                            (ReturnRequestCall.success(
                                  (_model.returnResponse?.jsonBody ?? ''),
                                ) ==
                                true)) {
                          logFirebaseEvent('Button_show_snack_bar');
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                (ReturnRequestCall.message(
                                                  (_model.returnResponse
                                                          ?.jsonBody ??
                                                      ''),
                                                ) !=
                                                null &&
                                            ReturnRequestCall.message(
                                                  (_model.returnResponse
                                                          ?.jsonBody ??
                                                      ''),
                                                ) !=
                                                '') &&
                                        (ReturnRequestCall.message(
                                              (_model.returnResponse
                                                      ?.jsonBody ??
                                                  ''),
                                            ) !=
                                            '')
                                    ? ReturnRequestCall.message(
                                        (_model.returnResponse?.jsonBody ?? ''),
                                      )!
                                    : 'Request submitted.',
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
                                (ReturnRequestCall.message(
                                                  (_model.returnResponse
                                                          ?.jsonBody ??
                                                      ''),
                                                ) !=
                                                null &&
                                            ReturnRequestCall.message(
                                                  (_model.returnResponse
                                                          ?.jsonBody ??
                                                      ''),
                                                ) !=
                                                '') &&
                                        (ReturnRequestCall.message(
                                              (_model.returnResponse
                                                      ?.jsonBody ??
                                                  ''),
                                            ) !=
                                            '')
                                    ? ReturnRequestCall.message(
                                        (_model.returnResponse?.jsonBody ?? ''),
                                      )!
                                    : 'Could not submit request',
                                style: TextStyle(),
                              ),
                              duration: Duration(milliseconds: 4000),
                              backgroundColor:
                                  FlutterFlowTheme.of(context).error,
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
                              'Could not submit your request. Check your connection and try again.',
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
                logFirebaseEvent('RETURN_REQUEST_SHEET_COMP_Button_ON_TAP');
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
