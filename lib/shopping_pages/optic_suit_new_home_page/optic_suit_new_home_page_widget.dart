import '/components/optic_suit_best_sellers/optic_suit_best_sellers_widget.dart';
import '/components/optic_suit_customer_reviews/optic_suit_customer_reviews_widget.dart';
import '/components/optic_suit_home_header/optic_suit_home_header_widget.dart';
import '/components/optic_suit_new_arrivals/optic_suit_new_arrivals_widget.dart';
import '/components/optic_suit_promo_carousel/optic_suit_promo_carousel_widget.dart';
import '/components/optic_suit_recommended_for_you/optic_suit_recommended_for_you_widget.dart';
import '/components/optic_suit_shop_by_brand/optic_suit_shop_by_brand_widget.dart';
import '/components/optic_suit_shop_by_category/optic_suit_shop_by_category_widget.dart';
import '/components/optic_suit_why_choose_us/optic_suit_why_choose_us_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'optic_suit_new_home_page_model.dart';
export 'optic_suit_new_home_page_model.dart';

/// DSL page OpticSuitNewHomePage
class OpticSuitNewHomePageWidget extends StatefulWidget {
  const OpticSuitNewHomePageWidget({super.key});

  static String routeName = 'OpticSuitNewHomePage';
  static String routePath = 'optic-suit-home-header';

  @override
  State<OpticSuitNewHomePageWidget> createState() =>
      _OpticSuitNewHomePageWidgetState();
}

class _OpticSuitNewHomePageWidgetState
    extends State<OpticSuitNewHomePageWidget> {
  late OpticSuitNewHomePageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OpticSuitNewHomePageModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'OpticSuitNewHomePage'});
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
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
              crossAxisAlignment: (FFCrossAxisAlignment.stretch).flutterValue,
              textBaseline: TextBaseline.alphabetic,
              children: [
                wrapWithModel(
                  model: _model.opticSuitHomeHeaderModel,
                  updateCallback: () => safeSetState(() {}),
                  child: OpticSuitHomeHeaderWidget(),
                ),
                wrapWithModel(
                  model: _model.opticSuitPromoCarouselModel,
                  updateCallback: () => safeSetState(() {}),
                  child: OpticSuitPromoCarouselWidget(),
                ),
                wrapWithModel(
                  model: _model.opticSuitShopByCategoryModel,
                  updateCallback: () => safeSetState(() {}),
                  child: OpticSuitShopByCategoryWidget(),
                ),
                wrapWithModel(
                  model: _model.opticSuitShopByBrandModel,
                  updateCallback: () => safeSetState(() {}),
                  child: OpticSuitShopByBrandWidget(),
                ),
                wrapWithModel(
                  model: _model.opticSuitRecommendedForYouModel,
                  updateCallback: () => safeSetState(() {}),
                  child: OpticSuitRecommendedForYouWidget(),
                ),
                wrapWithModel(
                  model: _model.opticSuitNewArrivalsModel,
                  updateCallback: () => safeSetState(() {}),
                  child: OpticSuitNewArrivalsWidget(),
                ),
                wrapWithModel(
                  model: _model.opticSuitBestSellersModel,
                  updateCallback: () => safeSetState(() {}),
                  child: OpticSuitBestSellersWidget(),
                ),
                wrapWithModel(
                  model: _model.opticSuitCustomerReviewsModel,
                  updateCallback: () => safeSetState(() {}),
                  child: OpticSuitCustomerReviewsWidget(),
                ),
                wrapWithModel(
                  model: _model.opticSuitWhyChooseUsModel,
                  updateCallback: () => safeSetState(() {}),
                  child: OpticSuitWhyChooseUsWidget(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
