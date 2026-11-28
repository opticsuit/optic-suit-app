import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'help_topic_card_model.dart';
export 'help_topic_card_model.dart';

class HelpTopicCardWidget extends StatefulWidget {
  const HelpTopicCardWidget({
    super.key,
    this.icon,
    String? label,
  }) : this.label = label ?? 'Orders & Delivery';

  final Widget? icon;
  final String label;

  @override
  State<HelpTopicCardWidget> createState() => _HelpTopicCardWidgetState();
}

class _HelpTopicCardWidgetState extends State<HelpTopicCardWidget> {
  late HelpTopicCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HelpTopicCardModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        logFirebaseEvent('HELP_TOPIC_CARD_COMP_Container_ON_TAP');
        if (widget!.label == 'Orders & Delivery') {
          logFirebaseEvent('Container_navigate_to');

          context.pushNamed(
            HelpTopicPageWidget.routeName,
            queryParameters: {
              'topicName': serializeParam(
                'Orders & Delivery',
                ParamType.String,
              ),
            }.withoutNulls,
          );
        } else if (widget!.label == 'Returns & Exchanges') {
          logFirebaseEvent('Container_navigate_to');

          context.pushNamed(
            HelpTopicPageWidget.routeName,
            queryParameters: {
              'topicName': serializeParam(
                'Returns & Exchanges',
                ParamType.String,
              ),
            }.withoutNulls,
          );
        } else if (widget!.label == 'Payments & Refunds') {
          logFirebaseEvent('Container_navigate_to');

          context.pushNamed(
            HelpTopicPageWidget.routeName,
            queryParameters: {
              'topicName': serializeParam(
                'Payments & Refunds',
                ParamType.String,
              ),
            }.withoutNulls,
          );
        } else if (widget!.label == 'Product & Lens') {
          logFirebaseEvent('Container_navigate_to');

          context.pushNamed(
            HelpTopicPageWidget.routeName,
            queryParameters: {
              'topicName': serializeParam(
                'Product & Lens',
                ParamType.String,
              ),
            }.withoutNulls,
          );
        } else if (widget!.label == 'Eye Test Booking') {
          logFirebaseEvent('Container_navigate_to');

          context.pushNamed(
            HelpTopicPageWidget.routeName,
            queryParameters: {
              'topicName': serializeParam(
                'Eye Test Booking',
                ParamType.String,
              ),
            }.withoutNulls,
          );
        } else {
          logFirebaseEvent('Container_navigate_to');

          context.pushNamed(
            HelpTopicPageWidget.routeName,
            queryParameters: {
              'topicName': serializeParam(
                'Account & Address',
                ParamType.String,
              ),
            }.withoutNulls,
          );
        }
      },
      child: Container(
        height: 88.0,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 6.0,
              color: Color(0x10000000),
              offset: Offset(
                0.0,
                2.0,
              ),
              spreadRadius: 0.0,
            )
          ],
          borderRadius: BorderRadius.circular(16.0),
          shape: BoxShape.rectangle,
          border: Border.all(
            color: Color(0xFFE3E7EE),
            width: 1.0,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(14.0),
          child: Container(
            child: Container(
              height: 60.0,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Container(
                    width: 44.0,
                    height: 44.0,
                    decoration: BoxDecoration(
                      color: Color(0xFFE8EEFB),
                      borderRadius: BorderRadius.circular(9999.0),
                      shape: BoxShape.rectangle,
                    ),
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: widget!.icon!,
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      valueOrDefault<String>(
                        widget!.label,
                        'Orders & Delivery',
                      ),
                      maxLines: 2,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: Color(0xFF0F172A),
                            fontSize: 14.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                            lineHeight: 1.3,
                          ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ].divide(SizedBox(width: 10.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
