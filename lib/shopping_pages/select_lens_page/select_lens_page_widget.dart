import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'select_lens_page_model.dart';
export 'select_lens_page_model.dart';

/// DSL page SelectLensPage
class SelectLensPageWidget extends StatefulWidget {
  const SelectLensPageWidget({
    super.key,
    this.productId,
    this.brand,
  });

  final int? productId;
  final String? brand;

  static String routeName = 'SelectLensPage';
  static String routePath = 'select-lens';

  @override
  State<SelectLensPageWidget> createState() => _SelectLensPageWidgetState();
}

class _SelectLensPageWidgetState extends State<SelectLensPageWidget> {
  late SelectLensPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SelectLensPageModel());
    _model.setOnUpdate(onUpdate: () => safeSetState(() {}));

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'SelectLensPage'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('SELECT_LENS_SelectLensPage_ON_INIT_STATE');
      logFirebaseEvent('SelectLensPage_update_page_state');
      _model.pricingBrand = functions.opticSuitLensPricingBrand(widget!.brand);
      safeSetState(() {});
      logFirebaseEvent('SelectLensPage_action_block');
      await _model.loadLensPricing(context);
    });

    _model.rightAxisInputTextController ??= TextEditingController();
    _model.rightAxisInputFocusNode ??= FocusNode();

    _model.leftAxisInputTextController ??= TextEditingController();
    _model.leftAxisInputFocusNode ??= FocusNode();

    _model.rightAddInputTextController ??= TextEditingController();
    _model.rightAddInputFocusNode ??= FocusNode();

    _model.leftAddInputTextController ??= TextEditingController();
    _model.leftAddInputFocusNode ??= FocusNode();

    _model.prescriptionPdInputTextController ??= TextEditingController();
    _model.prescriptionPdInputFocusNode ??= FocusNode();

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
        backgroundColor: FlutterFlowTheme.of(context).lensCanvas,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
            crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).lensSurface,
                ),
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 20.0, 14.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.center).flutterValue,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      FlutterFlowIconButton(
                        buttonSize: 44.0,
                        icon: Icon(
                          Icons.chevron_left,
                          color: FlutterFlowTheme.of(context).lensBlue,
                          size: 22.0,
                        ),
                        onPressed: () async {
                          logFirebaseEvent(
                              'SELECT_LENS_PAGE_PAGE_IconButton_ON_TAP');
                          if (_model.currentStep! > 1) {
                            logFirebaseEvent('IconButton_update_page_state');
                            _model.currentStep = _model.currentStep! + -1;
                            safeSetState(() {});
                          } else {
                            logFirebaseEvent('IconButton_navigate_back');
                            context.pop();
                          }
                        },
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
                              'Lens selection',
                              style: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).lensInk,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                            ),
                          ].divide(SizedBox(height: 2.0)),
                        ),
                      ),
                      Icon(
                        Icons.support_agent_rounded,
                        color: FlutterFlowTheme.of(context).lensBlue,
                        size: 22.0,
                      ),
                    ].divide(SizedBox(width: 12.0)),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 18.0, 20.0, 20.0),
                  child: ListView(
                    padding: EdgeInsets.zero,
                    primary: false,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0xFFEFF3FA),
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(20.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment:
                                (FFMainAxisAlignment.start).flutterValue,
                            crossAxisAlignment:
                                (FFCrossAxisAlignment.start).flutterValue,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    (FFMainAxisAlignment.spaceBetween)
                                        .flutterValue,
                                crossAxisAlignment:
                                    (FFCrossAxisAlignment.center).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Text(
                                    'YOUR VISION, YOUR WAY',
                                    style: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .lensBlue,
                                          letterSpacing: 1.5,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                  ),
                                  Icon(
                                    Icons.flare_rounded,
                                    color:
                                        FlutterFlowTheme.of(context).lensBlue,
                                    size: 16.0,
                                  ),
                                ],
                              ),
                              Text(
                                () {
                                  if (_model.currentStep == 1) {
                                    return 'The right lens\nfor every day.';
                                  } else if (_model.currentStep == 2) {
                                    return 'A little extra\nclarity, your way.';
                                  } else {
                                    return 'One last step\nto see clearly.';
                                  }
                                }(),
                                maxLines: 2,
                                style: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .fontStyle,
                                      ),
                                      color:
                                          FlutterFlowTheme.of(context).lensInk,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .fontStyle,
                                    ),
                              ),
                              Text(
                                () {
                                  if (_model.currentStep == 1) {
                                    return 'Choose the lens that fits how you see the world.';
                                  } else if (_model.currentStep == 2) {
                                    return 'Choose the finish that feels right for you.';
                                  } else {
                                    return 'Tell us how you would like to share your prescription.';
                                  }
                                }(),
                                maxLines: 2,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.normal,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .lensMuted,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            ].divide(SizedBox(height: 12.0)),
                          ),
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment:
                            (FFMainAxisAlignment.start).flutterValue,
                        crossAxisAlignment:
                            (FFCrossAxisAlignment.center).flutterValue,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Expanded(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Container(
                                  width: 34.0,
                                  height: 34.0,
                                  decoration: BoxDecoration(
                                    color:
                                        FlutterFlowTheme.of(context).lensBlue,
                                    borderRadius: BorderRadius.circular(17.0),
                                  ),
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Text(
                                    '01',
                                    style: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
                                          color: Colors.white,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        (FFMainAxisAlignment.start)
                                            .flutterValue,
                                    crossAxisAlignment:
                                        (FFCrossAxisAlignment.start)
                                            .flutterValue,
                                    textBaseline: TextBaseline.alphabetic,
                                    children: [
                                      Container(
                                        height: 2.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .lensBlue,
                                        ),
                                      ),
                                      Text(
                                        'Lens type',
                                        style: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .lensInk,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .fontStyle,
                                            ),
                                      ),
                                    ].divide(SizedBox(height: 6.0)),
                                  ),
                                ),
                              ].divide(SizedBox(width: 7.0)),
                            ),
                          ),
                          Expanded(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Container(
                                  width: 34.0,
                                  height: 34.0,
                                  decoration: BoxDecoration(
                                    color: _model.currentStep! >= 2
                                        ? FlutterFlowTheme.of(context).lensBlue
                                        : Color(0xFFE8ECF2),
                                    borderRadius: BorderRadius.circular(17.0),
                                  ),
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Text(
                                    '02',
                                    style: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
                                          color: _model.currentStep! >= 2
                                              ? Colors.white
                                              : FlutterFlowTheme.of(context)
                                                  .lensMuted,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        (FFMainAxisAlignment.start)
                                            .flutterValue,
                                    crossAxisAlignment:
                                        (FFCrossAxisAlignment.start)
                                            .flutterValue,
                                    textBaseline: TextBaseline.alphabetic,
                                    children: [
                                      Container(
                                        height: 2.0,
                                        decoration: BoxDecoration(
                                          color: _model.currentStep! >= 2
                                              ? FlutterFlowTheme.of(context)
                                                  .lensBlue
                                              : FlutterFlowTheme.of(context)
                                                  .lensBorder,
                                        ),
                                      ),
                                      Text(
                                        'Package',
                                        style: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontStyle,
                                              ),
                                              color: _model.currentStep! >= 2
                                                  ? FlutterFlowTheme.of(context)
                                                      .lensInk
                                                  : FlutterFlowTheme.of(context)
                                                      .lensMuted,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .fontStyle,
                                            ),
                                      ),
                                    ].divide(SizedBox(height: 6.0)),
                                  ),
                                ),
                              ].divide(SizedBox(width: 7.0)),
                            ),
                          ),
                          Expanded(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Container(
                                  width: 34.0,
                                  height: 34.0,
                                  decoration: BoxDecoration(
                                    color: _model.currentStep! >= 3
                                        ? FlutterFlowTheme.of(context).lensBlue
                                        : Color(0xFFE8ECF2),
                                    borderRadius: BorderRadius.circular(17.0),
                                  ),
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Text(
                                    '03',
                                    style: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
                                          color: _model.currentStep! >= 3
                                              ? Colors.white
                                              : FlutterFlowTheme.of(context)
                                                  .lensMuted,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        (FFMainAxisAlignment.start)
                                            .flutterValue,
                                    crossAxisAlignment:
                                        (FFCrossAxisAlignment.start)
                                            .flutterValue,
                                    textBaseline: TextBaseline.alphabetic,
                                    children: [
                                      Container(
                                        height: 2.0,
                                        decoration: BoxDecoration(
                                          color: _model.currentStep! >= 3
                                              ? FlutterFlowTheme.of(context)
                                                  .lensBlue
                                              : FlutterFlowTheme.of(context)
                                                  .lensBorder,
                                        ),
                                      ),
                                      Text(
                                        'Prescription',
                                        style: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelSmall
                                                        .fontStyle,
                                              ),
                                              color: _model.currentStep! >= 3
                                                  ? FlutterFlowTheme.of(context)
                                                      .lensInk
                                                  : FlutterFlowTheme.of(context)
                                                      .lensMuted,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .fontStyle,
                                            ),
                                      ),
                                    ].divide(SizedBox(height: 6.0)),
                                  ),
                                ),
                              ].divide(SizedBox(width: 7.0)),
                            ),
                          ),
                        ].divide(SizedBox(width: 6.0)),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment:
                            (FFMainAxisAlignment.start).flutterValue,
                        crossAxisAlignment:
                            (FFCrossAxisAlignment.start).flutterValue,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment:
                                (FFMainAxisAlignment.start).flutterValue,
                            crossAxisAlignment:
                                (FFCrossAxisAlignment.center).flutterValue,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Color(0xFFEAF0FC),
                                  borderRadius: BorderRadius.circular(20.0),
                                ),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      10.0, 6.0, 10.0, 6.0),
                                  child: Text(
                                    'STEP 0${_model.currentStep?.toString()} OF 03',
                                    style: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .lensBlue,
                                          letterSpacing: 1.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.verified_user_outlined,
                                color: FlutterFlowTheme.of(context).lensMuted,
                                size: 17.0,
                              ),
                              Text(
                                'Expertly made for you',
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
                                          .lensMuted,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontStyle,
                                    ),
                              ),
                            ].divide(SizedBox(width: 6.0)),
                          ),
                          Text(
                            () {
                              if (_model.currentStep == 1) {
                                return 'Choose Your Lens Type';
                              } else if (_model.currentStep == 2) {
                                return 'Choose Your Lens Package';
                              } else {
                                return 'Prescription Details';
                              }
                            }(),
                            style: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).lensInk,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontStyle,
                                ),
                          ),
                          Text(
                            () {
                              if (_model.currentStep == 1) {
                                return 'What will you use your glasses for?';
                              } else if (_model.currentStep == 2) {
                                return 'Select your preferred lens treatment.';
                              } else {
                                return 'Choose how you would like to provide your details.';
                              }
                            }(),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.normal,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).lensMuted,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ].divide(SizedBox(height: 8.0)),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment:
                            (FFMainAxisAlignment.start).flutterValue,
                        crossAxisAlignment:
                            (FFCrossAxisAlignment.center).flutterValue,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          if (_model.currentStep == 1)
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'SELECT_LENS_PAGE_PAGE_Container_ON_TAP');
                                    logFirebaseEvent(
                                        'Container_update_page_state');
                                    _model.selectedLensType = 'Single Vision';
                                    safeSetState(() {});
                                    if (_model.selectedPackage ==
                                        'Extra Wide') {
                                      logFirebaseEvent(
                                          'Container_update_page_state');
                                      _model.selectedPackage =
                                          'Anti Reflection';
                                      safeSetState(() {});
                                    }
                                    logFirebaseEvent('Container_action_block');
                                    await _model
                                        .updateSelectedLensPrice(context);
                                    logFirebaseEvent(
                                        'Container_update_page_state');
                                    _model.canContinue = true;
                                    safeSetState(() {});
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: _model.selectedLensType ==
                                              'Single Vision'
                                          ? Color(0xFFF7F9FF)
                                          : FlutterFlowTheme.of(context)
                                              .lensSurface,
                                      borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(
                                        color: _model.selectedLensType ==
                                                'Single Vision'
                                            ? FlutterFlowTheme.of(context)
                                                .lensBlue
                                            : FlutterFlowTheme.of(context)
                                                .lensBorder,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(14.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            (FFMainAxisAlignment.start)
                                                .flutterValue,
                                        crossAxisAlignment:
                                            (FFCrossAxisAlignment.center)
                                                .flutterValue,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Icon(
                                            Icons.visibility_outlined,
                                            color: _model.selectedLensType ==
                                                    'Single Vision'
                                                ? FlutterFlowTheme.of(context)
                                                    .lensBlue
                                                : FlutterFlowTheme.of(context)
                                                    .lensMuted,
                                            size: 23.0,
                                          ),
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  (FFMainAxisAlignment.start)
                                                      .flutterValue,
                                              crossAxisAlignment:
                                                  (FFCrossAxisAlignment.start)
                                                      .flutterValue,
                                              textBaseline:
                                                  TextBaseline.alphabetic,
                                              children: [
                                                Text(
                                                  'Single Vision',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyLarge
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensInk,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontStyle,
                                                      ),
                                                ),
                                                Text(
                                                  'One prescription for near or distance vision',
                                                  maxLines: 2,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensMuted,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ].divide(SizedBox(height: 4.0)),
                                            ),
                                          ),
                                          Container(
                                            width: 24.0,
                                            height: 24.0,
                                            child: Stack(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              children: [
                                                if (_model.selectedLensType ==
                                                    'Single Vision')
                                                  Icon(
                                                    Icons.check_circle_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .lensBlue,
                                                    size: 24.0,
                                                  ),
                                                if (_model.selectedLensType !=
                                                    'Single Vision')
                                                  Icon(
                                                    Icons
                                                        .radio_button_unchecked_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .lensBorder,
                                                    size: 24.0,
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 12.0)),
                                      ),
                                    ),
                                  ),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'SELECT_LENS_PAGE_PAGE_Container_ON_TAP');
                                    logFirebaseEvent(
                                        'Container_update_page_state');
                                    _model.selectedLensType = 'Progressive';
                                    safeSetState(() {});
                                    if ((_model.selectedPackage == 'UV Blue') ||
                                        (_model.selectedPackage ==
                                            'Super Thin')) {
                                      logFirebaseEvent(
                                          'Container_update_page_state');
                                      _model.selectedPackage =
                                          'Anti Reflection';
                                      safeSetState(() {});
                                    }
                                    logFirebaseEvent('Container_action_block');
                                    await _model
                                        .updateSelectedLensPrice(context);
                                    logFirebaseEvent(
                                        'Container_update_page_state');
                                    _model.canContinue = true;
                                    safeSetState(() {});
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: _model.selectedLensType ==
                                              'Progressive'
                                          ? Color(0xFFF7F9FF)
                                          : FlutterFlowTheme.of(context)
                                              .lensSurface,
                                      borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(
                                        color: _model.selectedLensType ==
                                                'Progressive'
                                            ? FlutterFlowTheme.of(context)
                                                .lensBlue
                                            : FlutterFlowTheme.of(context)
                                                .lensBorder,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(14.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            (FFMainAxisAlignment.start)
                                                .flutterValue,
                                        crossAxisAlignment:
                                            (FFCrossAxisAlignment.center)
                                                .flutterValue,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Icon(
                                            Icons.blur_on_rounded,
                                            color: _model.selectedLensType ==
                                                    'Progressive'
                                                ? FlutterFlowTheme.of(context)
                                                    .lensBlue
                                                : FlutterFlowTheme.of(context)
                                                    .lensMuted,
                                            size: 23.0,
                                          ),
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  (FFMainAxisAlignment.start)
                                                      .flutterValue,
                                              crossAxisAlignment:
                                                  (FFCrossAxisAlignment.start)
                                                      .flutterValue,
                                              textBaseline:
                                                  TextBaseline.alphabetic,
                                              children: [
                                                Text(
                                                  'Progressive',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyLarge
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensInk,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontStyle,
                                                      ),
                                                ),
                                                Text(
                                                  'Seamless focus at every distance',
                                                  maxLines: 2,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensMuted,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ].divide(SizedBox(height: 4.0)),
                                            ),
                                          ),
                                          Container(
                                            width: 24.0,
                                            height: 24.0,
                                            child: Stack(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              children: [
                                                if (_model.selectedLensType ==
                                                    'Progressive')
                                                  Icon(
                                                    Icons.check_circle_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .lensBlue,
                                                    size: 24.0,
                                                  ),
                                                if (_model.selectedLensType !=
                                                    'Progressive')
                                                  Icon(
                                                    Icons
                                                        .radio_button_unchecked_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .lensBorder,
                                                    size: 24.0,
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 12.0)),
                                      ),
                                    ),
                                  ),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'SELECT_LENS_PAGE_PAGE_Container_ON_TAP');
                                    logFirebaseEvent(
                                        'Container_update_page_state');
                                    _model.selectedLensType =
                                        'Non-Prescription';
                                    safeSetState(() {});
                                    logFirebaseEvent(
                                        'Container_update_page_state');
                                    _model.canContinue = true;
                                    safeSetState(() {});
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: _model.selectedLensType ==
                                              'Non-Prescription'
                                          ? Color(0xFFF7F9FF)
                                          : FlutterFlowTheme.of(context)
                                              .lensSurface,
                                      borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(
                                        color: _model.selectedLensType ==
                                                'Non-Prescription'
                                            ? FlutterFlowTheme.of(context)
                                                .lensBlue
                                            : FlutterFlowTheme.of(context)
                                                .lensBorder,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(14.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            (FFMainAxisAlignment.start)
                                                .flutterValue,
                                        crossAxisAlignment:
                                            (FFCrossAxisAlignment.center)
                                                .flutterValue,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Icon(
                                            Icons.remove_red_eye_outlined,
                                            color: _model.selectedLensType ==
                                                    'Non-Prescription'
                                                ? FlutterFlowTheme.of(context)
                                                    .lensBlue
                                                : FlutterFlowTheme.of(context)
                                                    .lensMuted,
                                            size: 23.0,
                                          ),
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  (FFMainAxisAlignment.start)
                                                      .flutterValue,
                                              crossAxisAlignment:
                                                  (FFCrossAxisAlignment.start)
                                                      .flutterValue,
                                              textBaseline:
                                                  TextBaseline.alphabetic,
                                              children: [
                                                Text(
                                                  'Non-Prescription',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyLarge
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensInk,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontStyle,
                                                      ),
                                                ),
                                                Text(
                                                  'Everyday eyewear with no vision correction',
                                                  maxLines: 2,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensMuted,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ].divide(SizedBox(height: 4.0)),
                                            ),
                                          ),
                                          Container(
                                            width: 24.0,
                                            height: 24.0,
                                            child: Stack(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              children: [
                                                if (_model.selectedLensType ==
                                                    'Non-Prescription')
                                                  Icon(
                                                    Icons.check_circle_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .lensBlue,
                                                    size: 24.0,
                                                  ),
                                                if (_model.selectedLensType !=
                                                    'Non-Prescription')
                                                  Icon(
                                                    Icons
                                                        .radio_button_unchecked_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .lensBorder,
                                                    size: 24.0,
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 12.0)),
                                      ),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(height: 10.0)),
                            ),
                          if (_model.currentStep == 2)
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'SELECT_LENS_PAGE_PAGE_Container_ON_TAP');
                                    logFirebaseEvent(
                                        'Container_update_page_state');
                                    _model.selectedPackage = 'Anti Reflection';
                                    safeSetState(() {});
                                    logFirebaseEvent('Container_action_block');
                                    await _model
                                        .updateSelectedLensPrice(context);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: _model.selectedPackage ==
                                              'Anti Reflection'
                                          ? Color(0xFFF7F9FF)
                                          : FlutterFlowTheme.of(context)
                                              .lensSurface,
                                      borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(
                                        color: _model.selectedPackage ==
                                                'Anti Reflection'
                                            ? FlutterFlowTheme.of(context)
                                                .lensBlue
                                            : FlutterFlowTheme.of(context)
                                                .lensBorder,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(14.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            (FFMainAxisAlignment.start)
                                                .flutterValue,
                                        crossAxisAlignment:
                                            (FFCrossAxisAlignment.center)
                                                .flutterValue,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                (FFMainAxisAlignment.start)
                                                    .flutterValue,
                                            crossAxisAlignment:
                                                (FFCrossAxisAlignment.center)
                                                    .flutterValue,
                                            textBaseline:
                                                TextBaseline.alphabetic,
                                            children: [
                                              Container(
                                                width: 54.0,
                                                height: 54.0,
                                                decoration: BoxDecoration(
                                                  color: Color(0xFFEAF0FC),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          12.0),
                                                ),
                                                alignment: AlignmentDirectional(
                                                    0.0, 0.0),
                                                child: Icon(
                                                  Icons.light_mode_outlined,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensBlue,
                                                  size: 24.0,
                                                ),
                                              ),
                                              Expanded(
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      (FFMainAxisAlignment
                                                              .start)
                                                          .flutterValue,
                                                  crossAxisAlignment:
                                                      (FFCrossAxisAlignment
                                                              .start)
                                                          .flutterValue,
                                                  textBaseline:
                                                      TextBaseline.alphabetic,
                                                  children: [
                                                    Text(
                                                      'Anti Reflection',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensInk,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    Text(
                                                      'Reduce glare for a clearer, more comfortable view.',
                                                      maxLines: 2,
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensMuted,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 4.0)),
                                                ),
                                              ),
                                              Container(
                                                width: 24.0,
                                                height: 24.0,
                                                child: Stack(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  children: [
                                                    if (_model
                                                            .selectedPackage ==
                                                        'Anti Reflection')
                                                      Icon(
                                                        Icons
                                                            .check_circle_rounded,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensBlue,
                                                        size: 24.0,
                                                      ),
                                                    if (_model
                                                            .selectedPackage !=
                                                        'Anti Reflection')
                                                      Icon(
                                                        Icons
                                                            .radio_button_unchecked_rounded,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensBorder,
                                                        size: 24.0,
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 12.0)),
                                          ),
                                          Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                (FFMainAxisAlignment.start)
                                                    .flutterValue,
                                            crossAxisAlignment:
                                                (FFCrossAxisAlignment.start)
                                                    .flutterValue,
                                            textBaseline:
                                                TextBaseline.alphabetic,
                                            children: [
                                              Text(
                                                'Clear, comfortable vision in bright light',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .lensMuted,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                              ),
                                              Wrap(
                                                spacing: 10.0,
                                                runSpacing: 6.0,
                                                alignment: WrapAlignment.start,
                                                crossAxisAlignment:
                                                    WrapCrossAlignment.start,
                                                direction: Axis.horizontal,
                                                runAlignment:
                                                    WrapAlignment.start,
                                                verticalDirection:
                                                    VerticalDirection.down,
                                                clipBehavior: Clip.none,
                                                children: [
                                                  if (_model
                                                          .lensPricingLoaded! &&
                                                      ((_model.selectedLensType ==
                                                              'Single Vision') ||
                                                          (_model.selectedLensType ==
                                                              'Progressive')))
                                                    Text(
                                                      '₹${(_model.selectedLensType == 'Progressive' ? _model.progressiveAntiReflectionRegularPrice : _model.singleVisionAntiReflectionRegularPrice)?.toString()}',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                                decoration:
                                                                    TextDecoration
                                                                        .lineThrough,
                                                              ),
                                                    ),
                                                  if (_model
                                                          .lensPricingLoaded! &&
                                                      ((_model.selectedLensType ==
                                                              'Single Vision') ||
                                                          (_model.selectedLensType ==
                                                              'Progressive')))
                                                    Text(
                                                      '₹${(_model.selectedLensType == 'Progressive' ? _model.progressiveAntiReflectionOfferPrice : _model.singleVisionAntiReflectionOfferPrice)?.toString()}',
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .titleSmall
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                            ),
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .lensBlue,
                                                            fontSize: 18.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  if (_model
                                                          .lensPricingLoaded! &&
                                                      (_model.singleVisionAntiReflectionBadge !=
                                                          '') &&
                                                      (_model.singleVisionAntiReflectionBadge !=
                                                          'null') &&
                                                      (_model.selectedLensType !=
                                                          'Progressive') &&
                                                      ((_model.pricingBrand ==
                                                              'jet') ||
                                                          (_model.pricingBrand ==
                                                              'fando') ||
                                                          (_model.pricingBrand ==
                                                              'o3') ||
                                                          (_model.pricingBrand ==
                                                              'albert') ||
                                                          (_model.pricingBrand ==
                                                              'dofort')))
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xFFEAF0FC),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12.0),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    8.0,
                                                                    4.0,
                                                                    8.0,
                                                                    4.0),
                                                        child: Text(
                                                          _model
                                                              .singleVisionAntiReflectionBadge!,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelSmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensBlue,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  if (_model
                                                          .lensPricingLoading! ||
                                                      _model.lensPricingFailed!)
                                                    Text(
                                                      () {
                                                        if (_model
                                                            .lensPricingLoading!) {
                                                          return 'Loading lens price...';
                                                        } else if (_model
                                                            .lensPricingFailed!) {
                                                          return 'Lens pricing unavailable';
                                                        } else {
                                                          return '';
                                                        }
                                                      }(),
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                ],
                                              ),
                                            ].divide(SizedBox(height: 8.0)),
                                          ),
                                        ].divide(SizedBox(height: 12.0)),
                                      ),
                                    ),
                                  ),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'SELECT_LENS_PAGE_PAGE_Container_ON_TAP');
                                    logFirebaseEvent(
                                        'Container_update_page_state');
                                    _model.selectedPackage = 'Blue Cut';
                                    safeSetState(() {});
                                    logFirebaseEvent('Container_action_block');
                                    await _model
                                        .updateSelectedLensPrice(context);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color:
                                          _model.selectedPackage == 'Blue Cut'
                                              ? Color(0xFFF7F9FF)
                                              : FlutterFlowTheme.of(context)
                                                  .lensSurface,
                                      borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(
                                        color:
                                            _model.selectedPackage == 'Blue Cut'
                                                ? FlutterFlowTheme.of(context)
                                                    .lensBlue
                                                : FlutterFlowTheme.of(context)
                                                    .lensBorder,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(14.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            (FFMainAxisAlignment.start)
                                                .flutterValue,
                                        crossAxisAlignment:
                                            (FFCrossAxisAlignment.center)
                                                .flutterValue,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                (FFMainAxisAlignment.start)
                                                    .flutterValue,
                                            crossAxisAlignment:
                                                (FFCrossAxisAlignment.center)
                                                    .flutterValue,
                                            textBaseline:
                                                TextBaseline.alphabetic,
                                            children: [
                                              Container(
                                                width: 54.0,
                                                height: 54.0,
                                                decoration: BoxDecoration(
                                                  color: Color(0xFFEAF0FC),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          12.0),
                                                ),
                                                alignment: AlignmentDirectional(
                                                    0.0, 0.0),
                                                child: Icon(
                                                  Icons.computer_outlined,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensBlue,
                                                  size: 24.0,
                                                ),
                                              ),
                                              Expanded(
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      (FFMainAxisAlignment
                                                              .start)
                                                          .flutterValue,
                                                  crossAxisAlignment:
                                                      (FFCrossAxisAlignment
                                                              .start)
                                                          .flutterValue,
                                                  textBaseline:
                                                      TextBaseline.alphabetic,
                                                  children: [
                                                    Text(
                                                      'Blue Cut',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensInk,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    Text(
                                                      'A comfortable choice for screen-filled days.',
                                                      maxLines: 2,
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensMuted,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 4.0)),
                                                ),
                                              ),
                                              Container(
                                                width: 24.0,
                                                height: 24.0,
                                                child: Stack(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  children: [
                                                    if (_model
                                                            .selectedPackage ==
                                                        'Blue Cut')
                                                      Icon(
                                                        Icons
                                                            .check_circle_rounded,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensBlue,
                                                        size: 24.0,
                                                      ),
                                                    if (_model
                                                            .selectedPackage !=
                                                        'Blue Cut')
                                                      Icon(
                                                        Icons
                                                            .radio_button_unchecked_rounded,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensBorder,
                                                        size: 24.0,
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 12.0)),
                                          ),
                                          Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                (FFMainAxisAlignment.start)
                                                    .flutterValue,
                                            crossAxisAlignment:
                                                (FFCrossAxisAlignment.start)
                                                    .flutterValue,
                                            textBaseline:
                                                TextBaseline.alphabetic,
                                            children: [
                                              Text(
                                                'Designed for time spent on screens',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .lensMuted,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                              ),
                                              Wrap(
                                                spacing: 10.0,
                                                runSpacing: 6.0,
                                                alignment: WrapAlignment.start,
                                                crossAxisAlignment:
                                                    WrapCrossAlignment.start,
                                                direction: Axis.horizontal,
                                                runAlignment:
                                                    WrapAlignment.start,
                                                verticalDirection:
                                                    VerticalDirection.down,
                                                clipBehavior: Clip.none,
                                                children: [
                                                  if (_model
                                                          .lensPricingLoaded! &&
                                                      ((_model.selectedLensType ==
                                                              'Single Vision') ||
                                                          (_model.selectedLensType ==
                                                              'Progressive')))
                                                    Text(
                                                      '₹${(_model.selectedLensType == 'Progressive' ? _model.progressiveBlueCutRegularPrice : _model.singleVisionBlueCutRegularPrice)?.toString()}',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensMuted,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                                decoration:
                                                                    TextDecoration
                                                                        .lineThrough,
                                                              ),
                                                    ),
                                                  if (_model
                                                          .lensPricingLoaded! &&
                                                      ((_model.selectedLensType ==
                                                              'Single Vision') ||
                                                          (_model.selectedLensType ==
                                                              'Progressive')))
                                                    Text(
                                                      '₹${(_model.selectedLensType == 'Progressive' ? _model.progressiveBlueCutOfferPrice : _model.singleVisionBlueCutOfferPrice)?.toString()}',
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .titleSmall
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                            ),
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .lensBlue,
                                                            fontSize: 18.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  if (_model
                                                          .lensPricingLoaded! &&
                                                      (_model.singleVisionBlueCutBadge !=
                                                          '') &&
                                                      (_model.singleVisionBlueCutBadge !=
                                                          'null') &&
                                                      (_model.pricingBrand ==
                                                          'albert') &&
                                                      (_model.selectedLensType !=
                                                          'Progressive'))
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        color:
                                                            Color(0xFFEAF0FC),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(12.0),
                                                      ),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    8.0,
                                                                    4.0,
                                                                    8.0,
                                                                    4.0),
                                                        child: Text(
                                                          _model
                                                              .singleVisionBlueCutBadge!,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelSmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensBlue,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  if (_model
                                                          .lensPricingLoading! ||
                                                      _model.lensPricingFailed!)
                                                    Text(
                                                      () {
                                                        if (_model
                                                            .lensPricingLoading!) {
                                                          return 'Loading lens price...';
                                                        } else if (_model
                                                            .lensPricingFailed!) {
                                                          return 'Lens pricing unavailable';
                                                        } else {
                                                          return '';
                                                        }
                                                      }(),
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .secondaryText,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                ],
                                              ),
                                            ].divide(SizedBox(height: 8.0)),
                                          ),
                                        ].divide(SizedBox(height: 12.0)),
                                      ),
                                    ),
                                  ),
                                ),
                                if (_model.selectedLensType != 'Progressive')
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'SELECT_LENS_PAGE_PAGE_Container_ON_TAP');
                                      logFirebaseEvent(
                                          'Container_update_page_state');
                                      _model.selectedPackage = 'UV';
                                      safeSetState(() {});
                                      logFirebaseEvent(
                                          'Container_action_block');
                                      await _model
                                          .updateSelectedLensPrice(context);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color:
                                            (_model.selectedPackage == 'UV') ||
                                                    (_model.selectedPackage ==
                                                        'UV Blue')
                                                ? Color(0xFFF7F9FF)
                                                : FlutterFlowTheme.of(context)
                                                    .lensSurface,
                                        borderRadius:
                                            BorderRadius.circular(16.0),
                                        border: Border.all(
                                          color: (_model.selectedPackage ==
                                                      'UV') ||
                                                  (_model.selectedPackage ==
                                                      'UV Blue')
                                              ? FlutterFlowTheme.of(context)
                                                  .lensBlue
                                              : FlutterFlowTheme.of(context)
                                                  .lensBorder,
                                          width: 1.0,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(14.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              (FFMainAxisAlignment.start)
                                                  .flutterValue,
                                          crossAxisAlignment:
                                              (FFCrossAxisAlignment.center)
                                                  .flutterValue,
                                          textBaseline: TextBaseline.alphabetic,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  (FFMainAxisAlignment.start)
                                                      .flutterValue,
                                              crossAxisAlignment:
                                                  (FFCrossAxisAlignment.center)
                                                      .flutterValue,
                                              textBaseline:
                                                  TextBaseline.alphabetic,
                                              children: [
                                                Container(
                                                  width: 54.0,
                                                  height: 54.0,
                                                  decoration: BoxDecoration(
                                                    color: Color(0xFFEAF0FC),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12.0),
                                                  ),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Icon(
                                                    Icons.wb_sunny_outlined,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .lensBlue,
                                                    size: 24.0,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        (FFMainAxisAlignment
                                                                .start)
                                                            .flutterValue,
                                                    crossAxisAlignment:
                                                        (FFCrossAxisAlignment
                                                                .start)
                                                            .flutterValue,
                                                    textBaseline:
                                                        TextBaseline.alphabetic,
                                                    children: [
                                                      Text(
                                                        'UV',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyLarge
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyLarge
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .lensInk,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                      Text(
                                                        'Everyday protection with a modern blue finish.',
                                                        maxLines: 2,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .lensMuted,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ].divide(
                                                        SizedBox(height: 4.0)),
                                                  ),
                                                ),
                                                Container(
                                                  width: 24.0,
                                                  height: 24.0,
                                                  child: Stack(
                                                    alignment:
                                                        AlignmentDirectional(
                                                            0.0, 0.0),
                                                    children: [
                                                      if ((_model.selectedPackage ==
                                                              'UV') ||
                                                          (_model.selectedPackage ==
                                                              'UV Blue'))
                                                        Icon(
                                                          Icons
                                                              .check_circle_rounded,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .lensBlue,
                                                          size: 24.0,
                                                        ),
                                                      if ((_model.selectedPackage !=
                                                              'UV') &&
                                                          (_model.selectedPackage !=
                                                              'UV Blue'))
                                                        Icon(
                                                          Icons
                                                              .radio_button_unchecked_rounded,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .lensBorder,
                                                          size: 24.0,
                                                        ),
                                                    ],
                                                  ),
                                                ),
                                              ].divide(SizedBox(width: 12.0)),
                                            ),
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  (FFMainAxisAlignment.start)
                                                      .flutterValue,
                                              crossAxisAlignment:
                                                  (FFCrossAxisAlignment.start)
                                                      .flutterValue,
                                              textBaseline:
                                                  TextBaseline.alphabetic,
                                              children: [
                                                Text(
                                                  'A versatile layer for daily wear',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensMuted,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                                Wrap(
                                                  spacing: 10.0,
                                                  runSpacing: 6.0,
                                                  alignment:
                                                      WrapAlignment.start,
                                                  crossAxisAlignment:
                                                      WrapCrossAlignment.start,
                                                  direction: Axis.horizontal,
                                                  runAlignment:
                                                      WrapAlignment.start,
                                                  verticalDirection:
                                                      VerticalDirection.down,
                                                  clipBehavior: Clip.none,
                                                  children: [
                                                    if (_model
                                                            .lensPricingLoaded! &&
                                                        (_model.selectedLensType ==
                                                            'Single Vision'))
                                                      Text(
                                                        '₹${_model.singleVisionUvRegularPrice?.toString()}',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .lensMuted,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                  decoration:
                                                                      TextDecoration
                                                                          .lineThrough,
                                                                ),
                                                      ),
                                                    if (_model
                                                            .lensPricingLoaded! &&
                                                        (_model.selectedLensType ==
                                                            'Single Vision'))
                                                      Text(
                                                        '₹${_model.singleVisionUvOfferPrice?.toString()}',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .lensBlue,
                                                                  fontSize:
                                                                      18.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    if (_model.lensPricingLoading! ||
                                                        _model
                                                            .lensPricingFailed! ||
                                                        (_model.lensPricingLoaded! &&
                                                            (_model.selectedLensType !=
                                                                'Single Vision')))
                                                      Text(
                                                        () {
                                                          if (_model
                                                              .lensPricingLoading!) {
                                                            return 'Loading lens price...';
                                                          } else if (_model
                                                              .lensPricingFailed!) {
                                                            return 'Lens pricing unavailable';
                                                          } else if (_model
                                                                  .lensPricingLoaded! &&
                                                              (_model.selectedLensType !=
                                                                  'Single Vision')) {
                                                            return 'Price unavailable for this lens type';
                                                          } else {
                                                            return '';
                                                          }
                                                        }(),
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .labelSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: FlutterFlowTheme.of(
                                                                          context)
                                                                      .secondaryText,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                  ],
                                                ),
                                              ].divide(SizedBox(height: 8.0)),
                                            ),
                                          ].divide(SizedBox(height: 12.0)),
                                        ),
                                      ),
                                    ),
                                  ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'SELECT_LENS_PAGE_PAGE_Container_ON_TAP');
                                    logFirebaseEvent(
                                        'Container_update_page_state');
                                    _model.selectedPackage =
                                        _model.selectedLensType == 'Progressive'
                                            ? 'Extra Wide'
                                            : 'Super Thin';
                                    safeSetState(() {});
                                    logFirebaseEvent('Container_action_block');
                                    await _model
                                        .updateSelectedLensPrice(context);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: (_model.selectedPackage ==
                                                  'Super Thin') ||
                                              (_model.selectedPackage ==
                                                  'Extra Wide')
                                          ? Color(0xFFF7F9FF)
                                          : FlutterFlowTheme.of(context)
                                              .lensSurface,
                                      borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(
                                        color: (_model.selectedPackage ==
                                                    'Super Thin') ||
                                                (_model.selectedPackage ==
                                                    'Extra Wide')
                                            ? FlutterFlowTheme.of(context)
                                                .lensBlue
                                            : FlutterFlowTheme.of(context)
                                                .lensBorder,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(14.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            (FFMainAxisAlignment.start)
                                                .flutterValue,
                                        crossAxisAlignment:
                                            (FFCrossAxisAlignment.center)
                                                .flutterValue,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                (FFMainAxisAlignment.start)
                                                    .flutterValue,
                                            crossAxisAlignment:
                                                (FFCrossAxisAlignment.center)
                                                    .flutterValue,
                                            textBaseline:
                                                TextBaseline.alphabetic,
                                            children: [
                                              Container(
                                                width: 54.0,
                                                height: 54.0,
                                                decoration: BoxDecoration(
                                                  color: Color(0xFFEAF0FC),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          12.0),
                                                ),
                                                alignment: AlignmentDirectional(
                                                    0.0, 0.0),
                                                child: Icon(
                                                  Icons
                                                      .filter_tilt_shift_rounded,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensBlue,
                                                  size: 24.0,
                                                ),
                                              ),
                                              Expanded(
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      (FFMainAxisAlignment
                                                              .start)
                                                          .flutterValue,
                                                  crossAxisAlignment:
                                                      (FFCrossAxisAlignment
                                                              .start)
                                                          .flutterValue,
                                                  textBaseline:
                                                      TextBaseline.alphabetic,
                                                  children: [
                                                    Text(
                                                      _model.selectedLensType ==
                                                              'Progressive'
                                                          ? 'Extra Wide'
                                                          : 'Super Thin',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyLarge
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyLarge
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensInk,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                    Text(
                                                      'A slim, lightweight lens profile.',
                                                      maxLines: 2,
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensMuted,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(height: 4.0)),
                                                ),
                                              ),
                                              Container(
                                                width: 24.0,
                                                height: 24.0,
                                                child: Stack(
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  children: [
                                                    if ((_model.selectedPackage ==
                                                            'Super Thin') ||
                                                        (_model.selectedPackage ==
                                                            'Extra Wide'))
                                                      Icon(
                                                        Icons
                                                            .check_circle_rounded,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensBlue,
                                                        size: 24.0,
                                                      ),
                                                    if ((_model.selectedPackage !=
                                                            'Super Thin') &&
                                                        (_model.selectedPackage !=
                                                            'Extra Wide'))
                                                      Icon(
                                                        Icons
                                                            .radio_button_unchecked_rounded,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensBorder,
                                                        size: 24.0,
                                                      ),
                                                  ],
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 12.0)),
                                          ),
                                          Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                (FFMainAxisAlignment.start)
                                                    .flutterValue,
                                            crossAxisAlignment:
                                                (FFCrossAxisAlignment.start)
                                                    .flutterValue,
                                            textBaseline:
                                                TextBaseline.alphabetic,
                                            children: [
                                              Text(
                                                'Lightweight feel with a refined profile',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .labelMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .lensMuted,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                              ),
                                              Wrap(
                                                spacing: 10.0,
                                                runSpacing: 6.0,
                                                alignment: WrapAlignment.start,
                                                crossAxisAlignment:
                                                    WrapCrossAlignment.start,
                                                direction: Axis.horizontal,
                                                runAlignment:
                                                    WrapAlignment.start,
                                                verticalDirection:
                                                    VerticalDirection.down,
                                                clipBehavior: Clip.none,
                                                children: [
                                                  if (_model
                                                          .lensPricingLoaded! &&
                                                      ((_model.selectedLensType ==
                                                              'Single Vision') ||
                                                          (_model.selectedLensType ==
                                                              'Progressive')))
                                                    Text(
                                                      '₹${(_model.selectedLensType == 'Progressive' ? _model.progressiveExtraWideRegularPrice : _model.singleVisionSuperRegularPrice)?.toString()}',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensMuted,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                                decoration:
                                                                    TextDecoration
                                                                        .lineThrough,
                                                              ),
                                                    ),
                                                  if (_model
                                                          .lensPricingLoaded! &&
                                                      ((_model.selectedLensType ==
                                                              'Single Vision') ||
                                                          (_model.selectedLensType ==
                                                              'Progressive')))
                                                    Text(
                                                      '₹${(_model.selectedLensType == 'Progressive' ? _model.progressiveExtraWideOfferPrice : _model.singleVisionSuperOfferPrice)?.toString()}',
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .titleSmall
                                                          .override(
                                                            font: GoogleFonts
                                                                .inter(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                            ),
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .lensBlue,
                                                            fontSize: 18.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontStyle,
                                                          ),
                                                    ),
                                                  if (_model.lensPricingLoading! ||
                                                      _model
                                                          .lensPricingFailed! ||
                                                      (_model.lensPricingLoaded! &&
                                                          (_model.selectedLensType !=
                                                              'Single Vision') &&
                                                          (_model.selectedLensType !=
                                                              'Progressive')))
                                                    Text(
                                                      () {
                                                        if (_model
                                                            .lensPricingLoading!) {
                                                          return 'Loading lens price...';
                                                        } else if (_model
                                                            .lensPricingFailed!) {
                                                          return 'Lens pricing unavailable';
                                                        } else if (_model
                                                                .lensPricingLoaded! &&
                                                            (_model.selectedLensType !=
                                                                'Single Vision') &&
                                                            (_model.selectedLensType !=
                                                                'Progressive')) {
                                                          return 'Price unavailable for this lens type';
                                                        } else {
                                                          return '';
                                                        }
                                                      }(),
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelSmall
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .lensMuted,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelSmall
                                                                    .fontStyle,
                                                              ),
                                                    ),
                                                ],
                                              ),
                                            ].divide(SizedBox(height: 8.0)),
                                          ),
                                        ].divide(SizedBox(height: 12.0)),
                                      ),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(height: 10.0)),
                            ),
                          if (_model.currentStep == 3)
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'SELECT_LENS_PAGE_PAGE_Container_ON_TAP');
                                    logFirebaseEvent(
                                        'Container_update_page_state');
                                    _model.selectedPrescription = 'Enter Power';
                                    safeSetState(() {});
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: _model.selectedPrescription ==
                                              'Enter Power'
                                          ? Color(0xFFF7F9FF)
                                          : FlutterFlowTheme.of(context)
                                              .lensSurface,
                                      borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(
                                        color: _model.selectedPrescription ==
                                                'Enter Power'
                                            ? FlutterFlowTheme.of(context)
                                                .lensBlue
                                            : FlutterFlowTheme.of(context)
                                                .lensBorder,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(14.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            (FFMainAxisAlignment.start)
                                                .flutterValue,
                                        crossAxisAlignment:
                                            (FFCrossAxisAlignment.center)
                                                .flutterValue,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Icon(
                                            Icons.edit_note_rounded,
                                            color: _model
                                                        .selectedPrescription ==
                                                    'Enter Power'
                                                ? FlutterFlowTheme.of(context)
                                                    .lensBlue
                                                : FlutterFlowTheme.of(context)
                                                    .lensMuted,
                                            size: 23.0,
                                          ),
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  (FFMainAxisAlignment.start)
                                                      .flutterValue,
                                              crossAxisAlignment:
                                                  (FFCrossAxisAlignment.start)
                                                      .flutterValue,
                                              textBaseline:
                                                  TextBaseline.alphabetic,
                                              children: [
                                                Text(
                                                  'Enter Power',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyLarge
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensInk,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontStyle,
                                                      ),
                                                ),
                                                Text(
                                                  'Add your prescription details now',
                                                  maxLines: 2,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensMuted,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ].divide(SizedBox(height: 4.0)),
                                            ),
                                          ),
                                          Container(
                                            width: 24.0,
                                            height: 24.0,
                                            child: Stack(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              children: [
                                                if (_model
                                                        .selectedPrescription ==
                                                    'Enter Power')
                                                  Icon(
                                                    Icons.check_circle_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .lensBlue,
                                                    size: 24.0,
                                                  ),
                                                if (_model
                                                        .selectedPrescription !=
                                                    'Enter Power')
                                                  Icon(
                                                    Icons
                                                        .radio_button_unchecked_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .lensBorder,
                                                    size: 24.0,
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 12.0)),
                                      ),
                                    ),
                                  ),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'SELECT_LENS_PAGE_PAGE_Container_ON_TAP');
                                    logFirebaseEvent(
                                        'Container_update_page_state');
                                    _model.selectedPrescription =
                                        'Upload Prescription';
                                    safeSetState(() {});
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: _model.selectedPrescription ==
                                              'Upload Prescription'
                                          ? Color(0xFFF7F9FF)
                                          : FlutterFlowTheme.of(context)
                                              .lensSurface,
                                      borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(
                                        color: _model.selectedPrescription ==
                                                'Upload Prescription'
                                            ? FlutterFlowTheme.of(context)
                                                .lensBlue
                                            : FlutterFlowTheme.of(context)
                                                .lensBorder,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(14.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            (FFMainAxisAlignment.start)
                                                .flutterValue,
                                        crossAxisAlignment:
                                            (FFCrossAxisAlignment.center)
                                                .flutterValue,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Icon(
                                            Icons.upload_file_rounded,
                                            color: _model
                                                        .selectedPrescription ==
                                                    'Upload Prescription'
                                                ? FlutterFlowTheme.of(context)
                                                    .lensBlue
                                                : FlutterFlowTheme.of(context)
                                                    .lensMuted,
                                            size: 23.0,
                                          ),
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  (FFMainAxisAlignment.start)
                                                      .flutterValue,
                                              crossAxisAlignment:
                                                  (FFCrossAxisAlignment.start)
                                                      .flutterValue,
                                              textBaseline:
                                                  TextBaseline.alphabetic,
                                              children: [
                                                Text(
                                                  'Upload Prescription',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyLarge
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensInk,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontStyle,
                                                      ),
                                                ),
                                                Text(
                                                  'Share a photo or document of your prescription',
                                                  maxLines: 2,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensMuted,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ].divide(SizedBox(height: 4.0)),
                                            ),
                                          ),
                                          Container(
                                            width: 24.0,
                                            height: 24.0,
                                            child: Stack(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              children: [
                                                if (_model
                                                        .selectedPrescription ==
                                                    'Upload Prescription')
                                                  Icon(
                                                    Icons.check_circle_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .lensBlue,
                                                    size: 24.0,
                                                  ),
                                                if (_model
                                                        .selectedPrescription !=
                                                    'Upload Prescription')
                                                  Icon(
                                                    Icons
                                                        .radio_button_unchecked_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .lensBorder,
                                                    size: 24.0,
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 12.0)),
                                      ),
                                    ),
                                  ),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'SELECT_LENS_PAGE_PAGE_Container_ON_TAP');
                                    logFirebaseEvent(
                                        'Container_update_page_state');
                                    _model.selectedPrescription =
                                        'I\'ll Send Later';
                                    safeSetState(() {});
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: _model.selectedPrescription ==
                                              'I\'ll Send Later'
                                          ? Color(0xFFF7F9FF)
                                          : FlutterFlowTheme.of(context)
                                              .lensSurface,
                                      borderRadius: BorderRadius.circular(16.0),
                                      border: Border.all(
                                        color: _model.selectedPrescription ==
                                                'I\'ll Send Later'
                                            ? FlutterFlowTheme.of(context)
                                                .lensBlue
                                            : FlutterFlowTheme.of(context)
                                                .lensBorder,
                                        width: 1.0,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(14.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            (FFMainAxisAlignment.start)
                                                .flutterValue,
                                        crossAxisAlignment:
                                            (FFCrossAxisAlignment.center)
                                                .flutterValue,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          Icon(
                                            Icons.schedule_rounded,
                                            color: _model
                                                        .selectedPrescription ==
                                                    'I\'ll Send Later'
                                                ? FlutterFlowTheme.of(context)
                                                    .lensBlue
                                                : FlutterFlowTheme.of(context)
                                                    .lensMuted,
                                            size: 23.0,
                                          ),
                                          Expanded(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  (FFMainAxisAlignment.start)
                                                      .flutterValue,
                                              crossAxisAlignment:
                                                  (FFCrossAxisAlignment.start)
                                                      .flutterValue,
                                              textBaseline:
                                                  TextBaseline.alphabetic,
                                              children: [
                                                Text(
                                                  'I\'ll Send Later',
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyLarge
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyLarge
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensInk,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyLarge
                                                                .fontStyle,
                                                      ),
                                                ),
                                                Text(
                                                  'Continue and provide your prescription another time',
                                                  maxLines: 2,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .lensMuted,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelMedium
                                                                .fontStyle,
                                                      ),
                                                ),
                                              ].divide(SizedBox(height: 4.0)),
                                            ),
                                          ),
                                          Container(
                                            width: 24.0,
                                            height: 24.0,
                                            child: Stack(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              children: [
                                                if (_model
                                                        .selectedPrescription ==
                                                    'I\'ll Send Later')
                                                  Icon(
                                                    Icons.check_circle_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .lensBlue,
                                                    size: 24.0,
                                                  ),
                                                if (_model
                                                        .selectedPrescription !=
                                                    'I\'ll Send Later')
                                                  Icon(
                                                    Icons
                                                        .radio_button_unchecked_rounded,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .lensBorder,
                                                    size: 24.0,
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 12.0)),
                                      ),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(height: 10.0)),
                            ),
                          if ((_model.currentStep == 3) &&
                              (_model.selectedPrescription == 'Enter Power'))
                            Container(
                              decoration: BoxDecoration(
                                color: Color(0xFFF8FAFD),
                                borderRadius: BorderRadius.circular(16.0),
                                border: Border.all(
                                  color:
                                      FlutterFlowTheme.of(context).lensBorder,
                                  width: 1.0,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.start).flutterValue,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.start).flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Text(
                                      'Your prescription',
                                      style: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .lensInk,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                    Text(
                                      'Enter the values from your prescription. These fields are visual placeholders.',
                                      style: FlutterFlowTheme.of(context)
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
                                                .lensMuted,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            'RIGHT (OD)',
                                            style: FlutterFlowTheme.of(context)
                                                .labelLarge
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelLarge
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelLarge
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensBlue,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            'LEFT (OS)',
                                            style: FlutterFlowTheme.of(context)
                                                .labelLarge
                                                .override(
                                                  font: GoogleFonts.inter(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelLarge
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelLarge
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensBlue,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 10.0)),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Expanded(
                                          child: FlutterFlowDropDown<String>(
                                            controller: _model
                                                    .rightSphereDropdownValueController ??=
                                                FormFieldController<String>(
                                                    null),
                                            options: [
                                              '-5.00',
                                              '-4.75',
                                              '-4.50',
                                              '-4.25',
                                              '-4.00',
                                              '-3.75',
                                              '-3.50',
                                              '-3.25',
                                              '-3.00',
                                              '-2.75',
                                              '-2.50',
                                              '-2.25',
                                              '-2.00',
                                              '-1.75',
                                              '-1.50',
                                              '-1.25',
                                              '-1.00',
                                              '-0.75',
                                              '-0.50',
                                              '-0.25',
                                              '0.00',
                                              '+0.25',
                                              '+0.50',
                                              '+0.75',
                                              '+1.00',
                                              '+1.25',
                                              '+1.50',
                                              '+1.75',
                                              '+2.00',
                                              '+2.25',
                                              '+2.50',
                                              '+2.75',
                                              '+3.00',
                                              '+3.25',
                                              '+3.50',
                                              '+3.75',
                                              '+4.00',
                                              '+4.25',
                                              '+4.50',
                                              '+4.75',
                                              '+5.00',
                                              '+5.25',
                                              '+5.50',
                                              '+5.75',
                                              '+6.00',
                                              '+6.25',
                                              '+6.50',
                                              '+6.75',
                                              '+7.00',
                                              '+7.25',
                                              '+7.50',
                                              '+7.75',
                                              '+8.00',
                                              '+8.25',
                                              '+8.50',
                                              '+8.75',
                                              '+9.00',
                                              '+9.25',
                                              '+9.50',
                                              '+9.75',
                                              '+10.00',
                                              '+10.25',
                                              '+10.50',
                                              '+10.75',
                                              '+11.00',
                                              '+11.25',
                                              '+11.50',
                                              '+11.75',
                                              '+12.00',
                                              '+12.25',
                                              '+12.50',
                                              '+12.75',
                                              '+13.00',
                                              '+13.25',
                                              '+13.50',
                                              '+13.75',
                                              '+14.00',
                                              '+14.25',
                                              '+14.50',
                                              '+14.75',
                                              '+15.00'
                                            ],
                                            onChanged: (val) async {
                                              safeSetState(() => _model
                                                      .rightSphereDropdownValue =
                                                  val);
                                              logFirebaseEvent(
                                                  'SELECT_LENS_rightSphereDropdown_ON_FORM_');
                                              logFirebaseEvent(
                                                  'rightSphereDropdown_update_page_state');
                                              _model.rightSphere = _model
                                                  .rightSphereDropdownValue;
                                              safeSetState(() {});
                                            },
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                            hintText: 'Select sphere',
                                            icon: Icon(
                                              Icons.keyboard_arrow_down_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 24.0,
                                            ),
                                            fillColor: Colors.white,
                                            elevation: 2.0,
                                            borderColor:
                                                FlutterFlowTheme.of(context)
                                                    .lensBorder,
                                            focusBorderColor:
                                                FlutterFlowTheme.of(context)
                                                    .lensBlue,
                                            borderWidth: 1.0,
                                            borderRadius: 10.0,
                                            margin:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    12.0, 0.0, 12.0, 0.0),
                                            hidesUnderline: true,
                                            isOverButton: false,
                                            isSearchable: false,
                                            isMultiSelect: false,
                                            labelText: 'Sphere',
                                            labelTextStyle: TextStyle(),
                                          ),
                                        ),
                                        Expanded(
                                          child: FlutterFlowDropDown<String>(
                                            controller: _model
                                                    .leftSphereDropdownValueController ??=
                                                FormFieldController<String>(
                                                    null),
                                            options: [
                                              '-5.00',
                                              '-4.75',
                                              '-4.50',
                                              '-4.25',
                                              '-4.00',
                                              '-3.75',
                                              '-3.50',
                                              '-3.25',
                                              '-3.00',
                                              '-2.75',
                                              '-2.50',
                                              '-2.25',
                                              '-2.00',
                                              '-1.75',
                                              '-1.50',
                                              '-1.25',
                                              '-1.00',
                                              '-0.75',
                                              '-0.50',
                                              '-0.25',
                                              '0.00',
                                              '+0.25',
                                              '+0.50',
                                              '+0.75',
                                              '+1.00',
                                              '+1.25',
                                              '+1.50',
                                              '+1.75',
                                              '+2.00',
                                              '+2.25',
                                              '+2.50',
                                              '+2.75',
                                              '+3.00',
                                              '+3.25',
                                              '+3.50',
                                              '+3.75',
                                              '+4.00',
                                              '+4.25',
                                              '+4.50',
                                              '+4.75',
                                              '+5.00',
                                              '+5.25',
                                              '+5.50',
                                              '+5.75',
                                              '+6.00',
                                              '+6.25',
                                              '+6.50',
                                              '+6.75',
                                              '+7.00',
                                              '+7.25',
                                              '+7.50',
                                              '+7.75',
                                              '+8.00',
                                              '+8.25',
                                              '+8.50',
                                              '+8.75',
                                              '+9.00',
                                              '+9.25',
                                              '+9.50',
                                              '+9.75',
                                              '+10.00',
                                              '+10.25',
                                              '+10.50',
                                              '+10.75',
                                              '+11.00',
                                              '+11.25',
                                              '+11.50',
                                              '+11.75',
                                              '+12.00',
                                              '+12.25',
                                              '+12.50',
                                              '+12.75',
                                              '+13.00',
                                              '+13.25',
                                              '+13.50',
                                              '+13.75',
                                              '+14.00',
                                              '+14.25',
                                              '+14.50',
                                              '+14.75',
                                              '+15.00'
                                            ],
                                            onChanged: (val) async {
                                              safeSetState(() => _model
                                                      .leftSphereDropdownValue =
                                                  val);
                                              logFirebaseEvent(
                                                  'SELECT_LENS_leftSphereDropdown_ON_FORM_W');
                                              logFirebaseEvent(
                                                  'leftSphereDropdown_update_page_state');
                                              _model.leftSphere = _model
                                                  .leftSphereDropdownValue;
                                              safeSetState(() {});
                                            },
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                            hintText: 'Select sphere',
                                            icon: Icon(
                                              Icons.keyboard_arrow_down_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 24.0,
                                            ),
                                            fillColor: Colors.white,
                                            elevation: 2.0,
                                            borderColor:
                                                FlutterFlowTheme.of(context)
                                                    .lensBorder,
                                            focusBorderColor:
                                                FlutterFlowTheme.of(context)
                                                    .lensBlue,
                                            borderWidth: 1.0,
                                            borderRadius: 10.0,
                                            margin:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    12.0, 0.0, 12.0, 0.0),
                                            hidesUnderline: true,
                                            isOverButton: false,
                                            isSearchable: false,
                                            isMultiSelect: false,
                                            labelText: 'Sphere',
                                            labelTextStyle: TextStyle(),
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 10.0)),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Expanded(
                                          child: FlutterFlowDropDown<String>(
                                            controller: _model
                                                    .rightCylinderDropdownValueController ??=
                                                FormFieldController<String>(
                                                    null),
                                            options: [
                                              '-3.00',
                                              '-2.75',
                                              '-2.50',
                                              '-2.25',
                                              '-2.00',
                                              '-1.75',
                                              '-1.50',
                                              '-1.25',
                                              '-1.00',
                                              '-0.75',
                                              '-0.50',
                                              '-0.25',
                                              '0.00',
                                              '+0.25',
                                              '+0.50',
                                              '+0.75',
                                              '+1.00',
                                              '+1.25',
                                              '+1.50',
                                              '+1.75',
                                              '+2.00',
                                              '+2.25',
                                              '+2.50',
                                              '+2.75',
                                              '+3.00',
                                              '+3.25',
                                              '+3.50',
                                              '+3.75',
                                              '+4.00',
                                              '+4.25',
                                              '+4.50',
                                              '+4.75',
                                              '+5.00'
                                            ],
                                            onChanged: (val) async {
                                              safeSetState(() => _model
                                                      .rightCylinderDropdownValue =
                                                  val);
                                              logFirebaseEvent(
                                                  'SELECT_LENS_rightCylinderDropdown_ON_FOR');
                                              logFirebaseEvent(
                                                  'rightCylinderDropdown_update_page_state');
                                              _model.rightCylinder = _model
                                                  .rightCylinderDropdownValue;
                                              safeSetState(() {});
                                            },
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                            hintText: 'Select cylinder',
                                            icon: Icon(
                                              Icons.keyboard_arrow_down_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 24.0,
                                            ),
                                            fillColor: Colors.white,
                                            elevation: 2.0,
                                            borderColor:
                                                FlutterFlowTheme.of(context)
                                                    .lensBorder,
                                            focusBorderColor:
                                                FlutterFlowTheme.of(context)
                                                    .lensBlue,
                                            borderWidth: 1.0,
                                            borderRadius: 10.0,
                                            margin:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    12.0, 0.0, 12.0, 0.0),
                                            hidesUnderline: true,
                                            isOverButton: false,
                                            isSearchable: false,
                                            isMultiSelect: false,
                                            labelText: 'Cylinder',
                                            labelTextStyle: TextStyle(),
                                          ),
                                        ),
                                        Expanded(
                                          child: FlutterFlowDropDown<String>(
                                            controller: _model
                                                    .leftCylinderDropdownValueController ??=
                                                FormFieldController<String>(
                                                    null),
                                            options: [
                                              '-3.00',
                                              '-2.75',
                                              '-2.50',
                                              '-2.25',
                                              '-2.00',
                                              '-1.75',
                                              '-1.50',
                                              '-1.25',
                                              '-1.00',
                                              '-0.75',
                                              '-0.50',
                                              '-0.25',
                                              '0.00',
                                              '+0.25',
                                              '+0.50',
                                              '+0.75',
                                              '+1.00',
                                              '+1.25',
                                              '+1.50',
                                              '+1.75',
                                              '+2.00',
                                              '+2.25',
                                              '+2.50',
                                              '+2.75',
                                              '+3.00',
                                              '+3.25',
                                              '+3.50',
                                              '+3.75',
                                              '+4.00',
                                              '+4.25',
                                              '+4.50',
                                              '+4.75',
                                              '+5.00'
                                            ],
                                            onChanged: (val) async {
                                              safeSetState(() => _model
                                                      .leftCylinderDropdownValue =
                                                  val);
                                              logFirebaseEvent(
                                                  'SELECT_LENS_leftCylinderDropdown_ON_FORM');
                                              logFirebaseEvent(
                                                  'leftCylinderDropdown_update_page_state');
                                              _model.leftCylinder = _model
                                                  .leftCylinderDropdownValue;
                                              safeSetState(() {});
                                            },
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                      ),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .fontStyle,
                                                    ),
                                            hintText: 'Select cylinder',
                                            icon: Icon(
                                              Icons.keyboard_arrow_down_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 24.0,
                                            ),
                                            fillColor: Colors.white,
                                            elevation: 2.0,
                                            borderColor:
                                                FlutterFlowTheme.of(context)
                                                    .lensBorder,
                                            focusBorderColor:
                                                FlutterFlowTheme.of(context)
                                                    .lensBlue,
                                            borderWidth: 1.0,
                                            borderRadius: 10.0,
                                            margin:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    12.0, 0.0, 12.0, 0.0),
                                            hidesUnderline: true,
                                            isOverButton: false,
                                            isSearchable: false,
                                            isMultiSelect: false,
                                            labelText: 'Cylinder',
                                            labelTextStyle: TextStyle(),
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 10.0)),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Expanded(
                                          child: TextFormField(
                                            controller: _model
                                                .rightAxisInputTextController,
                                            focusNode:
                                                _model.rightAxisInputFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.rightAxisInputTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                logFirebaseEvent(
                                                    'SELECT_LENS_rightAxisInput_ON_TEXTFIELD_');
                                                logFirebaseEvent(
                                                    'rightAxisInput_update_page_state');
                                                _model.rightAxis = _model
                                                    .rightAxisInputTextController
                                                    .text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText: 'Axis',
                                              hintText: '0 - 180',
                                              enabledBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensBorder,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensBlue,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              errorBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: Color(0x00000000),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: Color(0x00000000),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              filled: true,
                                              fillColor: Colors.white,
                                            ),
                                            style: TextStyle(),
                                            maxLines: null,
                                            keyboardType:
                                                (FFKeyboardType.number)
                                                    .flutterValue,
                                            validator: _model
                                                .rightAxisInputTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ),
                                        Expanded(
                                          child: TextFormField(
                                            controller: _model
                                                .leftAxisInputTextController,
                                            focusNode:
                                                _model.leftAxisInputFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.leftAxisInputTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                logFirebaseEvent(
                                                    'SELECT_LENS_leftAxisInput_ON_TEXTFIELD_C');
                                                logFirebaseEvent(
                                                    'leftAxisInput_update_page_state');
                                                _model.leftAxis = _model
                                                    .leftAxisInputTextController
                                                    .text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText: 'Axis',
                                              hintText: '0 - 180',
                                              enabledBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensBorder,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensBlue,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              errorBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: Color(0x00000000),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: Color(0x00000000),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              filled: true,
                                              fillColor: Colors.white,
                                            ),
                                            style: TextStyle(),
                                            maxLines: null,
                                            keyboardType:
                                                (FFKeyboardType.number)
                                                    .flutterValue,
                                            validator: _model
                                                .leftAxisInputTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 10.0)),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Expanded(
                                          child: TextFormField(
                                            controller: _model
                                                .rightAddInputTextController,
                                            focusNode:
                                                _model.rightAddInputFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.rightAddInputTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                logFirebaseEvent(
                                                    'SELECT_LENS_rightAddInput_ON_TEXTFIELD_C');
                                                logFirebaseEvent(
                                                    'rightAddInput_update_page_state');
                                                _model.rightAdd = _model
                                                    .rightAddInputTextController
                                                    .text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText: 'ADD',
                                              hintText: '+0.75 to +3.50',
                                              enabledBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensBorder,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensBlue,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              errorBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: Color(0x00000000),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: Color(0x00000000),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              filled: true,
                                              fillColor: Colors.white,
                                            ),
                                            style: TextStyle(),
                                            maxLines: null,
                                            keyboardType:
                                                (FFKeyboardType.decimal)
                                                    .flutterValue,
                                            validator: _model
                                                .rightAddInputTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ),
                                        Expanded(
                                          child: TextFormField(
                                            controller: _model
                                                .leftAddInputTextController,
                                            focusNode:
                                                _model.leftAddInputFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.leftAddInputTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                logFirebaseEvent(
                                                    'SELECT_LENS_leftAddInput_ON_TEXTFIELD_CH');
                                                logFirebaseEvent(
                                                    'leftAddInput_update_page_state');
                                                _model.leftAdd = _model
                                                    .leftAddInputTextController
                                                    .text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText: 'ADD',
                                              hintText: '+0.75 to +3.50',
                                              enabledBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensBorder,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensBlue,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              errorBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: Color(0x00000000),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: Color(0x00000000),
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              filled: true,
                                              fillColor: Colors.white,
                                            ),
                                            style: TextStyle(),
                                            maxLines: null,
                                            keyboardType:
                                                (FFKeyboardType.decimal)
                                                    .flutterValue,
                                            validator: _model
                                                .leftAddInputTextControllerValidator
                                                .asValidator(context),
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 10.0)),
                                    ),
                                    TextFormField(
                                      controller: _model
                                          .prescriptionPdInputTextController,
                                      focusNode:
                                          _model.prescriptionPdInputFocusNode,
                                      onChanged: (_) => EasyDebounce.debounce(
                                        '_model.prescriptionPdInputTextController',
                                        Duration(milliseconds: 2000),
                                        () async {
                                          logFirebaseEvent(
                                              'SELECT_LENS_prescriptionPdInput_ON_TEXTF');
                                          logFirebaseEvent(
                                              'prescriptionPdInput_update_page_state');
                                          _model.prescriptionPd = _model
                                              .prescriptionPdInputTextController
                                              .text;
                                          safeSetState(() {});
                                        },
                                      ),
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText: 'PD (Pupillary Distance)',
                                        hintText: 'e.g. 62 mm',
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .lensBorder,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: FlutterFlowTheme.of(context)
                                                .lensBlue,
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                        ),
                                        filled: true,
                                        fillColor: Colors.white,
                                      ),
                                      style: TextStyle(),
                                      maxLines: null,
                                      keyboardType:
                                          (FFKeyboardType.decimal).flutterValue,
                                      validator: _model
                                          .prescriptionPdInputTextControllerValidator
                                          .asValidator(context),
                                    ),
                                  ].divide(SizedBox(height: 12.0)),
                                ),
                              ),
                            ),
                          if ((_model.currentStep == 3) &&
                              (_model.selectedPrescription ==
                                  'Upload Prescription'))
                            Container(
                              decoration: BoxDecoration(
                                color: Color(0xFFF8FAFD),
                                borderRadius: BorderRadius.circular(16.0),
                                border: Border.all(
                                  color:
                                      FlutterFlowTheme.of(context).lensBorder,
                                  width: 1.0,
                                ),
                              ),
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.start).flutterValue,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.center)
                                          .flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Text(
                                      'Upload prescription',
                                      style: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .lensInk,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                    ),
                                    Text(
                                      'Choose JPG, JPEG, PNG or PDF (max 5 MB). Your file is uploaded securely.',
                                      maxLines: 3,
                                      style: FlutterFlowTheme.of(context)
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
                                                .lensMuted,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Expanded(
                                          child: FFButtonWidget(
                                            onPressed: () async {
                                              logFirebaseEvent(
                                                  'SELECT_LENS_PAGE_PAGE_Button_ON_TAP');
                                              logFirebaseEvent(
                                                  'Button_store_media_for_upload');
                                              final selectedFiles =
                                                  await selectFiles(
                                                multiFile: false,
                                              );
                                              if (selectedFiles != null) {
                                                safeSetState(() => _model
                                                        .isDataUploading_prescriptionGallery =
                                                    true);
                                                var selectedUploadedFiles =
                                                    <FFUploadedFile>[];

                                                try {
                                                  selectedUploadedFiles =
                                                      selectedFiles
                                                          .map((m) =>
                                                              FFUploadedFile(
                                                                name: m
                                                                    .storagePath
                                                                    .split('/')
                                                                    .last,
                                                                bytes: m.bytes,
                                                                originalFilename:
                                                                    m.originalFilename,
                                                              ))
                                                          .toList();
                                                } finally {
                                                  _model.isDataUploading_prescriptionGallery =
                                                      false;
                                                }
                                                if (selectedUploadedFiles
                                                        .length ==
                                                    selectedFiles.length) {
                                                  safeSetState(() {
                                                    _model.uploadedLocalFile_prescriptionGallery =
                                                        selectedUploadedFiles
                                                            .first;
                                                  });
                                                } else {
                                                  safeSetState(() {});
                                                  return;
                                                }
                                              }

                                              logFirebaseEvent(
                                                  'Button_update_page_state');
                                              _model.prescriptionLocalFile = _model
                                                  .uploadedLocalFile_prescriptionGallery;
                                              safeSetState(() {});
                                              if (_model.prescriptionLocalFile !=
                                                      null &&
                                                  (_model.prescriptionLocalFile
                                                          ?.bytes?.isNotEmpty ??
                                                      false)) {
                                                logFirebaseEvent(
                                                    'Button_custom_action');
                                                _model.prescriptionJwt =
                                                    await actions.getWooJwt(
                                                  context,
                                                );
                                                if ((_model.prescriptionJwt ==
                                                            null ||
                                                        _model.prescriptionJwt ==
                                                            '') ||
                                                    (_model.prescriptionJwt ==
                                                        '')) {
                                                  logFirebaseEvent(
                                                      'Button_show_snack_bar');
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        'Please login again',
                                                        style: TextStyle(),
                                                      ),
                                                      duration: Duration(
                                                          milliseconds: 4000),
                                                    ),
                                                  );
                                                } else {
                                                  logFirebaseEvent(
                                                      'Button_custom_action');
                                                  _model.galleryUploadResult =
                                                      await actions
                                                          .uploadPrescription(
                                                    context,
                                                    _model
                                                        .prescriptionLocalFile,
                                                    _model.prescriptionJwt!,
                                                  );
                                                  if (functions.uploadResultSuccess(
                                                          _model
                                                              .galleryUploadResult!) &&
                                                      (functions.uploadResultFileId(
                                                              _model
                                                                  .galleryUploadResult!) !=
                                                          '')) {
                                                    logFirebaseEvent(
                                                        'Button_update_page_state');
                                                    _model.prescriptionUrl = functions
                                                        .uploadResultFileId(_model
                                                            .galleryUploadResult!);
                                                    safeSetState(() {});
                                                    logFirebaseEvent(
                                                        'Button_update_page_state');
                                                    _model.hasPrescriptionFile =
                                                        true;
                                                    safeSetState(() {});
                                                  } else {
                                                    logFirebaseEvent(
                                                        'Button_update_page_state');
                                                    _model.prescriptionUrl = '';
                                                    safeSetState(() {});
                                                    logFirebaseEvent(
                                                        'Button_update_page_state');
                                                    _model.hasPrescriptionFile =
                                                        false;
                                                    safeSetState(() {});
                                                    logFirebaseEvent(
                                                        'Button_show_snack_bar');
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'Upload failed: ${functions.uploadResultError(_model.galleryUploadResult!)} (HTTP ${functions.uploadResultStatusCode(_model.galleryUploadResult!).toString()})',
                                                          style: TextStyle(),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                      ),
                                                    );
                                                  }
                                                }
                                              }

                                              safeSetState(() {});
                                            },
                                            text: 'Upload prescription',
                                            options: FFButtonOptions(
                                              height: 48.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: Colors.transparent,
                                              textStyle: TextStyle(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lensBlue,
                                              ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lensBlue,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12.0),
                                            ),
                                          ),
                                        ),
                                      ].divide(SizedBox(width: 8.0)),
                                    ),
                                    if (_model.hasPrescriptionFile ?? true)
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            (FFMainAxisAlignment.start)
                                                .flutterValue,
                                        crossAxisAlignment:
                                            (FFCrossAxisAlignment.center)
                                                .flutterValue,
                                        textBaseline: TextBaseline.alphabetic,
                                        children: [
                                          if (_model.hasPrescriptionFile ??
                                              true)
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
                                              child: Image.memory(
                                                _model.prescriptionLocalFile
                                                        ?.bytes ??
                                                    Uint8List.fromList([]),
                                                height: 160.0,
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          if (_model.hasPrescriptionFile ??
                                              true)
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  (FFMainAxisAlignment.start)
                                                      .flutterValue,
                                              crossAxisAlignment:
                                                  (FFCrossAxisAlignment.center)
                                                      .flutterValue,
                                              textBaseline:
                                                  TextBaseline.alphabetic,
                                              children: [
                                                Icon(
                                                  Icons.verified_rounded,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .lensBlue,
                                                  size: 24.0,
                                                ),
                                                Text(
                                                  'Prescription uploaded',
                                                  style: TextStyle(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .lensInk,
                                                  ),
                                                ),
                                              ].divide(SizedBox(width: 8.0)),
                                            ),
                                        ].divide(SizedBox(height: 8.0)),
                                      ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        if (_model.hasPrescriptionFile ?? true)
                                          FFButtonWidget(
                                            onPressed: () async {
                                              logFirebaseEvent(
                                                  'SELECT_LENS_PAGE_PAGE_Button_ON_TAP');
                                              logFirebaseEvent(
                                                  'Button_store_file_for_upload');
                                              final selectedFiles =
                                                  await selectFiles(
                                                multiFile: false,
                                              );
                                              if (selectedFiles != null) {
                                                safeSetState(() => _model
                                                        .isDataUploading_prescriptionChange =
                                                    true);
                                                var selectedUploadedFiles =
                                                    <FFUploadedFile>[];

                                                try {
                                                  selectedUploadedFiles =
                                                      selectedFiles
                                                          .map((m) =>
                                                              FFUploadedFile(
                                                                name: m
                                                                    .storagePath
                                                                    .split('/')
                                                                    .last,
                                                                bytes: m.bytes,
                                                                originalFilename:
                                                                    m.originalFilename,
                                                              ))
                                                          .toList();
                                                } finally {
                                                  _model.isDataUploading_prescriptionChange =
                                                      false;
                                                }
                                                if (selectedUploadedFiles
                                                        .length ==
                                                    selectedFiles.length) {
                                                  safeSetState(() {
                                                    _model.uploadedLocalFile_prescriptionChange =
                                                        selectedUploadedFiles
                                                            .first;
                                                  });
                                                } else {
                                                  safeSetState(() {});
                                                  return;
                                                }
                                              }

                                              logFirebaseEvent(
                                                  'Button_update_page_state');
                                              _model.prescriptionLocalFile = _model
                                                  .uploadedLocalFile_prescriptionChange;
                                              safeSetState(() {});
                                              if (_model.prescriptionLocalFile !=
                                                      null &&
                                                  (_model.prescriptionLocalFile
                                                          ?.bytes?.isNotEmpty ??
                                                      false)) {
                                                logFirebaseEvent(
                                                    'Button_custom_action');
                                                _model.prescriptionJwt3 =
                                                    await actions.getWooJwt(
                                                  context,
                                                );
                                                if ((_model.prescriptionJwt3 ==
                                                            null ||
                                                        _model.prescriptionJwt3 ==
                                                            '') ||
                                                    (_model.prescriptionJwt3 ==
                                                        '')) {
                                                  logFirebaseEvent(
                                                      'Button_show_snack_bar');
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        'Please login again',
                                                        style: TextStyle(),
                                                      ),
                                                      duration: Duration(
                                                          milliseconds: 4000),
                                                    ),
                                                  );
                                                } else {
                                                  logFirebaseEvent(
                                                      'Button_custom_action');
                                                  _model.changeUploadResult =
                                                      await actions
                                                          .uploadPrescription(
                                                    context,
                                                    _model
                                                        .prescriptionLocalFile,
                                                    _model.prescriptionJwt3!,
                                                  );
                                                  if (functions.uploadResultSuccess(
                                                          _model
                                                              .changeUploadResult!) &&
                                                      (functions.uploadResultFileId(
                                                              _model
                                                                  .changeUploadResult!) !=
                                                          '')) {
                                                    logFirebaseEvent(
                                                        'Button_update_page_state');
                                                    _model.prescriptionUrl = functions
                                                        .uploadResultFileId(_model
                                                            .changeUploadResult!);
                                                    safeSetState(() {});
                                                    logFirebaseEvent(
                                                        'Button_update_page_state');
                                                    _model.hasPrescriptionFile =
                                                        true;
                                                    safeSetState(() {});
                                                  } else {
                                                    logFirebaseEvent(
                                                        'Button_update_page_state');
                                                    _model.prescriptionUrl = '';
                                                    safeSetState(() {});
                                                    logFirebaseEvent(
                                                        'Button_update_page_state');
                                                    _model.hasPrescriptionFile =
                                                        false;
                                                    safeSetState(() {});
                                                    logFirebaseEvent(
                                                        'Button_show_snack_bar');
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          'Upload failed: ${functions.uploadResultError(_model.changeUploadResult!)} (HTTP ${functions.uploadResultStatusCode(_model.changeUploadResult!).toString()})',
                                                          style: TextStyle(),
                                                        ),
                                                        duration: Duration(
                                                            milliseconds: 4000),
                                                      ),
                                                    );
                                                  }
                                                }
                                              }

                                              safeSetState(() {});
                                            },
                                            text: 'Change',
                                            options: FFButtonOptions(
                                              height: 44.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: Colors.transparent,
                                              textStyle: TextStyle(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lensBlue,
                                              ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lensBlue,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12.0),
                                            ),
                                          ),
                                        if (_model.hasPrescriptionFile ?? true)
                                          FFButtonWidget(
                                            onPressed: () async {
                                              logFirebaseEvent(
                                                  'SELECT_LENS_PAGE_PAGE_Button_ON_TAP');
                                              logFirebaseEvent(
                                                  'Button_clear_uploaded_data');
                                              safeSetState(() {
                                                _model.isDataUploading_prescriptionGallery =
                                                    false;
                                                _model.uploadedLocalFile_prescriptionGallery =
                                                    FFUploadedFile(
                                                        bytes:
                                                            Uint8List.fromList(
                                                                []),
                                                        originalFilename: '');
                                              });

                                              logFirebaseEvent(
                                                  'Button_clear_uploaded_data');
                                              safeSetState(() {
                                                _model.isDataUploading_prescriptionChange =
                                                    false;
                                                _model.uploadedLocalFile_prescriptionChange =
                                                    FFUploadedFile(
                                                        bytes:
                                                            Uint8List.fromList(
                                                                []),
                                                        originalFilename: '');
                                              });

                                              logFirebaseEvent(
                                                  'Button_update_page_state');
                                              _model.prescriptionUrl = '';
                                              safeSetState(() {});
                                              logFirebaseEvent(
                                                  'Button_update_page_state');
                                              _model.hasPrescriptionFile =
                                                  false;
                                              safeSetState(() {});
                                            },
                                            text: 'Remove',
                                            options: FFButtonOptions(
                                              height: 44.0,
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              iconPadding: EdgeInsetsDirectional
                                                  .fromSTEB(0.0, 0.0, 0.0, 0.0),
                                              color: Colors.transparent,
                                              textStyle: TextStyle(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lensMuted,
                                              ),
                                              elevation: 0.0,
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .lensMuted,
                                                width: 1.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12.0),
                                            ),
                                          ),
                                      ].divide(SizedBox(width: 8.0)),
                                    ),
                                    Text(
                                      _model.prescriptionUrl != ''
                                          ? 'Uploaded'
                                          : '',
                                      maxLines: 3,
                                      style: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelSmall
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .lensMuted,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
                                    ),
                                  ].divide(SizedBox(height: 12.0)),
                                ),
                              ),
                            ),
                          if ((_model.currentStep == 3) &&
                              (_model.selectedPrescription ==
                                  'I\'ll Send Later'))
                            Container(
                              decoration: BoxDecoration(
                                color: Color(0xFFF8FAFD),
                                borderRadius: BorderRadius.circular(14.0),
                                border: Border.all(
                                  color:
                                      FlutterFlowTheme.of(context).lensBorder,
                                  width: 1.0,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(14.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.start).flutterValue,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.center)
                                          .flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Theme(
                                      data: ThemeData(
                                        checkboxTheme: CheckboxThemeData(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4.0),
                                          ),
                                        ),
                                        unselectedWidgetColor:
                                            FlutterFlowTheme.of(context)
                                                .secondaryText,
                                      ),
                                      child: Checkbox(
                                        value: _model.checkboxValue ??=
                                            _model.prescriptionAcknowledged!,
                                        onChanged: (newValue) async {
                                          safeSetState(() =>
                                              _model.checkboxValue = newValue!);
                                          if (newValue!) {
                                            logFirebaseEvent(
                                                'SELECT_LENS_Checkbox_ON_TOGGLE_ON');
                                            logFirebaseEvent(
                                                'Checkbox_update_page_state');
                                            _model.prescriptionAcknowledged =
                                                valueOrDefault<bool>(
                                              _model.checkboxValue,
                                              false,
                                            );
                                            safeSetState(() {});
                                          } else {
                                            logFirebaseEvent(
                                                'SELECT_LENS_Checkbox_ON_TOGGLE_OFF');
                                            logFirebaseEvent(
                                                'Checkbox_update_page_state');
                                            _model.prescriptionAcknowledged =
                                                valueOrDefault<bool>(
                                              _model.checkboxValue,
                                              false,
                                            );
                                            safeSetState(() {});
                                          }
                                        },
                                        side: (FlutterFlowTheme.of(context)
                                                    .secondaryText !=
                                                null)
                                            ? BorderSide(
                                                width: 2,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText!,
                                              )
                                            : null,
                                        activeColor:
                                            FlutterFlowTheme.of(context)
                                                .lensBlue,
                                        checkColor: Colors.white,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        'I understand that I will need to provide my prescription later.',
                                        maxLines: 3,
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
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .lensInk,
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
                                  ].divide(SizedBox(width: 10.0)),
                                ),
                              ),
                            ),
                        ].divide(SizedBox(height: 12.0)),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0xFFF1F5FB),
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
                              Icon(
                                Icons.info_outline_rounded,
                                color: FlutterFlowTheme.of(context).lensBlue,
                                size: 18.0,
                              ),
                              Expanded(
                                child: Text(
                                  'Not sure? Our optical team can help you choose.',
                                  maxLines: 2,
                                  style: FlutterFlowTheme.of(context)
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
                                            .lensMuted,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .fontStyle,
                                      ),
                                ),
                              ),
                            ].divide(SizedBox(width: 10.0)),
                          ),
                        ),
                      ),
                    ].divide(SizedBox(height: 22.0)),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).lensSurface,
                ),
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 12.0, 20.0, 16.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.center).flutterValue,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      if (_model.currentStep! > 1)
                        FFButtonWidget(
                          onPressed: () async {
                            logFirebaseEvent(
                                'SELECT_LENS_PAGE_PAGE_Button_ON_TAP');
                            if (_model.currentStep! > 1) {
                              logFirebaseEvent('Button_update_page_state');
                              _model.currentStep = _model.currentStep! + -1;
                              safeSetState(() {});
                            }
                          },
                          text: 'Back',
                          options: FFButtonOptions(
                            width: 104.0,
                            height: 52.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Colors.transparent,
                            textStyle: TextStyle(
                              color: FlutterFlowTheme.of(context).lensBlue,
                            ),
                            elevation: 0.0,
                            borderSide: BorderSide(
                              color: FlutterFlowTheme.of(context).lensBlue,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ),
                      Expanded(
                        child: FFButtonWidget(
                          onPressed: !_model.canContinue!
                              ? null
                              : () async {
                                  logFirebaseEvent(
                                      'SELECT_LENS_PAGE_PAGE_Button_ON_TAP');
                                  if (_model.currentStep! < 3) {
                                    logFirebaseEvent(
                                        'Button_update_page_state');
                                    _model.currentStep =
                                        _model.currentStep! + 1;
                                    safeSetState(() {});
                                  } else {
                                    if (((_model.selectedLensType ==
                                                'Single Vision') ||
                                            (_model.selectedLensType ==
                                                'Progressive')) &&
                                        (!_model.lensPricingLoaded! ||
                                            (_model.selectedOfferPrice ==
                                                ''))) {
                                      logFirebaseEvent('Button_show_snack_bar');
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Lens pricing is not ready. Please try again.',
                                            style: TextStyle(),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                        ),
                                      );
                                      return;
                                    }
                                    if (_model.selectedPrescription == '') {
                                      logFirebaseEvent('Button_show_snack_bar');
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Please enter your prescription, upload your prescription, or select Later to continue.',
                                            style: TextStyle(),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                        ),
                                      );
                                      return;
                                    }
                                    if ((_model.selectedPrescription ==
                                            'Enter Power') &&
                                        (_model.rightSphere == '') &&
                                        (_model.rightCylinder == '')) {
                                      logFirebaseEvent('Button_show_snack_bar');
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Enter a Right Eye SPH or CYL value. AXIS cannot be entered without CYL.',
                                            style: TextStyle(),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                        ),
                                      );
                                      return;
                                    }
                                    if ((_model.selectedPrescription ==
                                            'Enter Power') &&
                                        (_model.rightAxis != '') &&
                                        (_model.rightCylinder == '')) {
                                      logFirebaseEvent('Button_show_snack_bar');
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Right Eye AXIS requires a CYL value.',
                                            style: TextStyle(),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                        ),
                                      );
                                      return;
                                    }
                                    if ((_model.selectedPrescription ==
                                            'Enter Power') &&
                                        (_model.leftSphere == '') &&
                                        (_model.leftCylinder == '')) {
                                      logFirebaseEvent('Button_show_snack_bar');
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Enter a Left Eye SPH or CYL value. AXIS cannot be entered without CYL.',
                                            style: TextStyle(),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                        ),
                                      );
                                      return;
                                    }
                                    if ((_model.selectedPrescription ==
                                            'Enter Power') &&
                                        (_model.leftAxis != '') &&
                                        (_model.leftCylinder == '')) {
                                      logFirebaseEvent('Button_show_snack_bar');
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Left Eye AXIS requires a CYL value.',
                                            style: TextStyle(),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                        ),
                                      );
                                      return;
                                    }
                                    if ((_model.selectedPrescription ==
                                            'Upload Prescription') &&
                                        (!_model.hasPrescriptionFile! ||
                                            (_model.prescriptionUrl == ''))) {
                                      logFirebaseEvent('Button_show_snack_bar');
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Please upload a prescription to continue.',
                                            style: TextStyle(),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                        ),
                                      );
                                      return;
                                    }
                                    logFirebaseEvent('Button_update_app_state');
                                    FFAppState().selectedLensProductId =
                                        valueOrDefault<int>(
                                      widget!.productId,
                                      0,
                                    );
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_update_app_state');
                                    FFAppState().selectedLensBrand =
                                        _model.pricingBrand!;
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_update_app_state');
                                    FFAppState().selectedLensType =
                                        _model.selectedLensType!;
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_update_app_state');
                                    FFAppState().selectedLensPackage =
                                        _model.selectedPackage!;
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_action_block');
                                    await _model
                                        .updateSelectedLensPrice(context);
                                    logFirebaseEvent('Button_update_app_state');
                                    FFAppState().selectedLensRegularPrice =
                                        _model.selectedRegularPrice!;
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_update_app_state');
                                    FFAppState().selectedLensOfferPrice =
                                        _model.selectedOfferPrice!;
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_update_app_state');
                                    FFAppState().selectedPrescriptionMethod =
                                        _model.selectedPrescription ==
                                                'I\'ll Send Later'
                                            ? 'later'
                                            : _model.selectedPrescription!;
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_update_app_state');
                                    FFAppState().selectedPrescriptionUrl =
                                        _model.prescriptionUrl!;
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_update_app_state');
                                    FFAppState()
                                            .selectedPrescriptionRightSphere =
                                        _model.rightSphere!;
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_update_app_state');
                                    FFAppState()
                                            .selectedPrescriptionLeftSphere =
                                        _model.leftSphere!;
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_update_app_state');
                                    FFAppState()
                                            .selectedPrescriptionRightCylinder =
                                        _model.rightCylinder!;
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_update_app_state');
                                    FFAppState()
                                            .selectedPrescriptionLeftCylinder =
                                        _model.leftCylinder!;
                                    safeSetState(() {});
                                    if (_model.selectedPrescription ==
                                        'Enter Power') {
                                      logFirebaseEvent(
                                          'Button_update_app_state');
                                      FFAppState()
                                              .selectedPrescriptionRightAxis =
                                          _model.rightAxis!;
                                      safeSetState(() {});
                                      logFirebaseEvent(
                                          'Button_update_app_state');
                                      FFAppState()
                                              .selectedPrescriptionLeftAxis =
                                          _model.leftAxis!;
                                      safeSetState(() {});
                                      logFirebaseEvent(
                                          'Button_update_app_state');
                                      FFAppState()
                                              .selectedPrescriptionRightAdd =
                                          _model.rightAdd!;
                                      safeSetState(() {});
                                      logFirebaseEvent(
                                          'Button_update_app_state');
                                      FFAppState().selectedPrescriptionLeftAdd =
                                          _model.leftAdd!;
                                      safeSetState(() {});
                                      logFirebaseEvent(
                                          'Button_update_app_state');
                                      FFAppState().selectedPrescriptionPd =
                                          _model.prescriptionPd!;
                                      safeSetState(() {});
                                    } else {
                                      logFirebaseEvent(
                                          'Button_update_app_state');
                                      FFAppState()
                                          .selectedPrescriptionRightAxis = '';
                                      safeSetState(() {});
                                      logFirebaseEvent(
                                          'Button_update_app_state');
                                      FFAppState()
                                          .selectedPrescriptionLeftAxis = '';
                                      safeSetState(() {});
                                      logFirebaseEvent(
                                          'Button_update_app_state');
                                      FFAppState()
                                          .selectedPrescriptionRightAdd = '';
                                      safeSetState(() {});
                                      logFirebaseEvent(
                                          'Button_update_app_state');
                                      FFAppState().selectedPrescriptionLeftAdd =
                                          '';
                                      safeSetState(() {});
                                      logFirebaseEvent(
                                          'Button_update_app_state');
                                      FFAppState().selectedPrescriptionPd = '';
                                      safeSetState(() {});
                                    }

                                    logFirebaseEvent('Button_update_app_state');
                                    FFAppState()
                                            .selectedPrescriptionAcknowledged =
                                        _model.prescriptionAcknowledged!;
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_custom_action');
                                    await actions.wooAddCartItem(
                                      context,
                                      widget!.productId!,
                                      1,
                                      FFAppState().cartToken,
                                      true,
                                      FFAppState().selectedLensType,
                                      FFAppState().selectedLensBrand,
                                      FFAppState().selectedLensPackage,
                                      FFAppState().selectedPrescriptionMethod,
                                      FFAppState()
                                          .selectedPrescriptionRightSphere,
                                      FFAppState()
                                          .selectedPrescriptionRightCylinder,
                                      FFAppState()
                                          .selectedPrescriptionRightAxis,
                                      FFAppState().selectedPrescriptionRightAdd,
                                      FFAppState()
                                          .selectedPrescriptionLeftSphere,
                                      FFAppState()
                                          .selectedPrescriptionLeftCylinder,
                                      FFAppState().selectedPrescriptionLeftAxis,
                                      FFAppState().selectedPrescriptionLeftAdd,
                                      FFAppState().selectedPrescriptionPd,
                                      FFAppState().selectedPrescriptionUrl,
                                    );
                                  }
                                },
                          text: _model.currentStep == 3
                              ? 'Finish selection'
                              : 'Continue',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 52.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).lensBlue,
                            textStyle: TextStyle(
                              color: Colors.white,
                            ),
                            borderRadius: BorderRadius.circular(14.0),
                          ),
                        ),
                      ),
                    ].divide(SizedBox(width: 10.0)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
