import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'splash_model.dart';
export 'splash_model.dart';

class SplashWidget extends StatefulWidget {
  const SplashWidget({super.key});

  static String routeName = 'Splash';
  static String routePath = 'splash';

  @override
  State<SplashWidget> createState() => _SplashWidgetState();
}

class _SplashWidgetState extends State<SplashWidget> {
  late SplashModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SplashModel());
    _model.setOnUpdate(onUpdate: () => safeSetState(() {}));

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'Splash'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('SPLASH_PAGE_Splash_ON_INIT_STATE');
      logFirebaseEvent('Splash_custom_action');
      _model.startupCartToken = await actions.initializeCartToken(
        context,
      );
      if ((_model.startupCartToken != null && _model.startupCartToken != '') &&
          (_model.startupCartToken != '')) {
        logFirebaseEvent('Splash_update_app_state');
        FFAppState().cartToken = _model.startupCartToken!;
        safeSetState(() {});
      }
      logFirebaseEvent('Splash_custom_action');
      _model.startupWooJwt = await actions.getWooJwt(
        context,
      );
      if (_model.startupWooJwt == '') {
        logFirebaseEvent('Splash_update_page_state');
        _model.checkingLogin = false;
        safeSetState(() {});
      } else {
        logFirebaseEvent('Splash_backend_call');
        _model.startupWooProfile = await WooGetProfileCall.call(
          token: _model.startupWooJwt,
        );

        if ((_model.startupWooProfile?.succeeded ?? true)) {
          if (((_model.startupWooProfile?.statusCode ?? 200) == 401 ||
              (_model.startupWooProfile?.statusCode ?? 200) == 403)!) {
            logFirebaseEvent('Splash_action_block');
            await _model.clearInvalidStartupJwt(context);
          } else {
            if (((int a0, int a1, bool a2) {
              return (a0 ?? 0) >= 200 && (a1 ?? 0) < 300 && a2 == true;
            }(
                (_model.startupWooProfile?.statusCode ?? 200),
                (_model.startupWooProfile?.statusCode ?? 200),
                WooGetProfileCall.success(
                  (_model.startupWooProfile?.jsonBody ?? ''),
                )!))!) {
              if (FFAppState().profileFullName == '') {
                logFirebaseEvent('Splash_update_app_state');
                FFAppState().profileFullName = !(((dynamic a0) {
                          return (a0 ?? '').trim();
                        }(WooGetProfileCall.fullName(
                          (_model.startupWooProfile?.jsonBody ?? ''),
                        ))) ==
                        '')
                    ? (WooGetProfileCall.fullName(
                        (_model.startupWooProfile?.jsonBody ?? ''),
                      ).trim())!
                    : ((dynamic a0, dynamic a1) {
                        return '${a0 ?? ''} ${a1 ?? ''}'.trim();
                      }(
                        WooGetProfileCall.firstName(
                          (_model.startupWooProfile?.jsonBody ?? ''),
                        ),
                        WooGetProfileCall.lastName(
                          (_model.startupWooProfile?.jsonBody ?? ''),
                        )))!;
                safeSetState(() {});
              }
              if (FFAppState().wooCustomerEmail == '') {
                logFirebaseEvent('Splash_update_app_state');
                FFAppState().wooCustomerEmail = ((dynamic a0) {
                  return (a0 ?? '').trim();
                }(WooGetProfileCall.email(
                  (_model.startupWooProfile?.jsonBody ?? ''),
                )))!;
                safeSetState(() {});
              }
              if (FFAppState().profilePhoneInternational == '') {
                logFirebaseEvent('Splash_update_app_state');
                FFAppState().profilePhoneInternational = ((dynamic a0) {
                  return (a0 ?? '').trim();
                }(WooGetProfileCall.billingPhone(
                  (_model.startupWooProfile?.jsonBody ?? ''),
                )))!;
                safeSetState(() {});
              }
            }
            logFirebaseEvent('Splash_custom_action');
            await actions.navigateStackTo(
              context,
              '/optic-suit-home-header',
            );
          }
        } else {
          if (((_model.startupWooProfile?.statusCode ?? 200) == 401 ||
              (_model.startupWooProfile?.statusCode ?? 200) == 403)!) {
            logFirebaseEvent('Splash_action_block');
            await _model.clearInvalidStartupJwt(context);
          } else {
            logFirebaseEvent('Splash_custom_action');
            await actions.navigateStackTo(
              context,
              '/optic-suit-home-header',
            );
          }
        }
      }
    });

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
        backgroundColor: Color(0xFFF8FAFC),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(24.0, 20.0, 24.0, 12.0),
                    child: SingleChildScrollView(
                      primary: false,
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment:
                            (FFCrossAxisAlignment.stretch).flutterValue,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Container(
                            width: 260.0,
                            height: 122.0,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                fit: BoxFit.contain,
                                image: Image.asset(
                                  'assets/images/logo_optic.png',
                                ).image,
                              ),
                              borderRadius: BorderRadius.circular(32.0),
                              shape: BoxShape.rectangle,
                            ),
                          ),
                          if (_model.checkingLogin ?? true)
                            CircularPercentIndicator(
                              percent: 0.0,
                              radius: 10.0,
                              lineWidth: 2.0,
                              animation: false,
                              animateFromLastPercent: true,
                            ),
                          if (!_model.checkingLogin!)
                            Text(
                              'SEE BETTER, LOOK SMARTER',
                              style: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    color:
                                        FlutterFlowTheme.of(context).lensBlue,
                                    letterSpacing: 1.4,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                            ),
                          if (!_model.checkingLogin!)
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20.0),
                              child: Container(
                                width: double.infinity,
                                height: 190.0,
                                decoration: BoxDecoration(
                                  color: Color(0xFFEAF0FF),
                                  borderRadius: BorderRadius.circular(20.0),
                                ),
                                child: Image.asset(
                                  'assets/images/ba825f2f-039d-481b-9ee9-e72e57521edd.png',
                                  width: double.infinity,
                                  height: 190.0,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          if (!_model.checkingLogin!)
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  4.0, 0.0, 4.0, 0.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    (FFMainAxisAlignment.start).flutterValue,
                                crossAxisAlignment:
                                    (FFCrossAxisAlignment.stretch).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Text(
                                    'Find Your Perfect Look',
                                    textAlign: TextAlign.center,
                                    style: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .headlineSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineSmall
                                                    .fontStyle,
                                          ),
                                          color: Color(0xFF1F3A87),
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .headlineSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .headlineSmall
                                                  .fontStyle,
                                        ),
                                  ),
                                  Text(
                                    'Discover premium eyewear, stylish frames and contact lenses.',
                                    textAlign: TextAlign.center,
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.normal,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.normal,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ].divide(SizedBox(height: 8.0)),
                              ),
                            ),
                        ].divide(SizedBox(height: 20.0)),
                      ),
                    ),
                  ),
                ),
              ),
              if (!_model.checkingLogin!)
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      if (!_model.checkingLogin!)
                        FFButtonWidget(
                          onPressed: () async {
                            logFirebaseEvent(
                                'SPLASH_PAGE_GET_STARTED_BTN_ON_TAP');
                            logFirebaseEvent('Button_haptic_feedback');
                            HapticFeedback.lightImpact();
                            if (FFAppState().onboardingSeen) {
                              logFirebaseEvent('Button_navigate_to');

                              context.pushNamed(SignInWidget.routeName);
                            } else {
                              logFirebaseEvent('Button_navigate_to');

                              context.pushNamed(
                                  OnboardingSlideshowWidget.routeName);
                            }
                          },
                          text: 'Get Started',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 54.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Color(0xFF1F3A87),
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .primaryBackground,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                            elevation: 0.0,
                            borderSide: BorderSide(
                              color: Colors.transparent,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ),
                      if (!_model.checkingLogin!)
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            logFirebaseEvent(
                                'SPLASH_PAGE_Column_9mc7ub12_ON_TAP');
                            logFirebaseEvent('Column_navigate_to');

                            context.pushNamed(SignInWidget.routeName);
                          },
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 14.0, 0.0, 10.0),
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'SPLASH_PAGE_RichText_rwkrfli2_ON_TAP');
                                    logFirebaseEvent('RichText_navigate_to');

                                    context.pushNamed(SignInWidget.routeName);
                                  },
                                  child: RichText(
                                    textScaler:
                                        MediaQuery.of(context).textScaler,
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: 'Already a member?  ',
                                          style: FlutterFlowTheme.of(context)
                                              .bodySmall
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodySmall
                                                          .fontStyle,
                                                ),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                        ),
                                        TextSpan(
                                          text: 'Sign In',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.inter(
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                                decoration:
                                                    TextDecoration.underline,
                                              ),
                                        )
                                      ],
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
