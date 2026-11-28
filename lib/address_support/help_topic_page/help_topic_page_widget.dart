import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'help_topic_page_model.dart';
export 'help_topic_page_model.dart';

/// DSL page HelpTopicPage
class HelpTopicPageWidget extends StatefulWidget {
  const HelpTopicPageWidget({
    super.key,
    this.topicName,
    this.selectedQuestion,
    this.questionText,
  });

  final String? topicName;
  final String? selectedQuestion;
  final String? questionText;

  static String routeName = 'HelpTopicPage';
  static String routePath = 'help-topic';

  @override
  State<HelpTopicPageWidget> createState() => _HelpTopicPageWidgetState();
}

class _HelpTopicPageWidgetState extends State<HelpTopicPageWidget> {
  late HelpTopicPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HelpTopicPageModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'HelpTopicPage'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('HELP_TOPIC_HelpTopicPage_ON_INIT_STATE');
      logFirebaseEvent('HelpTopicPage_update_page_state');
      _model.expandedQuestion =
          widget!.questionText != null && widget!.questionText != ''
              ? widget!.questionText
              : widget!.selectedQuestion;
      safeSetState(() {});
      if ((widget!.questionText != null && widget!.questionText != '') &&
          (functions.helpFaqIndexForQuestion(
                  widget!.topicName!, widget!.questionText!) >=
              0)) {
        logFirebaseEvent('HelpTopicPage_scroll_to_index');
        if (_model.topicFaqListItemScrollController.isAttached) {
          _model.topicFaqListItemScrollController.jumpTo(
              index: functions.helpFaqIndexForQuestion(
                  widget!.topicName!, widget!.questionText!),
              alignment: 0.5);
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
          automaticallyImplyLeading: true,
          leading: FlutterFlowIconButton(
            buttonSize: 40.0,
            icon: Icon(
              Icons.arrow_back,
              color: Color(0xFF1E3A8A),
              size: 24.0,
            ),
            onPressed: () async {
              logFirebaseEvent('HELP_TOPIC_PAGE_PAGE_IconButton_ON_TAP');
              logFirebaseEvent('IconButton_navigate_back');
              context.pop();
            },
          ),
          title: Text(
            widget!.topicName!,
            style: FlutterFlowTheme.of(context).titleLarge.override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).titleLarge.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleLarge.fontStyle,
                  ),
                  color: Color(0xFF0F172A),
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).titleLarge.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: ListView(
              padding: EdgeInsets.zero,
              primary: false,
              children: [
                if ((widget!.topicName == 'Orders & Delivery') ||
                    (widget!.topicName == 'Returns & Exchanges') ||
                    (widget!.topicName == 'Payments & Refunds') ||
                    (widget!.topicName == 'Product & Lens') ||
                    (widget!.topicName == 'Account & Address'))
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16.0),
                      border: Border.all(
                        color: Color(0xFFE3E7EE),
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
                            (FFCrossAxisAlignment.stretch).flutterValue,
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
                                width: 44.0,
                                height: 44.0,
                                decoration: BoxDecoration(
                                  color: Color(0xFFE8EEFB),
                                  borderRadius: BorderRadius.circular(999.0),
                                ),
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Container(
                                  width: 44.0,
                                  height: 44.0,
                                  child: Stack(
                                    alignment: AlignmentDirectional(0.0, 0.0),
                                    children: [
                                      if (widget!.topicName ==
                                          'Orders & Delivery')
                                        Icon(
                                          Icons.inventory_2_outlined,
                                          color: Color(0xFF1E3A8A),
                                          size: 22.0,
                                        ),
                                      if (widget!.topicName ==
                                          'Returns & Exchanges')
                                        Icon(
                                          Icons.assignment_return_outlined,
                                          color: Color(0xFF1E3A8A),
                                          size: 22.0,
                                        ),
                                      if (widget!.topicName ==
                                          'Payments & Refunds')
                                        Icon(
                                          Icons.account_balance_wallet_outlined,
                                          color: Color(0xFF1E3A8A),
                                          size: 22.0,
                                        ),
                                      if (widget!.topicName == 'Product & Lens')
                                        Icon(
                                          Icons.visibility_outlined,
                                          color: Color(0xFF1E3A8A),
                                          size: 22.0,
                                        ),
                                      if (widget!.topicName ==
                                          'Account & Address')
                                        Icon(
                                          Icons.person_outline,
                                          color: Color(0xFF1E3A8A),
                                          size: 22.0,
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                              Text(
                                widget!.topicName!,
                                style: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF0F172A),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                              ),
                            ].divide(SizedBox(width: 12.0)),
                          ),
                          Text(
                            () {
                              if (widget!.topicName == 'Orders & Delivery') {
                                return 'Get help with placing orders, payments, delivery and tracking. If you still need help, contact our support team.';
                              } else if (widget!.topicName ==
                                  'Returns & Exchanges') {
                                return 'Frame-only and sunglasses orders can be returned or exchanged within 7 days of delivery. Prescription, lens and contact lens orders can be exchanged only if damaged, defective or incorrect.';
                              } else if (widget!.topicName ==
                                  'Payments & Refunds') {
                                return 'Learn about payment options, Cash on Delivery and how refunds work. All online payments are processed securely.';
                              } else if (widget!.topicName ==
                                  'Product & Lens') {
                                return 'Get help with product details, prescription lenses and contact lenses before you place your order.';
                              } else {
                                return 'Manage your account, saved addresses and personal information. Your data is always kept safe.';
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
                                  color: Color(0xFF5B6475),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                  lineHeight: 1.5,
                                ),
                          ),
                          if (widget!.topicName == 'Returns & Exchanges')
                            Container(
                              decoration: BoxDecoration(
                                color: Color(0xFFE8EEFB),
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(12.0),
                                child: FFButtonWidget(
                                  onPressed: () async {
                                    logFirebaseEvent(
                                        'HELP_TOPIC_PAGE_PAGE_Button_ON_TAP');
                                    logFirebaseEvent('Button_navigate_to');

                                    context.pushNamed(
                                        MyOrdersPageWidget.routeName);
                                  },
                                  text: 'Return or Exchange',
                                  options: FFButtonOptions(
                                    width: double.infinity,
                                    height: 48.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: Color(0xFF1E3A8A),
                                    textStyle: TextStyle(
                                      color: Colors.white,
                                    ),
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                ),
                              ),
                            ),
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment:
                                (FFMainAxisAlignment.start).flutterValue,
                            crossAxisAlignment:
                                (FFCrossAxisAlignment.center).flutterValue,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              if ((widget!.topicName == 'Orders & Delivery') ||
                                  (widget!.topicName ==
                                      'Returns & Exchanges') ||
                                  (widget!.topicName == 'Payments & Refunds') ||
                                  (widget!.topicName == 'Product & Lens') ||
                                  (widget!.topicName == 'Account & Address'))
                                Builder(
                                  builder: (context) {
                                    final faq = functions
                                        .helpFaqsForTopic(widget!.topicName!)
                                        .toList();

                                    return ScrollablePositionedList.separated(
                                      itemScrollController: _model
                                          .topicFaqListItemScrollController,
                                      itemPositionsListener: _model
                                          .topicFaqListItemPositionsListener,
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.vertical,
                                      itemCount: faq.length,
                                      separatorBuilder: (_, __) =>
                                          SizedBox(height: 0.0),
                                      itemBuilder: (context, faqIndex) {
                                        final faqItem = faq[faqIndex];
                                        return Column(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              (FFMainAxisAlignment.start)
                                                  .flutterValue,
                                          crossAxisAlignment:
                                              (FFCrossAxisAlignment.stretch)
                                                  .flutterValue,
                                          textBaseline: TextBaseline.alphabetic,
                                          children: [
                                            Padding(
                                              padding: EdgeInsetsDirectional
                                                  .fromSTEB(
                                                      0.0, 14.0, 0.0, 14.0),
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  logFirebaseEvent(
                                                      'HELP_TOPIC_PAGE_PAGE_Row_ON_TAP');
                                                  logFirebaseEvent(
                                                      'Row_update_page_state');
                                                  _model.expandedQuestion =
                                                      _model.expandedQuestion ==
                                                              faqItem.question
                                                          ? ''
                                                          : faqItem.question;
                                                  safeSetState(() {});
                                                },
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      (FFMainAxisAlignment
                                                              .start)
                                                          .flutterValue,
                                                  crossAxisAlignment:
                                                      (FFCrossAxisAlignment
                                                              .center)
                                                          .flutterValue,
                                                  textBaseline:
                                                      TextBaseline.alphabetic,
                                                  children: [
                                                    Expanded(
                                                      flex: 1,
                                                      child: Text(
                                                        faqItem.question,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Color(
                                                                      0xFF0F172A),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                    ),
                                                    Container(
                                                      width: 20.0,
                                                      height: 20.0,
                                                      child: Stack(
                                                        alignment:
                                                            AlignmentDirectional(
                                                                0.0, 0.0),
                                                        children: [
                                                          if (_model
                                                                  .expandedQuestion ==
                                                              faqItem.question)
                                                            Icon(
                                                              Icons.expand_less,
                                                              color: Color(
                                                                  0xFF1E3A8A),
                                                              size: 20.0,
                                                            ),
                                                          if (_model
                                                                  .expandedQuestion !=
                                                              faqItem.question)
                                                            Icon(
                                                              Icons.expand_more,
                                                              color: Color(
                                                                  0xFF1E3A8A),
                                                              size: 20.0,
                                                            ),
                                                        ],
                                                      ),
                                                    ),
                                                  ].divide(
                                                      SizedBox(width: 8.0)),
                                                ),
                                              ),
                                            ),
                                            if (_model.expandedQuestion ==
                                                faqItem.question)
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 0.0, 0.0, 14.0),
                                                child: Text(
                                                  faqItem.answer,
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .bodyMedium
                                                      .override(
                                                        font: GoogleFonts.inter(
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .bodyMedium
                                                                  .fontStyle,
                                                        ),
                                                        color:
                                                            Color(0xFF5B6475),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodyMedium
                                                                .fontStyle,
                                                        lineHeight: 1.5,
                                                      ),
                                                ),
                                              ),
                                            Container(
                                              height: 1.0,
                                              decoration: BoxDecoration(
                                                color: Color(0xFFE3E7EE),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                ),
                            ].divide(SizedBox(height: 0.0)),
                          ),
                        ].divide(SizedBox(height: 16.0)),
                      ),
                    ),
                  ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16.0),
                    border: Border.all(
                      color: Color(0xFFE3E7EE),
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
                          (FFCrossAxisAlignment.stretch).flutterValue,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          'Still need help?',
                          style:
                              FlutterFlowTheme.of(context).titleMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF0F172A),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                        ),
                        FFButtonWidget(
                          onPressed: () async {
                            logFirebaseEvent(
                                'HELP_TOPIC_PAGE_PAGE_Button_ON_TAP');
                            logFirebaseEvent('Button_custom_action');
                            await actions.openSupportLink(
                              context,
                              'tel:+919847822555',
                            );
                          },
                          text: 'Call +91 9847822555',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 48.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Color(0xFF1E3A8A),
                            textStyle: TextStyle(
                              color: Colors.white,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                        FFButtonWidget(
                          onPressed: () async {
                            logFirebaseEvent(
                                'HELP_TOPIC_PAGE_PAGE_Button_ON_TAP');
                            logFirebaseEvent('Button_custom_action');
                            await actions.openSupportLink(
                              context,
                              'mailto:support@opticsuit.com',
                            );
                          },
                          text: 'Email Support',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 48.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Colors.transparent,
                            textStyle: TextStyle(
                              color: Color(0xFF1E3A8A),
                            ),
                            elevation: 0.0,
                            borderSide: BorderSide(
                              color: Colors.white,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                      ].divide(SizedBox(height: 12.0)),
                    ),
                  ),
                ),
              ].divide(SizedBox(height: 16.0)),
            ),
          ),
        ),
      ),
    );
  }
}
