import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'home_brand_tile_model.dart';
export 'home_brand_tile_model.dart';

/// DSL component HomeBrandTile
class HomeBrandTileWidget extends StatefulWidget {
  const HomeBrandTileWidget({
    super.key,
    String? brand,
    String? tagline,
  })  : this.brand = brand ?? '',
        this.tagline = tagline ?? '';

  final String brand;
  final String tagline;

  @override
  State<HomeBrandTileWidget> createState() => _HomeBrandTileWidgetState();
}

class _HomeBrandTileWidgetState extends State<HomeBrandTileWidget> {
  late HomeBrandTileModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeBrandTileModel());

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
      width: 148.0,
      height: 76.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).lensCanvas,
        borderRadius: BorderRadius.circular(13.0),
        border: Border.all(
          color: FlutterFlowTheme.of(context).lensBorder,
          width: 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(14.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
          crossAxisAlignment: (FFCrossAxisAlignment.start).flutterValue,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              widget!.brand,
              style: FlutterFlowTheme.of(context).titleSmall.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).titleSmall.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleSmall.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).lensInk,
                    letterSpacing: 0.7,
                    fontWeight:
                        FlutterFlowTheme.of(context).titleSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleSmall.fontStyle,
                  ),
            ),
            Text(
              widget!.tagline,
              style: FlutterFlowTheme.of(context).labelSmall.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).labelSmall.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).labelSmall.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).lensMuted,
                    letterSpacing: 0.6,
                    fontWeight:
                        FlutterFlowTheme.of(context).labelSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).labelSmall.fontStyle,
                  ),
            ),
          ].divide(SizedBox(height: 5.0)),
        ),
      ),
    );
  }
}
