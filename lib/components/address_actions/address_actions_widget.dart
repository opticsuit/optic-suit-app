import '/backend/api_requests/api_calls.dart';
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
import 'address_actions_model.dart';
export 'address_actions_model.dart';

/// DSL component AddressActions
class AddressActionsWidget extends StatefulWidget {
  const AddressActionsWidget({
    super.key,
    this.addressId,
    this.address,
  });

  final String? addressId;
  final AddressDataStruct? address;

  @override
  State<AddressActionsWidget> createState() => _AddressActionsWidgetState();
}

class _AddressActionsWidgetState extends State<AddressActionsWidget> {
  late AddressActionsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AddressActionsModel());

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
        color: Colors.white,
      ),
      child: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
          crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
          textBaseline: TextBaseline.alphabetic,
          children: [
            InkWell(
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                logFirebaseEvent('ADDRESS_ACTIONS_COMP_Container_ON_TAP');
                logFirebaseEvent('Container_bottom_sheet');
                Navigator.pop(context);
                logFirebaseEvent('Container_navigate_to');

                context.pushNamed(
                  AddNewAddressNewWidget.routeName,
                  queryParameters: {
                    'address': serializeParam(
                      widget!.address,
                      ParamType.DataStruct,
                    ),
                    'addressId': serializeParam(
                      widget!.addressId,
                      ParamType.String,
                    ),
                  }.withoutNulls,
                );
              },
              child: Container(
                height: 48.0,
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                  crossAxisAlignment:
                      (FFCrossAxisAlignment.center).flutterValue,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Icon(
                      Icons.edit_outlined,
                      color: FlutterFlowTheme.of(context).lensInk,
                      size: 20.0,
                    ),
                    Text(
                      'Edit',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).lensInk,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ].divide(SizedBox(width: 12.0)),
                ),
              ),
            ),
            InkWell(
              splashColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                logFirebaseEvent('ADDRESS_ACTIONS_COMP_Container_ON_TAP');
                var _shouldSetState = false;
                logFirebaseEvent('Container_alert_dialog');
                var confirmDialogResponse = await showDialog<bool>(
                      context: context,
                      builder: (alertDialogContext) {
                        return AlertDialog(
                          title: Text('Delete address?'),
                          content: Text(
                              'This will delete your saved shipping address.'),
                          actions: [
                            TextButton(
                              onPressed: () =>
                                  Navigator.pop(alertDialogContext, false),
                              child: Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () =>
                                  Navigator.pop(alertDialogContext, true),
                              child: Text('Delete'),
                            ),
                          ],
                        );
                      },
                    ) ??
                    false;
                if (confirmDialogResponse) {
                  logFirebaseEvent('Container_bottom_sheet');
                  Navigator.pop(context);
                  if (_model.deleting!) {
                    if (_shouldSetState) safeSetState(() {});
                    return;
                  }
                  logFirebaseEvent('Container_update_component_state');
                  _model.deleting = true;
                  safeSetState(() {});
                  logFirebaseEvent('Container_custom_action');
                  _model.deleteAddressJwtResult = await actions.getWooJwt(
                    context,
                  );
                  _shouldSetState = true;
                  if ((_model.deleteAddressJwtResult == null ||
                          _model.deleteAddressJwtResult == '') ||
                      (_model.deleteAddressJwtResult == '')) {
                    logFirebaseEvent('Container_update_component_state');
                    _model.deleting = false;
                    safeSetState(() {});
                    logFirebaseEvent('Container_show_snack_bar');
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Your session has expired. Sign in again.',
                          style: TextStyle(),
                        ),
                        duration: Duration(milliseconds: 4000),
                      ),
                    );
                    if (_shouldSetState) safeSetState(() {});
                    return;
                  }
                  logFirebaseEvent('Container_backend_call');
                  _model.deleteShippingAddressDslRes0 =
                      await DeleteShippingAddressCall.call(
                    token: _model.deleteAddressJwtResult,
                  );

                  _shouldSetState = true;
                  if ((_model.deleteShippingAddressDslRes0?.succeeded ??
                      true)) {
                    logFirebaseEvent('Container_update_component_state');
                    _model.deleting = false;
                    safeSetState(() {});
                    if (((int a0, int a1, bool a2) {
                      return (a0 ?? 0) >= 200 && (a1 ?? 0) < 300 && a2 == true;
                    }(
                        (_model.deleteShippingAddressDslRes0?.statusCode ??
                            200),
                        (_model.deleteShippingAddressDslRes0?.statusCode ??
                            200),
                        DeleteShippingAddressCall.success(
                          (_model.deleteShippingAddressDslRes0?.jsonBody ?? ''),
                        )!))!) {
                      logFirebaseEvent('Container_update_app_state');
                      FFAppState().addresses = [];
                      safeSetState(() {});
                      logFirebaseEvent('Container_update_app_state');
                      FFAppState().selectedAddressId = '';
                      safeSetState(() {});
                      logFirebaseEvent('Container_show_snack_bar');
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Address deleted successfully',
                            style: TextStyle(),
                          ),
                          duration: Duration(milliseconds: 4000),
                        ),
                      );
                      logFirebaseEvent('Container_navigate_to');

                      context.pushNamed(SavedAddressWidget.routeName);
                    } else {
                      logFirebaseEvent('Container_show_snack_bar');
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            !(((String a0) {
                                      return (a0 ?? '').trim();
                                    }(DeleteShippingAddressCall.message(
                                      (_model.deleteShippingAddressDslRes0
                                              ?.jsonBody ??
                                          ''),
                                    )!)) ==
                                    '')
                                ? 'Delete failed (HTTP ${(_model.deleteShippingAddressDslRes0?.statusCode ?? 200).toString()}): ${DeleteShippingAddressCall.message(
                                    (_model.deleteShippingAddressDslRes0
                                            ?.jsonBody ??
                                        ''),
                                  )}'
                                : 'Delete failed (HTTP ${(_model.deleteShippingAddressDslRes0?.statusCode ?? 200).toString()}): ${(_model.deleteShippingAddressDslRes0?.bodyText ?? '')}',
                            style: TextStyle(),
                          ),
                          duration: Duration(milliseconds: 4000),
                        ),
                      );
                    }
                  } else {
                    logFirebaseEvent('Container_update_component_state');
                    _model.deleting = false;
                    safeSetState(() {});
                    logFirebaseEvent('Container_show_snack_bar');
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Unable to delete address. Check your connection and try again.',
                          style: TextStyle(),
                        ),
                        duration: Duration(milliseconds: 4000),
                      ),
                    );
                  }
                }
                if (_shouldSetState) safeSetState(() {});
              },
              child: Container(
                height: 48.0,
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                  crossAxisAlignment:
                      (FFCrossAxisAlignment.center).flutterValue,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Icon(
                      Icons.delete_outline,
                      color: FlutterFlowTheme.of(context).error,
                      size: 20.0,
                    ),
                    Text(
                      'Delete',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).error,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ].divide(SizedBox(width: 12.0)),
                ),
              ),
            ),
          ].divide(SizedBox(height: 12.0)),
        ),
      ),
    );
  }
}
