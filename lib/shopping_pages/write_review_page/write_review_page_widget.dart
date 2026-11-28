import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';
import 'write_review_page_model.dart';
export 'write_review_page_model.dart';

/// DSL page WriteReviewPage
class WriteReviewPageWidget extends StatefulWidget {
  const WriteReviewPageWidget({
    super.key,
    this.productId,
    this.productName,
    this.productImage,
  });

  final int? productId;
  final String? productName;
  final String? productImage;

  static String routeName = 'WriteReviewPage';
  static String routePath = 'write-review';

  @override
  State<WriteReviewPageWidget> createState() => _WriteReviewPageWidgetState();
}

class _WriteReviewPageWidgetState extends State<WriteReviewPageWidget> {
  late WriteReviewPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WriteReviewPageModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'WriteReviewPage'});
    _model.reviewTextInputTextController ??= TextEditingController();
    _model.reviewTextInputFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Colors.white,
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
            crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(12.0, 8.0, 16.0, 8.0),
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
                        Icons.close,
                        color: FlutterFlowTheme.of(context).primaryText,
                        size: 22.0,
                      ),
                      onPressed: () async {
                        logFirebaseEvent(
                            'WRITE_REVIEW_PAGE_PAGE_IconButton_ON_TAP');
                        logFirebaseEvent('IconButton_navigate_back');
                        context.safePop();
                      },
                    ),
                    Expanded(
                      child: Text(
                        'Share your experience',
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
                              color: FlutterFlowTheme.of(context).primaryText,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontStyle,
                            ),
                      ),
                    ),
                  ].divide(SizedBox(width: 12.0)),
                ),
              ),
              if (!_model.submitted!)
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: ListView(
                      padding: EdgeInsets.zero,
                      primary: false,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            if (widget!.productImage != '')
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10.0),
                                child: CachedNetworkImage(
                                  fadeInDuration: Duration(milliseconds: 500),
                                  fadeOutDuration: Duration(milliseconds: 500),
                                  imageUrl: widget!.productImage!,
                                  width: 68.0,
                                  height: 68.0,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            Expanded(
                              child: Text(
                                widget!.productName != ''
                                    ? widget!.productName!
                                    : 'Product',
                                maxLines: 2,
                                style: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                              ),
                            ),
                          ].divide(SizedBox(width: 12.0)),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.spaceBetween).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                if (_model.rating! >= 1)
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'WRITE_REVIEW_PAGE_PAGE_Icon_ON_TAP');
                                      logFirebaseEvent(
                                          'Icon_update_page_state');
                                      _model.rating = 1;
                                      safeSetState(() {});
                                    },
                                    child: Icon(
                                      Icons.star_rounded,
                                      color: Color(0xFFFFC107),
                                      size: 38.0,
                                    ),
                                  ),
                                if (_model.rating! < 1)
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'WRITE_REVIEW_PAGE_PAGE_Icon_ON_TAP');
                                      logFirebaseEvent(
                                          'Icon_update_page_state');
                                      _model.rating = 1;
                                      safeSetState(() {});
                                    },
                                    child: Icon(
                                      Icons.star_border_rounded,
                                      color: Color(0xFFFFC107),
                                      size: 38.0,
                                    ),
                                  ),
                                Text(
                                  'Terrible',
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
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontStyle,
                                      ),
                                ),
                              ].divide(SizedBox(height: 5.0)),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                if (_model.rating! >= 2)
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'WRITE_REVIEW_PAGE_PAGE_Icon_ON_TAP');
                                      logFirebaseEvent(
                                          'Icon_update_page_state');
                                      _model.rating = 2;
                                      safeSetState(() {});
                                    },
                                    child: Icon(
                                      Icons.star_rounded,
                                      color: Color(0xFFFFC107),
                                      size: 38.0,
                                    ),
                                  ),
                                if (_model.rating! < 2)
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'WRITE_REVIEW_PAGE_PAGE_Icon_ON_TAP');
                                      logFirebaseEvent(
                                          'Icon_update_page_state');
                                      _model.rating = 2;
                                      safeSetState(() {});
                                    },
                                    child: Icon(
                                      Icons.star_border_rounded,
                                      color: Color(0xFFFFC107),
                                      size: 38.0,
                                    ),
                                  ),
                                Text(
                                  'Bad',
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
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontStyle,
                                      ),
                                ),
                              ].divide(SizedBox(height: 5.0)),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                if (_model.rating! >= 3)
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'WRITE_REVIEW_PAGE_PAGE_Icon_ON_TAP');
                                      logFirebaseEvent(
                                          'Icon_update_page_state');
                                      _model.rating = 3;
                                      safeSetState(() {});
                                    },
                                    child: Icon(
                                      Icons.star_rounded,
                                      color: Color(0xFFFFC107),
                                      size: 38.0,
                                    ),
                                  ),
                                if (_model.rating! < 3)
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'WRITE_REVIEW_PAGE_PAGE_Icon_ON_TAP');
                                      logFirebaseEvent(
                                          'Icon_update_page_state');
                                      _model.rating = 3;
                                      safeSetState(() {});
                                    },
                                    child: Icon(
                                      Icons.star_border_rounded,
                                      color: Color(0xFFFFC107),
                                      size: 38.0,
                                    ),
                                  ),
                                Text(
                                  'Okay',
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
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontStyle,
                                      ),
                                ),
                              ].divide(SizedBox(height: 5.0)),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                if (_model.rating! >= 4)
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'WRITE_REVIEW_PAGE_PAGE_Icon_ON_TAP');
                                      logFirebaseEvent(
                                          'Icon_update_page_state');
                                      _model.rating = 4;
                                      safeSetState(() {});
                                    },
                                    child: Icon(
                                      Icons.star_rounded,
                                      color: Color(0xFFFFC107),
                                      size: 38.0,
                                    ),
                                  ),
                                if (_model.rating! < 4)
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'WRITE_REVIEW_PAGE_PAGE_Icon_ON_TAP');
                                      logFirebaseEvent(
                                          'Icon_update_page_state');
                                      _model.rating = 4;
                                      safeSetState(() {});
                                    },
                                    child: Icon(
                                      Icons.star_border_rounded,
                                      color: Color(0xFFFFC107),
                                      size: 38.0,
                                    ),
                                  ),
                                Text(
                                  'Good',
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
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontStyle,
                                      ),
                                ),
                              ].divide(SizedBox(height: 5.0)),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.center).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                if (_model.rating! >= 5)
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'WRITE_REVIEW_PAGE_PAGE_Icon_ON_TAP');
                                      logFirebaseEvent(
                                          'Icon_update_page_state');
                                      _model.rating = 5;
                                      safeSetState(() {});
                                    },
                                    child: Icon(
                                      Icons.star_rounded,
                                      color: Color(0xFFFFC107),
                                      size: 38.0,
                                    ),
                                  ),
                                if (_model.rating! < 5)
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'WRITE_REVIEW_PAGE_PAGE_Icon_ON_TAP');
                                      logFirebaseEvent(
                                          'Icon_update_page_state');
                                      _model.rating = 5;
                                      safeSetState(() {});
                                    },
                                    child: Icon(
                                      Icons.star_border_rounded,
                                      color: Color(0xFFFFC107),
                                      size: 38.0,
                                    ),
                                  ),
                                Text(
                                  'Great',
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
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontStyle,
                                      ),
                                ),
                              ].divide(SizedBox(height: 5.0)),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.start).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              'Add photos',
                              style: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                            ),
                            FFButtonWidget(
                              onPressed: (_model.uploading! ||
                                      (_model.imageIds.length >= 3))
                                  ? null
                                  : () async {
                                      logFirebaseEvent(
                                          'WRITE_REVIEW_PAGE_PAGE_Button_ON_TAP');
                                      var _shouldSetState = false;
                                      if (_model.imageIds.length >= 3) {
                                        logFirebaseEvent(
                                            'Button_show_snack_bar');
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'You can add up to 3 photos.',
                                              style: TextStyle(),
                                            ),
                                            duration:
                                                Duration(milliseconds: 4000),
                                          ),
                                        );
                                        if (_shouldSetState)
                                          safeSetState(() {});
                                        return;
                                      }
                                      logFirebaseEvent(
                                          'Button_update_page_state');
                                      _model.uploading = true;
                                      safeSetState(() {});
                                      logFirebaseEvent('Button_custom_action');
                                      _model.reviewImageJwt =
                                          await actions.getWooJwt(
                                        context,
                                      );
                                      _shouldSetState = true;
                                      if ((_model.reviewImageJwt == null ||
                                              _model.reviewImageJwt == '') ||
                                          (_model.reviewImageJwt == '')) {
                                        logFirebaseEvent(
                                            'Button_update_page_state');
                                        _model.uploading = false;
                                        safeSetState(() {});
                                        logFirebaseEvent(
                                            'Button_show_snack_bar');
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Sign in to upload review photos.',
                                              style: TextStyle(),
                                            ),
                                            duration:
                                                Duration(milliseconds: 4000),
                                            backgroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .error,
                                          ),
                                        );
                                        if (_shouldSetState)
                                          safeSetState(() {});
                                        return;
                                      }
                                      logFirebaseEvent('Button_custom_action');
                                      _model.reviewImageResult =
                                          await actions.uploadReviewImage(
                                        context,
                                        _model.reviewImageJwt!,
                                      );
                                      _shouldSetState = true;
                                      logFirebaseEvent(
                                          'Button_update_page_state');
                                      _model.uploadedReviewImageId =
                                          functions.reviewUploadId(
                                              _model.reviewImageResult!);
                                      safeSetState(() {});
                                      logFirebaseEvent(
                                          'Button_update_page_state');
                                      _model.uploadedReviewImageUrl =
                                          functions.reviewUploadUrl(
                                              _model.reviewImageResult!);
                                      safeSetState(() {});
                                      if ((_model.uploadedReviewImageId! > 0) &&
                                          (_model.uploadedReviewImageUrl !=
                                              '')) {
                                        logFirebaseEvent(
                                            'Button_update_page_state');
                                        _model.addToImageIds(
                                            _model.uploadedReviewImageId!);
                                        safeSetState(() {});
                                        logFirebaseEvent(
                                            'Button_update_page_state');
                                        _model.addToImageUrls(
                                            _model.uploadedReviewImageUrl!);
                                        safeSetState(() {});
                                      } else {
                                        logFirebaseEvent(
                                            'Button_show_snack_bar');
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Could not upload photo. Please try again.',
                                              style: TextStyle(),
                                            ),
                                            duration:
                                                Duration(milliseconds: 4000),
                                            backgroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .error,
                                          ),
                                        );
                                      }

                                      logFirebaseEvent(
                                          'Button_update_page_state');
                                      _model.uploading = false;
                                      safeSetState(() {});
                                      if (_shouldSetState) safeSetState(() {});
                                    },
                              text: 'Add photos',
                              icon: Icon(
                                Icons.add_a_photo_outlined,
                                size: 20.0,
                              ),
                              options: FFButtonOptions(
                                width: double.infinity,
                                height: 48.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                iconColor: Colors.white,
                                color: Colors.transparent,
                                textStyle: TextStyle(
                                  color: FlutterFlowTheme.of(context).lensBlue,
                                ),
                                elevation: 0.0,
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).lensBlue,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                            ),
                            if (_model.uploading ?? true)
                              CircularPercentIndicator(
                                percent: 0.0,
                                radius: 12.0,
                                animation: false,
                                animateFromLastPercent: true,
                              ),
                            Builder(
                              builder: (context) {
                                final imageUrl = _model.imageUrls.toList();

                                return Wrap(
                                  spacing: 8.0,
                                  runSpacing: 0.0,
                                  alignment: WrapAlignment.start,
                                  crossAxisAlignment: WrapCrossAlignment.start,
                                  direction: Axis.horizontal,
                                  runAlignment: WrapAlignment.start,
                                  verticalDirection: VerticalDirection.down,
                                  clipBehavior: Clip.none,
                                  children: List.generate(imageUrl.length,
                                      (imageUrlIndex) {
                                    final imageUrlItem =
                                        imageUrl[imageUrlIndex];
                                    return Stack(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          child: CachedNetworkImage(
                                            fadeInDuration:
                                                Duration(milliseconds: 500),
                                            fadeOutDuration:
                                                Duration(milliseconds: 500),
                                            imageUrl: imageUrlItem,
                                            width: 64.0,
                                            height: 64.0,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        Align(
                                          alignment:
                                              AlignmentDirectional(1.0, -1.0),
                                          child: FlutterFlowIconButton(
                                            buttonSize: 24.0,
                                            icon: Icon(
                                              Icons.close,
                                              color: Colors.white,
                                              size: 14.0,
                                            ),
                                            onPressed: () async {
                                              logFirebaseEvent(
                                                  'WRITE_REVIEW_PAGE_PAGE_IconButton_ON_TAP');
                                              logFirebaseEvent(
                                                  'IconButton_update_page_state');
                                              _model.imageIndex =
                                                  functions.reviewImageIndex(
                                                      _model.imageUrls.toList(),
                                                      imageUrlItem);
                                              safeSetState(() {});
                                              logFirebaseEvent(
                                                  'IconButton_update_page_state');
                                              _model.removeFromImageUrls(
                                                  imageUrlItem);
                                              safeSetState(() {});
                                              logFirebaseEvent(
                                                  'IconButton_update_page_state');
                                              _model.removeAtIndexFromImageIds(
                                                  _model.imageIndex!);
                                              safeSetState(() {});
                                            },
                                          ),
                                        ),
                                      ],
                                    );
                                  }),
                                );
                              },
                            ),
                          ].divide(SizedBox(height: 10.0)),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.start).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              'Tell us more',
                              style: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                            ),
                            TextFormField(
                              controller: _model.reviewTextInputTextController,
                              focusNode: _model.reviewTextInputFocusNode,
                              obscureText: false,
                              decoration: InputDecoration(
                                labelText: '',
                                hintText:
                                    'Share more details to help other customers',
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 1.0,
                                  ),
                                  borderRadius: BorderRadius.circular(12.0),
                                ),
                                filled: true,
                                fillColor:
                                    FlutterFlowTheme.of(context).lensCanvas,
                              ),
                              style: TextStyle(),
                              maxLines: 5,
                              minLines: 4,
                              validator: _model
                                  .reviewTextInputTextControllerValidator
                                  .asValidator(context),
                            ),
                          ].divide(SizedBox(height: 8.0)),
                        ),
                        FFButtonWidget(
                          onPressed: _model.submitting!
                              ? null
                              : () async {
                                  logFirebaseEvent(
                                      'WRITE_REVIEW_PAGE_PAGE_Button_ON_TAP');
                                  var _shouldSetState = false;
                                  if ((_model.rating! < 1) ||
                                      (_model.rating! > 5)) {
                                    logFirebaseEvent('Button_show_snack_bar');
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Select a rating from 1 to 5 stars.',
                                          style: TextStyle(),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                      ),
                                    );
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  }
                                  if (!functions.reviewTextHasMinimumLength(
                                      _model.reviewTextInputTextController
                                          .text)) {
                                    logFirebaseEvent('Button_show_snack_bar');
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Write at least 5 characters in your review.',
                                          style: TextStyle(),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                      ),
                                    );
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  }
                                  logFirebaseEvent('Button_custom_action');
                                  _model.reviewSubmitJwt =
                                      await actions.getWooJwt(
                                    context,
                                  );
                                  _shouldSetState = true;
                                  if ((_model.reviewSubmitJwt == null ||
                                          _model.reviewSubmitJwt == '') ||
                                      (_model.reviewSubmitJwt == '')) {
                                    logFirebaseEvent('Button_show_snack_bar');
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Please log in to write a review',
                                          style: TextStyle(),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                        backgroundColor:
                                            FlutterFlowTheme.of(context).error,
                                      ),
                                    );
                                    if (_shouldSetState) safeSetState(() {});
                                    return;
                                  }
                                  logFirebaseEvent('Button_update_page_state');
                                  _model.submitting = true;
                                  safeSetState(() {});
                                  logFirebaseEvent('Button_backend_call');
                                  _model.newProductReview =
                                      await PostProductReviewCall.call(
                                    jwt: _model.reviewSubmitJwt,
                                    productId: widget!.productId,
                                    rating: _model.rating,
                                    review: _model
                                        .reviewTextInputTextController.text
                                        .trim(),
                                    imageIdsList: _model.imageIds,
                                  );

                                  _shouldSetState = true;
                                  if ((_model.newProductReview?.succeeded ??
                                      true)) {
                                    logFirebaseEvent(
                                        'Button_update_page_state');
                                    _model.submitting = false;
                                    safeSetState(() {});
                                    if ((((_model.newProductReview?.succeeded ??
                                                true) ??
                                            false) &&
                                        (PostProductReviewCall.success(
                                              (_model.newProductReview
                                                      ?.jsonBody ??
                                                  ''),
                                            )!) ==
                                            true)!) {
                                      logFirebaseEvent(
                                          'Button_update_page_state');
                                      _model.submitted = true;
                                      safeSetState(() {});
                                    } else {
                                      logFirebaseEvent('Button_show_snack_bar');
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            ((String a0) {
                                              return a0 ??
                                                  'Could not submit review';
                                            }(PostProductReviewCall.message(
                                              (_model.newProductReview
                                                      ?.jsonBody ??
                                                  ''),
                                            )!))!,
                                            style: TextStyle(),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                        ),
                                      );
                                    }
                                  } else {
                                    logFirebaseEvent(
                                        'Button_update_page_state');
                                    _model.submitting = false;
                                    safeSetState(() {});
                                    logFirebaseEvent('Button_show_snack_bar');
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Could not submit review',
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
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).lensBlue,
                            textStyle: TextStyle(
                              color: Colors.white,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                      ].divide(SizedBox(height: 24.0)),
                    ),
                  ),
                ),
              if (_model.submitted ?? true)
                Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Padding(
                    padding: EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment:
                          (FFMainAxisAlignment.start).flutterValue,
                      crossAxisAlignment:
                          (FFCrossAxisAlignment.center).flutterValue,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Icon(
                          Icons.task_alt_rounded,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 64.0,
                        ),
                        Text(
                          'Thank you for the review!',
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
                                color: FlutterFlowTheme.of(context).primaryText,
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
                          'Your feedback helps other customers',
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
                                    FlutterFlowTheme.of(context).secondaryText,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                        ),
                        FFButtonWidget(
                          onPressed: () async {
                            logFirebaseEvent(
                                'WRITE_REVIEW_PAGE_PAGE_Button_ON_TAP');
                            logFirebaseEvent('Button_navigate_back');
                            context.safePop();
                          },
                          text: 'Close',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 50.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).lensBlue,
                            textStyle: TextStyle(
                              color: Colors.white,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                      ].divide(SizedBox(height: 16.0)),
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
