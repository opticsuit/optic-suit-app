import '/components/optic_suit_recommended_product_card/optic_suit_recommended_product_card_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'optic_suit_recommended_for_you_model.dart';
export 'optic_suit_recommended_for_you_model.dart';

/// DSL component OpticSuitRecommendedForYou
class OpticSuitRecommendedForYouWidget extends StatefulWidget {
  const OpticSuitRecommendedForYouWidget({super.key});

  @override
  State<OpticSuitRecommendedForYouWidget> createState() =>
      _OpticSuitRecommendedForYouWidgetState();
}

class _OpticSuitRecommendedForYouWidgetState
    extends State<OpticSuitRecommendedForYouWidget> {
  late OpticSuitRecommendedForYouModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OpticSuitRecommendedForYouModel());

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
      padding: EdgeInsetsDirectional.fromSTEB(18.0, 20.0, 18.0, 24.0),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
        crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
            crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                'Recommended for You',
                style: FlutterFlowTheme.of(context).titleMedium.override(
                      font: GoogleFonts.inter(
                        fontWeight:
                            FlutterFlowTheme.of(context).titleMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleMedium.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).lensInk,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).titleMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleMedium.fontStyle,
                    ),
              ),
              Spacer(),
              Text(
                'See All',
                style: FlutterFlowTheme.of(context).labelMedium.override(
                      font: GoogleFonts.inter(
                        fontWeight:
                            FlutterFlowTheme.of(context).labelMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelMedium.fontStyle,
                      ),
                      color: Color(0xFF1F3A87),
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).labelMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).labelMedium.fontStyle,
                    ),
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
            crossAxisAlignment: (FFCrossAxisAlignment.start).flutterValue,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: wrapWithModel(
                  model: _model.opticSuitRecommendedProductCardModel1,
                  updateCallback: () => safeSetState(() {}),
                  child: OpticSuitRecommendedProductCardWidget(
                    productName: 'Albert Italy Eyeglass Frame',
                    collection: 'Heritage Classics',
                    price: '₹2,499',
                    image:
                        'projects/optic-suitapp-xqxmc1/assets/7bq0vdhv6g8n/6f460691a3fbec19288427d512a3e47a.jpg',
                    imageHeight: 170.0,
                  ),
                ),
              ),
              Expanded(
                child: wrapWithModel(
                  model: _model.opticSuitRecommendedProductCardModel2,
                  updateCallback: () => safeSetState(() {}),
                  child: OpticSuitRecommendedProductCardWidget(
                    productName: 'Jet Sunglasses',
                    collection: 'Everyday Icons',
                    price: '₹1,899',
                    image:
                        'projects/optic-suitapp-xqxmc1/assets/w0eip9913rdi/024e4db388f2f43969f468ed0ae4d3c5.jpg',
                    imageHeight: 196.0,
                  ),
                ),
              ),
            ].divide(SizedBox(width: 14.0)),
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
            crossAxisAlignment: (FFCrossAxisAlignment.start).flutterValue,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: wrapWithModel(
                  model: _model.opticSuitRecommendedProductCardModel3,
                  updateCallback: () => safeSetState(() {}),
                  child: OpticSuitRecommendedProductCardWidget(
                    productName: 'O3 Eyeglass Frame',
                    collection: 'Own Your Edge',
                    price: '₹2,199',
                    image:
                        'projects/optic-suitapp-xqxmc1/assets/in9ignxc2m0x/403b857f5f74e2d166d9d4a037c59925.jpg',
                    imageHeight: 196.0,
                  ),
                ),
              ),
              Expanded(
                child: wrapWithModel(
                  model: _model.opticSuitRecommendedProductCardModel4,
                  updateCallback: () => safeSetState(() {}),
                  child: OpticSuitRecommendedProductCardWidget(
                    productName: 'Fando Kids Frame',
                    collection: 'Little Explorers',
                    price: '₹1,499',
                    image:
                        'projects/optic-suitapp-xqxmc1/assets/2lcyru3zsyac/febeb7e114e3b4a6ecf505026489a318.jpg',
                    imageHeight: 170.0,
                  ),
                ),
              ),
            ].divide(SizedBox(width: 14.0)),
          ),
        ].divide(SizedBox(height: 14.0)),
      ),
    );
  }
}
