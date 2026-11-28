import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'home_nav_item_model.dart';
export 'home_nav_item_model.dart';

/// DSL component HomeNavItem
class HomeNavItemWidget extends StatefulWidget {
  const HomeNavItemWidget({
    super.key,
    this.icon,
    String? label,
    bool? active,
  })  : this.label = label ?? '',
        this.active = active ?? false;

  final Widget? icon;
  final String label;
  final bool active;

  @override
  State<HomeNavItemWidget> createState() => _HomeNavItemWidgetState();
}

class _HomeNavItemWidgetState extends State<HomeNavItemWidget> {
  late HomeNavItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeNavItemModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
      crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
      textBaseline: TextBaseline.alphabetic,
      children: [
        widget!.icon!,
        Text(
          widget!.label,
          style: FlutterFlowTheme.of(context).labelSmall.override(
                font: GoogleFonts.inter(
                  fontWeight:
                      FlutterFlowTheme.of(context).labelSmall.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                ),
                color: widget!.active
                    ? FlutterFlowTheme.of(context).lensBlue
                    : FlutterFlowTheme.of(context).lensMuted,
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).labelSmall.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
              ),
        ),
      ].divide(SizedBox(height: 4.0)),
    );
  }
}
