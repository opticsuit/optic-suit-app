import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'returns_exchange_policy_page_model.dart';
export 'returns_exchange_policy_page_model.dart';

/// DSL page ReturnsExchangePolicyPage
class ReturnsExchangePolicyPageWidget extends StatefulWidget {
  const ReturnsExchangePolicyPageWidget({super.key});

  static String routeName = 'ReturnsExchangePolicyPage';
  static String routePath = 'returns-exchange-policy';

  @override
  State<ReturnsExchangePolicyPageWidget> createState() =>
      _ReturnsExchangePolicyPageWidgetState();
}

class _ReturnsExchangePolicyPageWidgetState
    extends State<ReturnsExchangePolicyPageWidget> {
  late ReturnsExchangePolicyPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ReturnsExchangePolicyPageModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'ReturnsExchangePolicyPage'});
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
              Icons.chevron_left,
              color: FlutterFlowTheme.of(context).lensBlue,
              size: 24.0,
            ),
            onPressed: () async {
              logFirebaseEvent('RETURNS_EXCHANGE_POLICY_IconButton_ON_TA');
              logFirebaseEvent('IconButton_navigate_back');
              context.safePop();
            },
          ),
          title: Text(
            'Returns & Exchange',
            style: FlutterFlowTheme.of(context).titleLarge.override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).titleLarge.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleLarge.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).lensBlue,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).titleLarge.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: ListView(
              padding: EdgeInsets.zero,
              primary: false,
              children: [
                Text(
                  'Eyeglass frames and sunglasses (without prescription lenses) can be returned or exchanged within 7 days of delivery if unused and in original packaging. Frames fitted with prescription lenses, prescription lenses and contact lenses cannot be returned or exchanged. If such an item arrives damaged, defective or incorrect, contact Support within 7 days and we will verify and resolve it. Refunds and exchanges are processed after inspection.',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
