import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/components/help_topic_card_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'help_suppor_model.dart';
export 'help_suppor_model.dart';

/// Help & Support — Exact Design
/// Background: #F7F8FA
/// Primary Blue: #1F3A87
/// Card: #FFFFFF
/// Text: #1A1A1A
/// Secondary: #6B7280
/// 1.
///
/// Top App Bar
/// ←    Help & Support
///
/// - Height: 56 px
/// - Title: 20 px, SemiBold
/// - Back icon: 24 px
/// 2. Search Box
/// ┌─────────────────────────────────────┐
/// │ 🔍   Search for help                │
/// └─────────────────────────────────────┘
///
/// - Height: 48 px
/// - Radius: 12 px
/// - Margin: 16 px
/// - Background: White
/// - Search icon: #6B7280
/// 3. Help Topics
/// Help Topics
/// Small heading, 18 px SemiBold.
/// Use 2-column cards:
/// ┌──────────────────┐  ┌──────────────────┐
/// │   📦             │  │   ↩              │
/// │ Orders &         │  │ Returns &         │
/// │ Delivery         │  │ Exchanges        │
/// └──────────────────┘  └──────────────────┘
///
/// ┌──────────────────┐  ┌──────────────────┐
/// │   💳             │  │   👓             │
/// │ Payments &       │  │ Product &        │
/// │ Refunds          │  │ Lens             │
/// └──────────────────┘  └──────────────────┘
///
/// ┌──────────────────┐  ┌──────────────────┐
/// │   👁             │  │   👤             │
/// │ Eye Test         │  │ Account &        │
/// │ Booking          │  │ Address          │
/// └──────────────────┘  └──────────────────┘
///
/// Card size: around 165 × 90 px
/// Radius: 12 px
/// Gap: 12 px
/// Icon → small circular/light-blue background.
/// 4. FAQ
/// Heading:
/// Frequently Asked Questions
/// Then white rounded list:
/// ┌─────────────────────────────────────┐
/// │ How can I track my order?       ˅  │
/// ├─────────────────────────────────────┤
/// │ How can I cancel my order?      ˅  │
/// ├─────────────────────────────────────┤
/// │ How can I return a product?     ˅  │
/// ├─────────────────────────────────────┤
/// │ When will I receive my refund?  ˅  │
/// ├─────────────────────────────────────┤
/// │ How can I change my address?    ˅  │
/// └─────────────────────────────────────┘
///
/// - Each row: 52–56 px
/// - Divider: #E5E7EB
/// - Text: 14–15 px
/// - Chevron: 20 px
/// Accordion click ചെയ്താൽ answer താഴേക്ക് expand ചെയ്യാം.
/// 5. Contact Support
/// ഇത് bottom-ൽ ഒരു highlighted card:
/// ┌─────────────────────────────────────┐
/// │ Still need help?                    │
/// │                                     │
/// │ Our support team is here to help.   │
/// │                                     │
/// │  [ 💬 Chat with Us ]                │
/// │  [ 📞 Call Support ]                │
/// └─────────────────────────────────────┘
///
/// Chat with Us → Primary Blue button
/// Call Support → White/outlined button
/// 📐 Full page order
/// Help & Support
///       ↓
/// Search for help
///       ↓
/// Help Topics
///       ↓
/// 6 Help Topic Cards
///       ↓
/// Frequently Asked Questions
///       ↓
/// 5 FAQ Items
///       ↓
/// Still need help?
///       ↓
/// Chat with Us | Call Support
///
/// FlutterFlow-ൽ
/// Page → SingleChildScrollView → Column
/// AppBar
/// ↓
/// Padding 16
/// ↓
/// Search TextField
/// ↓
/// SizedBox 24
/// ↓
/// Text("Help Topics")
/// ↓
/// GridView 2 columns
/// ↓
/// SizedBox 24
/// ↓
/// Text("Frequently Asked Questions")
/// ↓
/// FAQ Container / ExpansionTile
/// ↓
/// SizedBox 24
/// ↓
/// Support Card
class HelpSupporWidget extends StatefulWidget {
  const HelpSupporWidget({super.key});

  static String routeName = 'HelpSuppor';
  static String routePath = 'helpSuppor';

