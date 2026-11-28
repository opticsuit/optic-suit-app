import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'optic_suit_category_card_model.dart';
export 'optic_suit_category_card_model.dart';

/// DSL component OpticSuitCategoryCard
class OpticSuitCategoryCardWidget extends StatefulWidget {
  const OpticSuitCategoryCardWidget({
    super.key,
    this.title,
    this.image,
  });

  final String? title;
  final String? image;

  @override
  State<OpticSuitCategoryCardWidget> createState() =>
      _OpticSuitCategoryCardWidgetState();
}

class _OpticSuitCategoryCardWidgetState
    extends State<OpticSuitCategoryCardWidget> {
  late OpticSuitCategoryCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OpticSuitCategoryCardModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
        crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
        textBaseline: TextBaseline.alphabetic,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14.0),
            child: Image.asset(
              'assets/images/2vqf7_',
              width: 132.0,
              height: 118.0,
              fit: BoxFit.cover,
            ),
          ),
          Text(
            widget!.title!,
            maxLines: 1,
            style: FlutterFlowTheme.of(context).titleSmall.override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).titleSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleSmall.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).lensInk,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).titleSmall.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleSmall.fontStyle,
                ),
          ),
        ].divide(SizedBox(height: 10.0)),
      ),
    );
  }
}
