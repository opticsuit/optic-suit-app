import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'product_colour_tile_model.dart';
export 'product_colour_tile_model.dart';

/// DSL component ProductColourTile
class ProductColourTileWidget extends StatefulWidget {
  const ProductColourTileWidget({
    super.key,
    this.colour,
  });

  final ProductColourStruct? colour;

  @override
  State<ProductColourTileWidget> createState() =>
      _ProductColourTileWidgetState();
}

class _ProductColourTileWidgetState extends State<ProductColourTileWidget> {
  late ProductColourTileModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProductColourTileModel());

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
      width: 72.0,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
        crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
        textBaseline: TextBaseline.alphabetic,
        children: [
          InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              logFirebaseEvent('PRODUCT_COLOUR_TILE_Container_ON_TAP');
              if (!widget!.colour!.isCurrent &&
                  (widget!.colour!.productId > 0)) {
                logFirebaseEvent('Container_navigate_to');

                context.pushNamed(
                  ProductDetailsWidget.routeName,
                  queryParameters: {
                    'productId': serializeParam(
                      widget!.colour?.productId,
                      ParamType.int,
                    ),
                  }.withoutNulls,
                );
              }
            },
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Container(
                width: 56.0,
                height: 56.0,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(
                    color: widget!.colour!.isCurrent
                        ? FlutterFlowTheme.of(context).lensBlue
                        : Color(0xFFE4E7ED),
                    width: (widget!.colour!.isCurrent ? 2 : 1).toDouble(),
                  ),
                ),
                child: Stack(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  children: [
                    if (widget!.colour?.image != '')
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: CachedNetworkImage(
                          fadeInDuration: Duration(milliseconds: 500),
                          fadeOutDuration: Duration(milliseconds: 500),
                          imageUrl: widget!.colour!.image,
                          width: 56.0,
                          height: 56.0,
                          fit: BoxFit.cover,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          Text(
            functions.decodeHtml(widget!.colour!.name),
            maxLines: 1,
            style: FlutterFlowTheme.of(context).labelSmall.override(
                  font: GoogleFonts.inter(
                    fontWeight:
                        FlutterFlowTheme.of(context).labelSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).labelSmall.fontStyle,
                  ),
                  color: Color(0xFF555555),
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).labelSmall.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).labelSmall.fontStyle,
                ),
          ),
        ].divide(SizedBox(height: 3.0)),
      ),
    );
  }
}
