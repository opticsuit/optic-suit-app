import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'home_category_tile_model.dart';
export 'home_category_tile_model.dart';

/// DSL component HomeCategoryTile
class HomeCategoryTileWidget extends StatefulWidget {
  const HomeCategoryTileWidget({
    super.key,
    String? label,
    String? image,
    this.icon,
  })  : this.label = label ?? '',
        this.image = image ?? '';

  final String label;
  final String image;
  final Widget? icon;

  @override
  State<HomeCategoryTileWidget> createState() => _HomeCategoryTileWidgetState();
}

class _HomeCategoryTileWidgetState extends State<HomeCategoryTileWidget> {
  late HomeCategoryTileModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeCategoryTileModel());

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
        Stack(
          alignment: AlignmentDirectional(1.0, 1.0),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(13.0),
              child: CachedNetworkImage(
                fadeInDuration: Duration(milliseconds: 500),
                fadeOutDuration: Duration(milliseconds: 500),
                imageUrl: widget!.image,
                width: 86.0,
                height: 74.0,
                fit: BoxFit.cover,
                errorWidget: (context, error, stackTrace) => Image.asset(
                  'assets/images/error_image.jpg',
                  width: 86.0,
                  height: 74.0,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Align(
              alignment: AlignmentDirectional(1.0, 1.0),
              child: Padding(
                padding: EdgeInsets.all(5.0),
                child: Container(
                  width: 28.0,
                  height: 28.0,
                  decoration: BoxDecoration(
                    color: Color(0xCCFFFFFF),
                    borderRadius: BorderRadius.circular(9.0),
                  ),
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: widget!.icon!,
                ),
              ),
            ),
          ],
        ),
        Text(
          widget!.label,
          textAlign: TextAlign.center,
          maxLines: 2,
          style: FlutterFlowTheme.of(context).labelMedium.override(
                font: GoogleFonts.inter(
                  fontWeight:
                      FlutterFlowTheme.of(context).labelMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
                ),
                color: FlutterFlowTheme.of(context).lensInk,
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).labelMedium.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).labelMedium.fontStyle,
              ),
        ),
      ].divide(SizedBox(height: 6.0)),
    );
  }
}
