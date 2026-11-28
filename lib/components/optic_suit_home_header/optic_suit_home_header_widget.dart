import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'optic_suit_home_header_model.dart';
export 'optic_suit_home_header_model.dart';

/// DSL component OpticSuitHomeHeader
class OpticSuitHomeHeaderWidget extends StatefulWidget {
  const OpticSuitHomeHeaderWidget({super.key});

  @override
  State<OpticSuitHomeHeaderWidget> createState() =>
      _OpticSuitHomeHeaderWidgetState();
}

class _OpticSuitHomeHeaderWidgetState extends State<OpticSuitHomeHeaderWidget> {
  late OpticSuitHomeHeaderModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OpticSuitHomeHeaderModel());

    _model.opticSuitHeaderSearchTextController ??= TextEditingController();
    _model.opticSuitHeaderSearchFocusNode ??= FocusNode();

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
      width: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).primaryBackground,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
        crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
        textBaseline: TextBaseline.alphabetic,
        children: [
          InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              logFirebaseEvent('OPTIC_SUIT_HOME_HEADER_Container_ON_TAP');
              logFirebaseEvent('Container_navigate_to');

              context.pushNamed(SavedAddressWidget.routeName);
            },
            child: Container(
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(18.0, 10.0, 18.0, 10.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                  crossAxisAlignment:
                      (FFCrossAxisAlignment.center).flutterValue,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 19.0,
                    ),
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment:
                            (FFMainAxisAlignment.start).flutterValue,
                        crossAxisAlignment:
                            (FFCrossAxisAlignment.start).flutterValue,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            'Deliver to',
                            style: FlutterFlowTheme.of(context)
                                .labelSmall
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .fontStyle,
                                ),
                          ),
                          Text(
                            'Alex Morgan',
                            maxLines: 1,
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
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ].divide(SizedBox(height: 2.0)),
                      ),
                    ),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 21.0,
                    ),
                  ].divide(SizedBox(width: 10.0)),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(18.0, 4.0, 12.0, 14.0),
            child: Row(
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
                    logFirebaseEvent('OPTIC_SUIT_HOME_HEADER_Container_ON_TAP');
                    logFirebaseEvent('Container_navigate_to');

                    context.pushNamed(OpticSuitNewHomePageWidget.routeName);
                  },
                  child: Container(
                    width: 54.0,
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.asset(
                        'assets/images/logo_optic.png',
                        width: 284.4,
                        height: 30.29,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      logFirebaseEvent(
                          'OPTIC_SUIT_HOME_HEADER_Container_ON_TAP');
                      logFirebaseEvent('Container_navigate_to');

                      context.pushNamed(ShopWidget.routeName);
                    },
                    child: Container(
                      height: 44.0,
                      decoration: BoxDecoration(
                        color: Color(0xFFF9FAFB),
                        borderRadius: BorderRadius.circular(12.0),
                        border: Border.all(
                          color: FlutterFlowTheme.of(context).lensBorder,
                          width: 1.0,
                        ),
                      ),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(11.0, 0.0, 8.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Icon(
                              Icons.search_rounded,
                              color: FlutterFlowTheme.of(context).secondaryText,
                              size: 20.0,
                            ),
                            Expanded(
                              child: TextFormField(
                                controller:
                                    _model.opticSuitHeaderSearchTextController,
                                focusNode:
                                    _model.opticSuitHeaderSearchFocusNode,
                                obscureText: false,
                                decoration: InputDecoration(
                                  hintText:
                                      'Search frames, sunglasses, brands...',
                                  hintStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  errorBorder: InputBorder.none,
                                  focusedErrorBorder: InputBorder.none,
                                  contentPadding:
                                      EdgeInsetsDirectional.fromSTEB(
                                          8.0, 10.0, 4.0, 10.0),
                                ),
                                style: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                                validator: _model
                                    .opticSuitHeaderSearchTextControllerValidator
                                    .asValidator(context),
                              ),
                            ),
                          ].divide(SizedBox(width: 2.0)),
                        ),
                      ),
                    ),
                  ),
                ),
                FlutterFlowIconButton(
                  buttonSize: 38.0,
                  icon: Icon(
                    Icons.notifications_none_rounded,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 23.0,
                  ),
                  onPressed: () async {
                    logFirebaseEvent(
                        'OPTIC_SUIT_HOME_HEADER_IconButton_ON_TAP');
                    logFirebaseEvent('IconButton_navigate_to');

                    context.pushNamed(NotificationsWidget.routeName);
                  },
                ),
                FlutterFlowIconButton(
                  buttonSize: 38.0,
                  icon: Icon(
                    Icons.favorite_border_rounded,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 23.0,
                  ),
                  onPressed: () async {
                    logFirebaseEvent(
                        'OPTIC_SUIT_HOME_HEADER_IconButton_ON_TAP');
                    logFirebaseEvent('IconButton_navigate_to');

                    context.pushNamed(WishlistPageWidget.routeName);
                  },
                ),
                FlutterFlowIconButton(
                  buttonSize: 38.0,
                  icon: Icon(
                    Icons.person_outline_rounded,
                    color: FlutterFlowTheme.of(context).primaryText,
                    size: 23.0,
                  ),
                  onPressed: () async {
                    logFirebaseEvent(
                        'OPTIC_SUIT_HOME_HEADER_IconButton_ON_TAP');
                    logFirebaseEvent('IconButton_navigate_to');

                    context.pushNamed(ProfileWidget.routeName);
                  },
                ),
              ].divide(SizedBox(width: 6.0)),
            ),
          ),
        ],
      ),
    );
  }
}
