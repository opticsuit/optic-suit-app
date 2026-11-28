import '/components/optic_suit_recommended_product_card/optic_suit_recommended_product_card_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'optic_suit_recommended_for_you_widget.dart'
    show OpticSuitRecommendedForYouWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OpticSuitRecommendedForYouModel
    extends FlutterFlowModel<OpticSuitRecommendedForYouWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for OpticSuitRecommendedProductCard.
  late OpticSuitRecommendedProductCardModel
      opticSuitRecommendedProductCardModel1;
  // Model for OpticSuitRecommendedProductCard.
  late OpticSuitRecommendedProductCardModel
      opticSuitRecommendedProductCardModel2;
  // Model for OpticSuitRecommendedProductCard.
  late OpticSuitRecommendedProductCardModel
      opticSuitRecommendedProductCardModel3;
  // Model for OpticSuitRecommendedProductCard.
  late OpticSuitRecommendedProductCardModel
      opticSuitRecommendedProductCardModel4;

  @override
  void initState(BuildContext context) {
    opticSuitRecommendedProductCardModel1 =
        createModel(context, () => OpticSuitRecommendedProductCardModel());
    opticSuitRecommendedProductCardModel2 =
        createModel(context, () => OpticSuitRecommendedProductCardModel());
    opticSuitRecommendedProductCardModel3 =
        createModel(context, () => OpticSuitRecommendedProductCardModel());
    opticSuitRecommendedProductCardModel4 =
        createModel(context, () => OpticSuitRecommendedProductCardModel());
  }

  @override
  void dispose() {
    opticSuitRecommendedProductCardModel1.dispose();
    opticSuitRecommendedProductCardModel2.dispose();
    opticSuitRecommendedProductCardModel3.dispose();
    opticSuitRecommendedProductCardModel4.dispose();
  }
}