  @override
  State<HelpSupporWidget> createState() => _HelpSupporWidgetState();
}

class _HelpSupporWidgetState extends State<HelpSupporWidget> {
  late HelpSupporModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HelpSupporModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'HelpSuppor'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('HELP_SUPPOR_HelpSuppor_ON_INIT_STATE');
      logFirebaseEvent('HelpSuppor_custom_action');
      _model.recentOrdersJwt = await actions.getWooJwt(
        context,
      );
      if ((_model.recentOrdersJwt == null || _model.recentOrdersJwt == '') ||
          (_model.recentOrdersJwt == '')) {
        logFirebaseEvent('HelpSuppor_update_page_state');
        _model.recentOrdersState = 'loggedOut';
        safeSetState(() {});
        return;
      }
      logFirebaseEvent('HelpSuppor_backend_call');
      _model.recentOrdersProfile = await WooGetProfileCall.call(
        token: _model.recentOrdersJwt,
      );

      if ((_model.recentOrdersProfile?.succeeded ?? true)) {
        if (((_model.recentOrdersProfile?.statusCode ?? 200) == 200) &&
            (WooGetProfileCall.success(
                  (_model.recentOrdersProfile?.jsonBody ?? ''),
                ) ==
                true) &&
            (WooGetProfileCall.customerId(
                  (_model.recentOrdersProfile?.jsonBody ?? ''),
                ) !=
                null) &&
            (WooGetProfileCall.customerId(
                  (_model.recentOrdersProfile?.jsonBody ?? ''),
                )! >
                0)) {
          logFirebaseEvent('HelpSuppor_backend_call');
          _model.recentOrdersResponse22 = await GetOrdersCall.call(
            token: _model.recentOrdersJwt,
            customerId: WooGetProfileCall.customerId(
              (_model.recentOrdersProfile?.jsonBody ?? ''),
            ),
          );

          if ((_model.recentOrdersResponse22?.succeeded ?? true)) {
            if ((_model.recentOrdersResponse22?.statusCode ?? 200) == 200) {
              logFirebaseEvent('HelpSuppor_update_page_state');
              _model.totalRecentOrders =
                  ((_model.recentOrdersResponse22?.jsonBody ?? '')
                          .toList()
                          .map<WooOrderStruct?>(WooOrderStruct.maybeFromMap)
                          .toList() as Iterable<WooOrderStruct?>)
                      .withoutNulls
                      ?.length;
              safeSetState(() {});
              logFirebaseEvent('HelpSuppor_update_page_state');
              _model.recentOrders = functions
                  .recentWooOrders(
                      ((_model.recentOrdersResponse22?.jsonBody ?? '')
                              .toList()
                              .map<WooOrderStruct?>(WooOrderStruct.maybeFromMap)
                              .toList() as Iterable<WooOrderStruct?>)
                          .withoutNulls
                          ?.toList())
                  .toList()
                  .cast<WooOrderStruct>();
              safeSetState(() {});
              logFirebaseEvent('HelpSuppor_update_page_state');
              _model.recentOrdersState =
                  _model.totalRecentOrders == 0 ? 'empty' : 'orders';
              safeSetState(() {});
            }
          }
        } else if (((_model.recentOrdersProfile?.statusCode ?? 200) == 200) &&
            (WooGetProfileCall.success(
                  (_model.recentOrdersProfile?.jsonBody ?? ''),
                ) ==
                true)) {
          logFirebaseEvent('HelpSuppor_update_page_state');
          _model.recentOrdersState = 'loggedOut';
          safeSetState(() {});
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
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            buttonSize: 40.0,
            icon: Icon(
              Icons.arrow_back,
              color: Color(0xFF1E3A8A),
              size: 24.0,
            ),
            onPressed: () async {
              logFirebaseEvent('HELP_SUPPOR_PAGE_IconButton_ON_TAP');
              logFirebaseEvent('IconButton_navigate_back');
              context.pop();
            },
          ),
          title: Text(
            'HELP CENTER',
            style: FlutterFlowTheme.of(context).titleMedium.override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).titleMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleMedium.fontStyle,
                  ),
                  color: Color(0xFF0F172A),
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).titleMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: false,
          toolbarHeight: 56.0,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: ListView(
            padding: EdgeInsets.zero,
            primary: false,
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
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
                        Expanded(
                          flex: 1,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment:
                                (FFMainAxisAlignment.start).flutterValue,
                            crossAxisAlignment:
                                (FFCrossAxisAlignment.start).flutterValue,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                'Help Center',
                                style: FlutterFlowTheme.of(context)
                                    .headlineSmall
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineSmall
                                            .fontStyle,
                                      ),
                                      color: Color(0xFF0F172A),
                                      fontSize: 24.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineSmall
                                          .fontStyle,
                                    ),
                              ),
                              Text(
                                'Get in touch and we\'ll be happy to help you',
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
                                      color: Color(0xFF5B6475),
                                      fontSize: 14.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            ].divide(SizedBox(height: 6.0)),
                          ),
                        ),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16.0),
                          child: Image.asset(
                            'assets/images/a73e6386-8019-4362-bdd6-5fe791619c39.png',
                            width: 100.0,
                            height: 100.0,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ].divide(SizedBox(width: 12.0)),
                    ),
                  ].divide(SizedBox(height: 16.0)),
                ),
              ),
              if (_model.recentOrdersState != 'hidden')
                Container(
                  height: 8.0,
                  decoration: BoxDecoration(
                    color: Color(0xFFF2F4F8),
                  ),
                ),
              if (_model.recentOrdersState == 'orders')
                Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.stretch).flutterValue,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        'NEED HELP WITH RECENT ORDERS?',
                        style: FlutterFlowTheme.of(context).labelLarge.override(
                              font: GoogleFonts.inter(
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelLarge
                                    .fontStyle,
                              ),
                              color: Color(0xFF0F172A),
                              fontSize: 13.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .fontStyle,
                            ),
                      ),
                      if (_model.recentOrdersState == 'loggedOut')
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              'Log in to get help with your orders',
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
                                    color: Color(0xFF5B6475),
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
                                    'HELP_SUPPOR_PAGE_Button_ON_TAP');
                                logFirebaseEvent('Button_navigate_to');

                                context.pushNamed(SignInWidget.routeName);
                              },
                              text: 'Log In',
                              options: FFButtonOptions(
                                width: double.infinity,
                                height: 44.0,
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
                                  color: Color(0xFF1E3A8A),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                          ].divide(SizedBox(height: 12.0)),
                        ),
                      if (_model.recentOrdersState == 'empty')
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.spaceBetween).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              'You haven\'t placed any orders yet.',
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
                                    color: Color(0xFF5B6475),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'HELP_SUPPOR_PAGE_Text_ON_TAP');
                                logFirebaseEvent('Text_navigate_to');

                                context.pushNamed(
                                    OpticSuitNewHomePageWidget.routeName);
                              },
                              child: Text(
                                'Start Shopping',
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
                                      color: Color(0xFF1E3A8A),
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
                          ],
                        ),
                      if (_model.recentOrdersState == 'orders')
                        Builder(
                          builder: (context) {
                            final order = _model.recentOrders.toList();

                            return ListView.separated(
                              padding: EdgeInsets.zero,
                              primary: false,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: order.length,
                              separatorBuilder: (_, __) =>
                                  SizedBox(height: 16.0),
                              itemBuilder: (context, orderIndex) {
                                final orderItem = order[orderIndex];
                                return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.start).flutterValue,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.stretch)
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
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Container(
                                          width: 40.0,
                                          height: 40.0,
                                          decoration: BoxDecoration(
                                            color: Color(0xFFE8EEFB),
                                            borderRadius:
                                                BorderRadius.circular(999.0),
                                          ),
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: Icon(
                                            Icons.inventory_2_outlined,
                                            color: Color(0xFF1E3A8A),
                                            size: 20.0,
                                          ),
                                        ),
                                        Column(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              (FFMainAxisAlignment.start)
                                                  .flutterValue,
                                          crossAxisAlignment:
                                              (FFCrossAxisAlignment.start)
                                                  .flutterValue,
                                          textBaseline: TextBaseline.alphabetic,
                                          children: [
                                            Text(
                                              functions.wooHelpOrderStatus(
                                                  orderItem.status),
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .titleSmall
                                                  .override(
                                                    font: GoogleFonts.inter(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleSmall
                                                              .fontStyle,
                                                    ),
                                                    color: Color(0xFF1E3A8A),
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontStyle,
                                                  ),
                                            ),
                                            Text(
                                              orderItem.status == 'completed'
                                                  ? 'Delivered on ${functions.formatOrderDate(orderItem.dateCompleted != '' ? orderItem.dateCompleted : orderItem.dateModified)}'
                                                  : 'Ordered on ${functions.formatOrderDate(orderItem.dateCreated)}',
                                              style:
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
                                                        color:
                                                            Color(0xFF5B6475),
                                                        fontSize: 13.0,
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
                                            ),
                                          ].divide(SizedBox(height: 3.0)),
                                        ),
                                      ].divide(SizedBox(width: 12.0)),
                                    ),
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        logFirebaseEvent(
                                            'HELP_SUPPOR_PAGE_Container_ON_TAP');
                                        logFirebaseEvent(
                                            'Container_navigate_to');

                                        context.pushNamed(
                                          OrderHelpPageWidget.routeName,
                                          queryParameters: {
                                            'order': serializeParam(
                                              orderItem,
                                              ParamType.DataStruct,
                                            ),
                                          }.withoutNulls,
                                        );
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Color(0xFFF2F4F8),
                                          borderRadius:
                                              BorderRadius.circular(12.0),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(10.0),
                                          child: Row(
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
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(8.0),
                                                child: CachedNetworkImage(
                                                  fadeInDuration: Duration(
                                                      milliseconds: 500),
                                                  fadeOutDuration: Duration(
                                                      milliseconds: 500),
                                                  imageUrl: orderItem
                                                      .items.firstOrNull!.image,
                                                  width: 64.0,
                                                  height: 64.0,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                              Expanded(
                                                flex: 1,
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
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
                                                    if (orderItem
                                                            .items
                                                            .firstOrNull
                                                            ?.brand !=
                                                        '')
                                                      Text(
                                                        orderItem.items
                                                            .firstOrNull!.brand,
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
                                                                  color: Color(
                                                                      0xFF0F172A),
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
                                                    Text(
                                                      orderItem.items
                                                          .firstOrNull!.name,
                                                      maxLines: 1,
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodyMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: Color(
                                                                    0xFF0F172A),
                                                                fontSize: 13.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                    if (orderItem
                                                            .items
                                                            .firstOrNull
                                                            ?.lensType !=
                                                        '')
                                                      Text(
                                                        'Lens: ${orderItem.items.firstOrNull?.lensType}',
                                                        style: FlutterFlowTheme
                                                                .of(context)
                                                            .bodyMedium
                                                            .override(
                                                              font: GoogleFonts
                                                                  .inter(
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                              ),
                                                              color: Color(
                                                                  0xFF5B6475),
                                                              fontSize: 12.0,
                                                              letterSpacing:
                                                                  0.0,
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
                                                      ),
                                                    if (orderItem.items.length >
                                                        1)
                                                      Text(
                                                        '+${(orderItem.items.toList().length - 1)?.toString()} more items',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .override(
                                                                  font:
                                                                      GoogleFonts
                                                                          .inter(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodySmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Color(
                                                                      0xFF5B6475),
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .bodySmall
                                                                      .fontStyle,
                                                                ),
                                                      ),
                                                  ].divide(
                                                      SizedBox(height: 3.0)),
                                                ),
                                              ),
                                              Icon(
                                                Icons.chevron_right,
                                                color: Color(0xFF5B6475),
                                                size: 22.0,
                                              ),
                                            ].divide(SizedBox(width: 12.0)),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ].divide(SizedBox(height: 10.0)),
                                );
                              },
                            );
                          },
                        ),
                      if (_model.totalRecentOrders! > 2)
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: InkWell(
                            splashColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            highlightColor: Colors.transparent,
                            onTap: () async {
                              logFirebaseEvent('HELP_SUPPOR_PAGE_Text_ON_TAP');
                              logFirebaseEvent('Text_navigate_to');

                              context.pushNamed(MyOrdersPageWidget.routeName);
                            },
                            child: Text(
                              'Show More',
                              style: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF1E3A8A),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ),
                    ].divide(SizedBox(height: 16.0)),
                  ),
                ),
              if (_model.recentOrdersState != 'hidden')
                Container(
                  height: 8.0,
                  decoration: BoxDecoration(
                    color: Color(0xFFF2F4F8),
                  ),
                ),
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                  crossAxisAlignment:
                      (FFCrossAxisAlignment.stretch).flutterValue,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      'Browse Topics',
                      style: FlutterFlowTheme.of(context).titleMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontStyle,
                            ),
                            color: Color(0xFF0F172A),
                            fontSize: 18.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontStyle,
                          ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment:
                          (FFMainAxisAlignment.start).flutterValue,
                      crossAxisAlignment:
                          (FFCrossAxisAlignment.center).flutterValue,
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
                            if ((_model.searchQuery == '') ||
                                ((String a0) {
                                  return 'Orders & Delivery'
                                      .toLowerCase()
                                      .contains(a0.toLowerCase());
                                }(_model.searchQuery!))!)
                              Expanded(
                                flex: 1,
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'HELP_SUPPOR_PAGE_HelpTopicCard_ON_TAP');
                                    logFirebaseEvent(
                                        'HelpTopicCard_navigate_to');

                                    context.pushNamed(
                                      HelpTopicPageWidget.routeName,
                                      queryParameters: {
                                        'topicName': serializeParam(
                                          'Orders & Delivery',
                                          ParamType.String,
                                        ),
                                      }.withoutNulls,
                                    );
                                  },
                                  child: wrapWithModel(
                                    model: _model.helpTopicCardModel1,
                                    updateCallback: () => safeSetState(() {}),
                                    child: HelpTopicCardWidget(
                                      icon: Icon(
                                        Icons.inventory_2_outlined,
                                        color: Color(0xFF1E3A8A),
                                        size: 22.0,
                                      ),
                                      label: 'Orders & Delivery',
                                    ),
                                  ),
                                ),
                              ),
                            if ((_model.searchQuery == '') ||
                                ((String a0) {
                                  return 'Returns & Exchanges'
                                      .toLowerCase()
                                      .contains(a0.toLowerCase());
                                }(_model.searchQuery!))!)
                              Expanded(
                                flex: 1,
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'HELP_SUPPOR_PAGE_HelpTopicCard_ON_TAP');
                                    logFirebaseEvent(
                                        'HelpTopicCard_navigate_to');

                                    context.pushNamed(
                                      HelpTopicPageWidget.routeName,
                                      queryParameters: {
                                        'topicName': serializeParam(
                                          'Returns & Exchanges',
                                          ParamType.String,
                                        ),
                                      }.withoutNulls,
                                    );
                                  },
                                  child: wrapWithModel(
                                    model: _model.helpTopicCardModel2,
                                    updateCallback: () => safeSetState(() {}),
                                    child: HelpTopicCardWidget(
                                      icon: Icon(
                                        Icons.assignment_return_outlined,
                                        color: Color(0xFF1E3A8A),
                                        size: 22.0,
                                      ),
                                      label: 'Returns & Exchanges',
                                    ),
                                  ),
                                ),
                              ),
                          ].divide(SizedBox(width: 12.0)),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            if ((_model.searchQuery == '') ||
                                ((String a0) {
                                  return 'Payments & Refunds'
                                      .toLowerCase()
                                      .contains(a0.toLowerCase());
                                }(_model.searchQuery!))!)
                              Expanded(
                                flex: 1,
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'HELP_SUPPOR_PAGE_HelpTopicCard_ON_TAP');
                                    logFirebaseEvent(
                                        'HelpTopicCard_navigate_to');

                                    context.pushNamed(
                                      HelpTopicPageWidget.routeName,
                                      queryParameters: {
                                        'topicName': serializeParam(
                                          'Payments & Refunds',
                                          ParamType.String,
                                        ),
                                      }.withoutNulls,
                                    );
                                  },
                                  child: wrapWithModel(
                                    model: _model.helpTopicCardModel3,
                                    updateCallback: () => safeSetState(() {}),
                                    child: HelpTopicCardWidget(
                                      icon: Icon(
                                        Icons.payments_outlined,
                                        color: Color(0xFF1E3A8A),
                                        size: 22.0,
                                      ),
                                      label: 'Payments & Refunds',
                                    ),
                                  ),
                                ),
                              ),
                            if ((_model.searchQuery == '') ||
                                ((String a0) {
                                  return 'Product & Lens'
                                      .toLowerCase()
                                      .contains(a0.toLowerCase());
                                }(_model.searchQuery!))!)
                              Expanded(
                                flex: 1,
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'HELP_SUPPOR_PAGE_HelpTopicCard_ON_TAP');
                                    logFirebaseEvent(
                                        'HelpTopicCard_navigate_to');

                                    context.pushNamed(
                                      HelpTopicPageWidget.routeName,
                                      queryParameters: {
                                        'topicName': serializeParam(
                                          'Product & Lens',
                                          ParamType.String,
                                        ),
                                      }.withoutNulls,
                                    );
                                  },
                                  child: wrapWithModel(
                                    model: _model.helpTopicCardModel4,
                                    updateCallback: () => safeSetState(() {}),
                                    child: HelpTopicCardWidget(
                                      icon: Icon(
                                        Icons.visibility_outlined,
                                        color: Color(0xFF1E3A8A),
                                        size: 22.0,
                                      ),
                                      label: 'Product & Lens',
                                    ),
                                  ),
                                ),
                              ),
                          ].divide(SizedBox(width: 12.0)),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.start).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.center).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            if ((_model.searchQuery == '') ||
                                ((String a0) {
                                  return 'Account & Address'
                                      .toLowerCase()
                                      .contains(a0.toLowerCase());
                                }(_model.searchQuery!))!)
                              Expanded(
                                flex: 1,
                                child: InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    logFirebaseEvent(
                                        'HELP_SUPPOR_PAGE_HelpTopicCard_ON_TAP');
                                    logFirebaseEvent(
                                        'HelpTopicCard_navigate_to');

                                    context.pushNamed(
                                      HelpTopicPageWidget.routeName,
                                      queryParameters: {
                                        'topicName': serializeParam(
                                          'Account & Address',
                                          ParamType.String,
                                        ),
                                      }.withoutNulls,
                                    );
                                  },
                                  child: wrapWithModel(
                                    model: _model.helpTopicCardModel5,
                                    updateCallback: () => safeSetState(() {}),
                                    child: HelpTopicCardWidget(
                                      icon: Icon(
                                        Icons.person_outline,
                                        color: Color(0xFF1E3A8A),
                                        size: 22.0,
                                      ),
                                      label: 'Account & Address',
                                    ),
                                  ),
                                ),
                              ),
                          ].divide(SizedBox(width: 12.0)),
                        ),
                      ].divide(SizedBox(height: 12.0)),
                    ),
                  ].divide(SizedBox(height: 14.0)),
                ),
              ),
              Container(
                height: 8.0,
                decoration: BoxDecoration(
                  color: Color(0xFFF2F4F8),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                  crossAxisAlignment:
                      (FFCrossAxisAlignment.stretch).flutterValue,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      'Popular Questions',
                      style: FlutterFlowTheme.of(context).titleMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontStyle,
                            ),
                            color: Color(0xFF0F172A),
                            fontSize: 18.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontStyle,
                          ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment:
                          (FFMainAxisAlignment.start).flutterValue,
                      crossAxisAlignment:
                          (FFCrossAxisAlignment.stretch).flutterValue,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        if ((_model.searchQuery == '') ||
                            ((String a0) {
                              return 'How can I track my order?'
                                  .toLowerCase()
                                  .contains(a0.toLowerCase());
                            }(_model.searchQuery!))!)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 16.0, 0.0, 16.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent('HELP_SUPPOR_PAGE_Row_ON_TAP');
                                logFirebaseEvent('Row_navigate_to');

                                context.pushNamed(
                                  HelpTopicPageWidget.routeName,
                                  queryParameters: {
                                    'topicName': serializeParam(
                                      'Orders & Delivery',
                                      ParamType.String,
                                    ),
                                    'questionText': serializeParam(
                                      'How can I track my order?',
                                      ParamType.String,
                                    ),
                                  }.withoutNulls,
                                );
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    (FFMainAxisAlignment.start).flutterValue,
                                crossAxisAlignment:
                                    (FFCrossAxisAlignment.center).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      'How can I track my order?',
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
                                            color: Color(0xFF0F172A),
                                            fontSize: 14.0,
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
                                  Icon(
                                    Icons.chevron_right,
                                    color: Color(0xFF1E3A8A),
                                    size: 20.0,
                                  ),
                                ].divide(SizedBox(width: 8.0)),
                              ),
                            ),
                          ),
                        Container(
                          height: 1.0,
                          decoration: BoxDecoration(
                            color: Color(0xFFE3E7EE),
                          ),
                        ),
                        if ((_model.searchQuery == '') ||
                            ((String a0) {
                              return 'Is Cash on Delivery (COD) available?'
                                  .toLowerCase()
                                  .contains(a0.toLowerCase());
                            }(_model.searchQuery!))!)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 16.0, 0.0, 16.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent('HELP_SUPPOR_PAGE_Row_ON_TAP');
                                logFirebaseEvent('Row_navigate_to');

                                context.pushNamed(
                                  HelpTopicPageWidget.routeName,
                                  queryParameters: {
                                    'topicName': serializeParam(
                                      'Orders & Delivery',
                                      ParamType.String,
                                    ),
                                    'questionText': serializeParam(
                                      'Is Cash on Delivery (COD) available?',
                                      ParamType.String,
                                    ),
                                  }.withoutNulls,
                                );
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    (FFMainAxisAlignment.start).flutterValue,
                                crossAxisAlignment:
                                    (FFCrossAxisAlignment.center).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      'Is Cash on Delivery (COD) available?',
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
                                            color: Color(0xFF0F172A),
                                            fontSize: 14.0,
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
                                  Icon(
                                    Icons.chevron_right,
                                    color: Color(0xFF1E3A8A),
                                    size: 20.0,
                                  ),
                                ].divide(SizedBox(width: 8.0)),
                              ),
                            ),
                          ),
                        Container(
                          height: 1.0,
                          decoration: BoxDecoration(
                            color: Color(0xFFE3E7EE),
                          ),
                        ),
                        if ((_model.searchQuery == '') ||
                            ((String a0) {
                              return 'What is your return and exchange policy?'
                                  .toLowerCase()
                                  .contains(a0.toLowerCase());
                            }(_model.searchQuery!))!)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 16.0, 0.0, 16.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent('HELP_SUPPOR_PAGE_Row_ON_TAP');
                                logFirebaseEvent('Row_navigate_to');

                                context.pushNamed(
                                  HelpTopicPageWidget.routeName,
                                  queryParameters: {
                                    'topicName': serializeParam(
                                      'Returns & Exchanges',
                                      ParamType.String,
                                    ),
                                    'questionText': serializeParam(
                                      'What is your return and exchange policy?',
                                      ParamType.String,
                                    ),
                                  }.withoutNulls,
                                );
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    (FFMainAxisAlignment.start).flutterValue,
                                crossAxisAlignment:
                                    (FFCrossAxisAlignment.center).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      'What is your return and exchange policy?',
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
                                            color: Color(0xFF0F172A),
                                            fontSize: 14.0,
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
                                  Icon(
                                    Icons.chevron_right,
                                    color: Color(0xFF1E3A8A),
                                    size: 20.0,
                                  ),
                                ].divide(SizedBox(width: 8.0)),
                              ),
                            ),
                          ),
                        Container(
                          height: 1.0,
                          decoration: BoxDecoration(
                            color: Color(0xFFE3E7EE),
                          ),
                        ),
                        if ((_model.searchQuery == '') ||
                            ((String a0) {
                              return 'How will I get my refund?'
                                  .toLowerCase()
                                  .contains(a0.toLowerCase());
                            }(_model.searchQuery!))!)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 16.0, 0.0, 16.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent('HELP_SUPPOR_PAGE_Row_ON_TAP');
                                logFirebaseEvent('Row_navigate_to');

                                context.pushNamed(
                                  HelpTopicPageWidget.routeName,
                                  queryParameters: {
                                    'topicName': serializeParam(
                                      'Returns & Exchanges',
                                      ParamType.String,
                                    ),
                                    'questionText': serializeParam(
                                      'How will I get my refund?',
                                      ParamType.String,
                                    ),
                                  }.withoutNulls,
                                );
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    (FFMainAxisAlignment.start).flutterValue,
                                crossAxisAlignment:
                                    (FFCrossAxisAlignment.center).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      'How will I get my refund?',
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
                                            color: Color(0xFF0F172A),
                                            fontSize: 14.0,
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
                                  Icon(
                                    Icons.chevron_right,
                                    color: Color(0xFF1E3A8A),
                                    size: 20.0,
                                  ),
                                ].divide(SizedBox(width: 8.0)),
                              ),
                            ),
                          ),
                        Container(
                          height: 1.0,
                          decoration: BoxDecoration(
                            color: Color(0xFFE3E7EE),
                          ),
                        ),
                        if ((_model.searchQuery == '') ||
                            ((String a0) {
                              return 'How do I add or change my address?'
                                  .toLowerCase()
                                  .contains(a0.toLowerCase());
                            }(_model.searchQuery!))!)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 16.0, 0.0, 16.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent('HELP_SUPPOR_PAGE_Row_ON_TAP');
                                logFirebaseEvent('Row_navigate_to');

                                context.pushNamed(
                                  HelpTopicPageWidget.routeName,
                                  queryParameters: {
                                    'topicName': serializeParam(
                                      'Account & Address',
                                      ParamType.String,
                                    ),
                                    'questionText': serializeParam(
                                      'How do I add or change my address?',
                                      ParamType.String,
                                    ),
                                  }.withoutNulls,
                                );
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    (FFMainAxisAlignment.start).flutterValue,
                                crossAxisAlignment:
                                    (FFCrossAxisAlignment.center).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      'How do I add or change my address?',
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
                                            color: Color(0xFF0F172A),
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
                                  Icon(
                                    Icons.chevron_right,
                                    color: Color(0xFF1E3A8A),
                                    size: 20.0,
                                  ),
                                ].divide(SizedBox(width: 8.0)),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ].divide(SizedBox(height: 4.0)),
                ),
              ),
              Container(
                height: 8.0,
                decoration: BoxDecoration(
                  color: Color(0xFFF2F4F8),
                ),
              ),
              Container(
                height: 8.0,
                decoration: BoxDecoration(
                  color: Color(0xFFF2F4F8),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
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
                          Icon(
                            Icons.headset_mic_outlined,
                            color: Color(0xFF1E3A8A),
                            size: 22.0,
                          ),
                          Text(
                            'Still need help?',
                            style: FlutterFlowTheme.of(context)
                                .titleMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                                  color: Color(0xFF1E3A8A),
                                  fontSize: 18.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                ),
                          ),
                        ].divide(SizedBox(width: 10.0)),
                      ),
                      Text(
                        'Our support team is here to help',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: Color(0xFF5B6475),
                              fontSize: 14.0,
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
                          logFirebaseEvent('HELP_SUPPOR_PAGE_Button_ON_TAP');
                          logFirebaseEvent('Button_custom_action');
                          await actions.openSupportLink(
                            context,
                            'https://wa.me/919847822555',
                          );
                        },
                        text: 'WhatsApp Support',
                        icon: Icon(
                          Icons.chat,
                          size: 18.0,
                        ),
                        options: FFButtonOptions(
                          width: double.infinity,
                          height: 48.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          iconColor: Color(0xFF1E3A8A),
                          color: Colors.transparent,
                          textStyle:
                              FlutterFlowTheme.of(context).titleSmall.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: Color(0xFF1E3A8A),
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
                            color: Colors.white,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                      FFButtonWidget(
                        onPressed: () async {
                          logFirebaseEvent('HELP_SUPPOR_PAGE_Button_ON_TAP');
                          logFirebaseEvent('Button_custom_action');
                          await actions.openSupportLink(
                            context,
                            'tel:+919847822555',
                          );
                        },
                        text: 'Contact Support',
                        options: FFButtonOptions(
                          width: double.infinity,
                          height: 48.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          color: Color(0xFF1E3A8A),
                          textStyle:
                              FlutterFlowTheme.of(context).titleSmall.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: Colors.white,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                          elevation: 0.0,
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                    ].divide(SizedBox(height: 12.0)),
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
